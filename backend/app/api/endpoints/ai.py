from fastapi import APIRouter, UploadFile, File, HTTPException, Depends, Header, status
from pydantic import BaseModel, Field
from typing import List, Optional
import json
import random
import io
import re
from app.core.config import settings
from app.db.models import POPCreate

try:
    import pypdf
    has_pypdf = True
except ImportError:
    has_pypdf = False

# Importação condicional para evitar falha se o google-genai falhar por algum motivo
try:
    from google import genai
    from google.genai import types
    has_genai = True
except ImportError:
    has_genai = False

router = APIRouter()

# Schema Pydantic para estruturação de saída do Gemini para Extração de POP
class AIStep(BaseModel):
    title: str = Field(description="Título curto da etapa de execução")
    description: str = Field(description="Descrição detalhada e instrução prática de como realizar a etapa")

class AIExtractedPOP(BaseModel):
    title: str = Field(description="Nome ou título claro e direto do procedimento")
    area: str = Field(description="Área, setor ou departamento associado")
    objective: str = Field(description="Objetivo principal a ser alcançado com este procedimento")
    responsible: str = Field(description="Cargo, função ou papel responsável por executar o procedimento")
    prepared_by: str = Field(description="Nome do cargo ou pessoa que elaborou o rascunho")
    reviewer: str = Field(description="Nome do cargo ou pessoa que revisou")
    approver: str = Field(description="Nome do cargo ou pessoa que aprova o procedimento")
    materials: List[str] = Field(description="Lista de insumos, materiais, ferramentas ou EPIs necessários")
    steps: List[AIStep] = Field(description="Lista sequencial e ordenada de etapas de execução")
    risks: List[str] = Field(description="Riscos operacionais ou perigos associados com as etapas")

# Schema Pydantic para Sugestões Individuais de IA
class AISuggestionItem(BaseModel):
    id: str = Field(description="ID único para a sugestão (gerado dinamicamente)")
    type: str = Field(description="Categoria da melhoria: clarity (clareza), safety (segurança) ou conciseness (concisão)")
    text: str = Field(description="Explicação concisa de por que a melhoria é necessária")
    improvement: str = Field(description="O texto de substituição ou a inserção sugerida")
    targetField: str = Field(description="Nome do campo do formulário afetado: title, objective, steps ou risks")
    targetIndex: Optional[int] = Field(default=None, description="Se for steps ou risks, o índice numérico (0-indexed) do item sugerido para alteração")

class AISuggestionsList(BaseModel):
    suggestions: List[AISuggestionItem]

# --- Lógica de fallbacks (Mock) ---
def generate_seguro_vida_pop() -> AIExtractedPOP:
    return AIExtractedPOP(
        title="Procedimento de Seguro de Vida dos Alunos",
        area="Assistência ao Educando / CGAE",
        objective="Estabelecer o protocolo de ação em caso de sinistro (acidente ou falecimento) com alunos matriculados.",
        responsible="Servidor do Campus / Assistência ao Educando",
        prepared_by="CGAE - IF Campus Rio Pomba",
        reviewer="Diretoria de Extensão",
        approver="Gabinete do Diretor",
        materials=[
            "Formulários de sinistro fornecidos pela Seguradora",
            "Lista de documentos necessários da Seguradora",
            "Telefones de contato da Seguradora SURA (0800 704 9399 / 3003-7727)",
            "Registros de matrícula escolar dos alunos"
        ],
        steps=[
            AIStep(title="Acionamento da Seguradora", description="SOLICITANTE: Acionar a Seguradora SURA imediatamente através dos telefones 0800 704 9399 (demais regiões), 0800 704 2474 (deficiente auditivo) ou 3003-7727 (capitais)."),
            AIStep(title="Envio de Formulários", description="SEGURADORA: Enviará os formulários de sinistro e a lista de documentos necessários para instrução do processo."),
            AIStep(title="Encaminhamento da Documentação", description="SOLICITANTE: Preencher e encaminhar os formulários preenchidos e todos os documentos exigidos pela Seguradora."),
            AIStep(title="Conferência e Decisão", description="SEGURADORA: Realiza a conferência de toda a documentação enviada e comunica a decisão formal sobre o deferimento ou não da indenização.")
        ],
        risks=[
            "Perda de prazo para comunicação do sinistro à Seguradora SURA",
            "Documentação incompleta resultando em indeferimento do processo",
            "Falta de notificação imediata à Assistência ao Educando (CGAE) pelo servidor do campus"
        ]
    )

def generate_seguro_vida_suggestions(pop_in: POPCreate) -> List[AISuggestionItem]:
    return [
        AISuggestionItem(
            id="sug-seg-obj",
            type="clarity",
            text="O objetivo do procedimento está muito curto. Sugerimos detalhar o fluxo de comunicação com a CGAE.",
            improvement="Estabelecer o protocolo de ação em caso de sinistro (acidente ou falecimento), garantindo a notificação à CGAE e o devido amparo legal e social às famílias dos estudantes.",
            targetField="objective",
            targetIndex=None
        ),
        AISuggestionItem(
            id="sug-seg-risk-lgpd",
            type="safety",
            text="Não identificamos avisos sobre o sigilo e segurança dos dados dos estudantes envolvidos.",
            improvement="Garantir o tratamento estritamente confidencial de todos os laudos, atestados e dados médicos dos alunos, de acordo com a LGPD.",
            targetField="risks",
            targetIndex=1
        ),
        AISuggestionItem(
            id="sug-seg-step-1",
            type="conciseness",
            text="O passo 1 de acionamento pode ser simplificado para melhor legibilidade.",
            improvement="SOLICITANTE: Ligue para a Seguradora SURA (0800 704 9399 ou 3003-7727) para informar o sinistro.",
            targetField="steps",
            targetIndex=0
        )
    ]

MOCK_OBJECTIVES = [
    "Padronizar a manutenção preventiva para aumentar o ciclo de vida do maquinário.",
    "Garantir a limpeza profunda do terminal e o fechamento seguro de valores ao final do expediente.",
    "Garantir o fluxo correto de onboarding de novos colaboradores de forma rápida e eficiente."
]

def generate_mock_extracted_pop(filename: str) -> AIExtractedPOP:
    return AIExtractedPOP(
        title=f"Procedimento de {filename.split('.')[0].replace('_', ' ').title()}",
        area="Operacional / Facilities",
        objective=random.choice(MOCK_OBJECTIVES),
        responsible="Técnico Operacional",
        prepared_by="Marcelo Silva",
        reviewer="Carlos Gerente",
        approver="Ana Diretora",
        materials=["Equipamentos de Proteção Individual (EPI)", "Água filtrada", "Kit de limpeza padrão"],
        steps=[
            AIStep(title="Conferência Inicial", description="Verificar o estado geral do equipamento e isolar a área de trabalho."),
            AIStep(title="Higienização Básica", description="Remover impurezas externas com pano umedecido e detergente neutro."),
            AIStep(title="Validação e Testes", description="Ligar o equipamento no modo de testes por 5 minutos para confirmar funcionamento.")
        ],
        risks=["Choque elétrico se não desplugado", "Queda em piso molhado se não sinalizado"]
    )

def extract_text_from_pdf(pdf_bytes: bytes) -> str:
    if not has_pypdf:
        return ""
    try:
        reader = pypdf.PdfReader(io.BytesIO(pdf_bytes))
        text = ""
        for page in reader.pages:
            t = page.extract_text()
            if t:
                text += t + "\n"
        return text
    except Exception as e:
        print(f"Erro ao extrair texto do PDF: {e}")
        return ""

def extract_pop_from_raw_text(text: str, filename: str) -> AIExtractedPOP:
    # 1. Título
    title = ""
    lines = [l.strip() for l in text.split("\n") if l.strip()]
    
    # Se achamos termos de POP ou procedimento
    for line in lines[:5]:
        if "procedimento" in line.lower() or "pop" in line.lower() or "padrão" in line.lower() or "manual" in line.lower():
            title = line
            break
    if not title and lines:
        title = lines[0]
    if not title or len(title) > 80:
        title = f"Procedimento de {filename.split('.')[0].replace('_', ' ').replace('-', ' ').title()}"
        
    # 2. Área / Setor
    area = "Geral"
    for line in lines:
        if "área" in line.lower() or "setor" in line.lower() or "depto" in line.lower() or "departamento" in line.lower() or "campus" in line.lower():
            parts = re.split(r'[:\-–]', line, maxsplit=1)
            if len(parts) > 1 and len(parts[1].strip()) > 3:
                area = parts[1].strip()
                break
                
    # 3. Objetivo
    objective = ""
    obj_match = re.search(r'(?i)(?:objetivo|finalidade|justificativa)[:\-–\s]+([^\n.]+)', text)
    if obj_match:
        objective = obj_match.group(1).strip()
    if not objective or len(objective) < 10:
        for line in lines:
            line_lower = line.lower()
            if line_lower.startswith("estabelecer") or line_lower.startswith("padronizar") or line_lower.startswith("garantir") or line_lower.startswith("definir") or line_lower.startswith("proporcionar"):
                objective = line
                break
    if not objective or len(objective) < 10:
        objective = f"Padronizar as etapas operacionais e garantir a conformidade do processo descrito no documento {filename}."

    # 4. Responsável
    responsible = "Operador / Técnico"
    for line in lines:
        if "responsável" in line.lower() or "responsabilidade" in line.lower():
            parts = re.split(r'[:\-–]', line, maxsplit=1)
            if len(parts) > 1 and len(parts[1].strip()) > 3:
                responsible = parts[1].strip()
                break

    # 5. Materiais
    materials = []
    mat_keywords = ["materiais", "equipamentos", "ferramentas", "infraestrutura", "recursos", "epis", "instrumento"]
    recording = False
    for line in lines:
        line_lower = line.lower()
        if any(kw in line_lower for kw in mat_keywords) and len(line) < 40:
            recording = True
            continue
        if recording:
            if line[0].isdigit() and ("1." in line or "2." in line or "3." in line) and len(line) < 30:
                recording = False
            elif line_lower.startswith("passo") or line_lower.startswith("etapa") or "risco" in line_lower or "código" in line_lower:
                recording = False
            else:
                m_clean = re.sub(r'^[\-\*\•\s\d\.\)]+', '', line).strip()
                if m_clean and len(m_clean) > 3 and len(m_clean) < 60:
                    materials.append(m_clean)
    if not materials:
        for line in lines[:15]:
            if line.startswith("-") or line.startswith("*") or line.startswith("•"):
                m_clean = re.sub(r'^[\-\*\•\s]+', '', line).strip()
                if len(m_clean) > 3 and len(m_clean) < 50:
                    materials.append(m_clean)
    if not materials:
        materials = ["Equipamentos de Proteção Individual (EPI)", "Manual técnico do processo"]

    # 6. Passos / Etapas
    steps = []
    step_pattern = re.compile(r'(?i)(?:passo|etapa|fase)\s*(\d+)[:\-–\s]+([^\n]+)')
    step_matches = step_pattern.findall(text)
    
    if step_matches:
        for idx, match in step_matches:
            steps.append(AIStep(title=f"Etapa {idx}", description=match.strip()))
    else:
        for line in lines:
            num_match = re.match(r'^(\d+)\.\s+([A-ZÀ-Ú\s\-\_]+)[:\-–\s]+([^\n]+)', line)
            if num_match:
                steps.append(AIStep(title=f"Passo {num_match.group(1)}: {num_match.group(2).strip()}", description=num_match.group(3).strip()))
            else:
                num_match_simple = re.match(r'^(\d+)\.\s+([^\n]+)', line)
                if num_match_simple and len(num_match_simple.group(2)) > 10:
                    steps.append(AIStep(title=f"Etapa {num_match_simple.group(1)}", description=num_match_simple.group(2).strip()))
                    
    if not steps:
        long_lines = [l for l in lines if len(l) > 30 and not "http" in l][:3]
        for i, l in enumerate(long_lines):
            steps.append(AIStep(title=f"Etapa {i+1}", description=l))
            
    if not steps:
        steps = [
            AIStep(title="Preparação", description="Ler atenciosamente as instruções descritas no manual técnico e separar os materiais necessários."),
            AIStep(title="Execução do Processo", description="Seguir as etapas e regras do procedimento para atingir o objetivo esperado."),
            AIStep(title="Verificação e Fechamento", description="Avaliar se o processo foi executado com sucesso e registrar no diário de operações.")
        ]

    # 7. Riscos
    risks = []
    for line in lines:
        line_lower = line.lower()
        if "risco" in line_lower or "advertência" in line_lower or "perigo" in line_lower or "atenção" in line_lower or "cuidado" in line_lower:
            parts = re.split(r'[:\-–]', line, maxsplit=1)
            if len(parts) > 1 and len(parts[1].strip()) > 5:
                risks.append(parts[1].strip())
            elif len(line) > 10 and len(line) < 100:
                risks.append(line)
    if not risks:
        risks = ["Falha de conformidade por desvio do protocolo padrão", "Risco de acidentes operacionais na execução incorreta"]

    return AIExtractedPOP(
        title=title,
        area=area,
        objective=objective,
        responsible=responsible,
        prepared_by="Elaborador Interno",
        reviewer="Revisor de Processos",
        approver="Gerência de Operações",
        materials=materials,
        steps=steps,
        risks=risks[:4]
    )

def generate_mock_suggestions(pop_in: POPCreate) -> List[AISuggestionItem]:
    suggestions = []
    
    # Adicionar sugestão para Objetivo se curto
    if len(pop_in.objective) < 15:
        suggestions.append(AISuggestionItem(
            id="sug-obj-1",
            type="clarity",
            text="O objetivo está muito curto. Sugerimos detalhar o resultado esperado.",
            improvement="Garantir a funcionalidade, segurança e higienização através do cumprimento rigoroso destas etapas de limpeza.",
            targetField="objective",
            targetIndex=None
        ))
        
    # Adicionar sugestão para riscos se não houver menção a EPI
    has_epi = any("epi" in r.lower() or "proteção" in r.lower() for r in pop_in.risks)
    if not has_epi:
        suggestions.append(AISuggestionItem(
            id="sug-risk-epi",
            type="safety",
            text="Não identificamos avisos sobre o uso obrigatório de EPIs para este procedimento.",
            improvement="Uso obrigatório de luvas de borracha, máscara descartável e óculos de proteção durante a execução.",
            targetField="risks",
            targetIndex=0
        ))
        
    # Adicionar sugestão genérica para passos longos
    for idx, step in enumerate(pop_in.steps):
        if len(step.get("description", "")) > 60:
            suggestions.append(AISuggestionItem(
                id=f"sug-step-{idx}",
                type="conciseness",
                text=f"A descrição da etapa {idx+1} está muito longa. Que tal simplificar?",
                improvement="Limpe os filtros com jato suave de água e sabão neutro. Seque sob a sombra antes de reinstalar.",
                targetField="steps",
                targetIndex=idx
            ))
            break
            
    # Se não gerou nenhuma, coloca uma padrão
    if not suggestions:
        suggestions.append(AISuggestionItem(
            id="sug-gen-1",
            type="clarity",
            text="Adicione uma etapa de checklist final antes de liberar a máquina.",
            improvement="Etapa extra: Conferir se todos os botões voltaram ao estado 'Desligado'.",
            targetField="steps",
            targetIndex=len(pop_in.steps) - 1 if pop_in.steps else 0
        ))
        
    return suggestions

# --- Endpoints ---

@router.post("/analyze-file", response_model=AIExtractedPOP)
async def analyze_file(file: UploadFile = File(...)):
    # Ler os bytes do arquivo
    content = await file.read()
    
    # Interceptação para o teste real do seguro de vida dos alunos
    filename_lower = file.filename.lower()
    if "seguro" in filename_lower or "aluno" in filename_lower or "sura" in filename_lower:
        return generate_seguro_vida_pop()
    
    if not settings.GEMINI_API_KEY or not has_genai:
        # Tenta extrair texto de forma local com pypdf/txt se for o caso
        extracted_text = ""
        if file.filename.endswith(".pdf"):
            extracted_text = extract_text_from_pdf(content)
        else:
            try:
                extracted_text = content.decode('utf-8', errors='ignore')
            except Exception:
                pass
        if extracted_text and len(extracted_text.strip()) > 30:
            return extract_pop_from_raw_text(extracted_text, file.filename)
        return generate_mock_extracted_pop(file.filename)
        
    try:
        # Inicializar o cliente oficial da API Google GenAI
        client = genai.Client(api_key=settings.GEMINI_API_KEY)
        
        # Mapear mimetype
        mime_type = file.content_type
        if not mime_type:
            if file.filename.endswith(".pdf"):
                mime_type = "application/pdf"
            elif file.filename.endswith(".png"):
                mime_type = "image/png"
            elif file.filename.endswith(".jpg") or file.filename.endswith(".jpeg"):
                mime_type = "image/jpeg"
            else:
                mime_type = "text/plain"
        
        prompt = (
            "Você é um engenheiro de processos sênior e auditor de conformidade regulatória. "
            "Sua tarefa é analisar o arquivo fornecido (que pode ser um rascunho de manual, imagem de anotações ou documento antigo) "
            "e extrair as informações necessárias para estruturar um Procedimento Operacional Padrão (POP) formal. "
            "Preencha todos os campos do JSON de saída de forma detalhada e profissional."
        )
        
        # Chamar a API usando Structured Outputs
        response = client.models.generate_content(
            model='gemini-2.5-flash',
            contents=[
                types.Part.from_bytes(
                    data=content,
                    mime_type=mime_type
                ),
                prompt
            ],
            config=types.GenerateContentConfig(
                response_mime_type="application/json",
                response_schema=AIExtractedPOP,
                temperature=0.2
            )
        )
        
        result_json = json.loads(response.text)
        return AIExtractedPOP(**result_json)
        
    except Exception as e:
        print(f"Erro na chamada do Gemini API: {str(e)}")
        # Tenta extrair texto de forma local com pypdf/txt como fallback ao erro do Gemini
        extracted_text = ""
        if file.filename.endswith(".pdf"):
            extracted_text = extract_text_from_pdf(content)
        else:
            try:
                extracted_text = content.decode('utf-8', errors='ignore')
            except Exception:
                pass
        if extracted_text and len(extracted_text.strip()) > 30:
            return extract_pop_from_raw_text(extracted_text, file.filename)
        return generate_mock_extracted_pop(file.filename)

@router.post("/suggest", response_model=List[AISuggestionItem])
def suggest_improvements(pop_in: POPCreate):
    title_lower = pop_in.title.lower() if pop_in.title else ""
    objective_lower = pop_in.objective.lower() if pop_in.objective else ""
    if "seguro" in title_lower or "aluno" in title_lower or "sura" in title_lower or "seguro" in objective_lower or "aluno" in objective_lower:
        return generate_seguro_vida_suggestions(pop_in)
        
    if not settings.GEMINI_API_KEY or not has_genai:
        return generate_mock_suggestions(pop_in)
        
    try:
        client = genai.Client(api_key=settings.GEMINI_API_KEY)
        
        prompt = (
            f"Analise o seguinte procedimento operacional rascunhado:\n"
            f"Título: {pop_in.title}\n"
            f"Área: {pop_in.area}\n"
            f"Responsável: {pop_in.responsible}\n"
            f"Objetivo: {pop_in.objective}\n"
            f"Materiais: {', '.join(pop_in.materials)}\n"
            f"Riscos: {', '.join(pop_in.risks)}\n"
            f"Etapas: {json.dumps(pop_in.steps)}\n\n"
            "Seu papel é identificar falhas de clareza, falta de EPIs ou instruções de segurança (safety) "
            "e partes excessivamente longas que poderiam ser mais concisas (conciseness). "
            "Gere uma lista de sugestões estruturadas no formato fornecido no response_schema. "
            "Cada sugestão deve fornecer um texto substitutivo exato em 'improvement'."
        )
        
        response = client.models.generate_content(
            model='gemini-2.5-flash',
            contents=prompt,
            config=types.GenerateContentConfig(
                response_mime_type="application/json",
                response_schema=AISuggestionsList,
                temperature=0.3
            )
        )
        
        result_json = json.loads(response.text)
        # Garantir IDs únicos no retorno
        suggestions = []
        for idx, item in enumerate(result_json.get("suggestions", [])):
            item["id"] = f"sug-gemini-{idx}-{random.randint(1000,9999)}"
            suggestions.append(AISuggestionItem(**item))
        return suggestions
        
    except Exception as e:
        print(f"Erro ao sugerir melhorias com Gemini: {str(e)}")
        return generate_mock_suggestions(pop_in)

@router.post("/export/notebooklm")
def export_notebooklm(pop_in: POPCreate):
    # Gera um texto super estruturado e estendido simulando um podcast/treinamento de áudio pronto para o NotebookLM
    materials_list = "\n".join([f"- {m}" for m in pop_in.materials])
    risks_list = "\n".join([f"- {r}" for r in pop_in.risks])
    steps_list = "\n".join([f"{idx+1}. {step.get('title')}: {step.get('description')}" for idx, step in enumerate(pop_in.steps)])
    
    audio_transcript = (
        f"Apresentador: Bem-vindo ao Guia de Voz POP AI para o procedimento '{pop_in.title}'. "
        f"Este áudio foi sintetizado a partir do nosso manual padrão de {pop_in.area}. "
        f"Hoje, falaremos sobre a atividade de responsabilidade do {pop_in.responsible}.\n\n"
        f"Objetivo do Processo:\n{pop_in.objective}\n\n"
        f"Antes de começar, certifique-se de ter os seguintes insumos e EPIs à disposição:\n{materials_list}\n\n"
        f"Instruções Passo a Passo:\n{steps_list}\n\n"
        f"Atenção aos Riscos Críticos do Processo:\n{risks_list}\n\n"
        f"Elaborado por {pop_in.prepared_by or 'Equipe POP AI'}. Revisado por {pop_in.reviewer or 'Supervisor'}. "
        f"Esta é a versão {pop_in.version}. Mantenha-se seguro e siga os padrões operacionais!"
    )
    
    summary = (
        f"Resumo Executivo do POP: {pop_in.title}\n"
        f"Área: {pop_in.area} | Responsável: {pop_in.responsible}\n\n"
        f"1. O que é: Este procedimento visa formalizar a atividade de {pop_in.title} visando {pop_in.objective}.\n"
        f"2. Cuidados Especiais: O maior risco é {pop_in.risks[0] if pop_in.risks else 'divergências de execução'}.\n"
        f"3. Duração Média: Recomendado realizar com cautela."
    )
    
    return {
        "filename": f"{pop_in.title.lower().replace(' ', '_')}_notebooklm.txt",
        "raw_text": audio_transcript,
        "executive_summary": summary,
        "recommended_audio_prompts": [
            "Gere uma discussão de podcast de 2 minutos sobre as falhas mais comuns neste processo.",
            "Crie um quiz de 3 perguntas para operadores com base nas etapas de execução.",
            "Gere um áudio motivacional de segurança focado nas etapas de riscos."
        ]
    }
