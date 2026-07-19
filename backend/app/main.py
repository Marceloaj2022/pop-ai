from fastapi import FastAPI, Depends, Header
from fastapi.middleware.cors import CORSMiddleware
from app.core.config import settings
from app.db.session import create_db_and_tables, get_session
from app.api.endpoints import pops, ai
from sqlmodel import Session, select
from app.db.models import POP, POPCreate
import json

app = FastAPI(
    title=settings.PROJECT_NAME,
    description="Backend API e Servidor WebMCP para o POP AI",
    version="1.0"
)

# Configuração de CORS
app.add_middleware(
    CORSMiddleware,
    allow_origins=settings.ALLOW_ORIGINS,
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# Inicialização do banco de dados na inicialização do app
@app.on_event("startup")
def on_startup():
    create_db_and_tables()

# Incluir as rotas da API
app.include_router(pops.router, prefix=f"{settings.API_V1_STR}/pops", tags=["POPs"])
app.include_router(ai.router, prefix=f"{settings.API_V1_STR}/ai", tags=["AI Inteligência"])

@app.get("/")
def read_root():
    return {
        "status": "online",
        "project": settings.PROJECT_NAME,
        "docs_url": "/docs",
        "webmcp_url": f"{settings.API_V1_STR}/webmcp/tools"
    }

# --- WebMCP Protocol Integration (API-Level) ---

@app.get(f"{settings.API_V1_STR}/webmcp/tools", tags=["WebMCP"])
def list_webmcp_tools():
    """
    Retorna a lista de capacidades explícitas (ferramentas) deste serviço
    para agentes de IA navegando pela aplicação (Conceito WebMCP).
    """
    return {
        "protocol": "webmcp/1.0",
        "tools": [
            {
                "name": "list_pops",
                "description": "Lista todos os Procedimentos Operacionais Padrão (POPs) cadastrados no tenant atual.",
                "parameters": {
                    "type": "object",
                    "properties": {
                        "status_filter": {
                            "type": "string",
                            "description": "Filtrar por status: draft, published ou review"
                        }
                    }
                }
            },
            {
                "name": "create_pop",
                "description": "Cria um novo Procedimento Operacional Padrão (POP) preenchendo as etapas e insumos.",
                "parameters": {
                    "type": "object",
                    "properties": {
                        "title": {"type": "string", "description": "Título do procedimento"},
                        "area": {"type": "string", "description": "Área ou departamento"},
                        "objective": {"type": "string", "description": "Objetivo do processo"},
                        "responsible": {"type": "string", "description": "Cargo executor"},
                        "materials": {"type": "array", "items": {"type": "string"}, "description": "Insumos e EPIs"},
                        "steps": {
                            "type": "array",
                            "items": {
                                "type": "object",
                                "properties": {
                                    "title": {"type": "string"},
                                    "description": {"type": "string"}
                                }
                            },
                            "description": "Etapas passo a passo"
                        },
                        "risks": {"type": "array", "items": {"type": "string"}, "description": "Riscos mapeados"}
                    },
                    "required": ["title", "area", "objective", "responsible"]
                }
            },
            {
                "name": "get_ai_suggestions",
                "description": "Analisa um POP e retorna sugestões de melhoria de segurança, clareza e concisão.",
                "parameters": {
                    "type": "object",
                    "properties": {
                        "title": {"type": "string"},
                        "objective": {"type": "string"},
                        "steps": {"type": "array", "items": {"type": "object"}},
                        "risks": {"type": "array", "items": {"type": "string"}}
                    }
                }
            }
        ]
    }

@app.post(f"{settings.API_V1_STR}/webmcp/execute/{{tool_name}}", tags=["WebMCP"])
def execute_webmcp_tool(
    tool_name: str,
    arguments: dict,
    session: Session = Depends(get_session),
    x_tenant_id: str = Header(default="default")
):
    """
    Executa uma ferramenta declarada no WebMCP.
    """
    if tool_name == "list_pops":
        status_filter = arguments.get("status_filter")
        query = select(POP).where(POP.tenant_id == x_tenant_id)
        if status_filter:
            query = query.where(POP.status == status_filter)
        db_pops = session.exec(query).all()
        return [
            {
                "id": p.id,
                "title": p.title,
                "area": p.area,
                "objective": p.objective,
                "responsible": p.responsible,
                "materials": p.materials,
                "steps": p.steps,
                "risks": p.risks
            }
            for p in db_pops
        ]
        
    elif tool_name == "create_pop":
        db_pop = POP(
            title=arguments.get("title"),
            area=arguments.get("area"),
            objective=arguments.get("objective"),
            responsible=arguments.get("responsible"),
            prepared_by=arguments.get("prepared_by", ""),
            reviewer=arguments.get("reviewer", ""),
            approver=arguments.get("approver", ""),
            version="1.0",
            status="draft",
            tenant_id=x_tenant_id
        )
        db_pop.materials = arguments.get("materials", [])
        db_pop.steps = arguments.get("steps", [])
        db_pop.risks = arguments.get("risks", [])
        
        session.add(db_pop)
        session.commit()
        session.refresh(db_pop)
        return {
            "status": "success",
            "message": f"POP '{db_pop.title}' criado via WebMCP com ID {db_pop.id}.",
            "pop_id": db_pop.id
        }
        
    elif tool_name == "get_ai_suggestions":
        # Chama a rota de sugestões
        from app.api.endpoints.ai import generate_mock_suggestions, suggest_improvements
        pop_create = POPCreate(
            title=arguments.get("title", ""),
            area=arguments.get("area", ""),
            objective=arguments.get("objective", ""),
            responsible=arguments.get("responsible", ""),
            materials=arguments.get("materials", []),
            steps=arguments.get("steps", []),
            risks=arguments.get("risks", [])
        )
        return suggest_improvements(pop_create)
        
    else:
        raise HTTPException(status_code=404, detail=f"Ferramenta '{tool_name}' não suportada.")
