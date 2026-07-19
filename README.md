# POP AI - Manual de Execução Local

Siga os passos abaixo para rodar e testar a aplicação localmente.

---

## 1. Pré-requisitos
- **Python 3.10 ou superior**
- **Flutter SDK (canal estável)**
- **Chave de API do Google Gemini** (opcional, para usar os recursos reais de IA)

---

## 2. Como Rodar o Backend (Python FastAPI)

1. Entre no diretório do backend:
   ```bash
   cd backend
   ```
2. Ative o ambiente virtual:
   - **Windows (PowerShell):**
     ```powershell
     .\venv\Scripts\Activate.ps1
     ```
   - **Linux / macOS:**
     ```bash
     source venv/bin/activate
     ```
3. Defina sua chave de API do Gemini (opcional):
   - **Windows (PowerShell):**
     ```powershell
     $env:GEMINI_API_KEY="SUA_CHAVE_AQUI"
     ```
   - **Linux / macOS:**
     ```bash
     export GEMINI_API_KEY="SUA_CHAVE_AQUI"
     ```
4. Execute o servidor de desenvolvimento:
   ```bash
   uvicorn app.main:app --reload --port 8000
   ```
5. Acesse as rotas interativas (Swagger):
   - Documentação: [http://localhost:8000/docs](http://localhost:8000/docs)
   - Ferramentas WebMCP: [http://localhost:8000/api/v1/webmcp/tools](http://localhost:8000/api/v1/webmcp/tools)

---

## 3. Como Rodar o Frontend (Flutter)

1. Entre no diretório do frontend:
   ```bash
   cd frontend
   ```
2. Baixe e instale as dependências:
   ```bash
   flutter pub get
   ```
3. Inicie o aplicativo para testes no navegador Web ou Desktop:
   - **Para rodar na Web (Chrome):**
     ```bash
     flutter run -d chrome
     ```
   - **Para rodar no Windows (Desktop):**
     ```bash
     flutter run -d windows
     ```

---

## 4. Testando a Simulação Multi-Tenant
- Por padrão, o aplicativo é iniciado no tenant `"default"`.
- Acesse a tela de **Configurações** no menu lateral do aplicativo e altere o campo **Tenant ID** para simular inquilinos distintos (como `empresa_a`, `empresa_b`). A lista de POPs e o banco de dados se isolarão de acordo.
