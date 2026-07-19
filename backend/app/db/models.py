from typing import Optional, List
from sqlmodel import SQLModel, Field
import json
from datetime import datetime

class POPBase(SQLModel):
    title: str
    area: str
    objective: str
    responsible: str
    prepared_by: Optional[str] = ""
    reviewer: Optional[str] = ""
    approver: Optional[str] = ""
    observations: Optional[str] = ""
    version: str = "1.0"
    status: str = "draft"  # draft, published, review
    tenant_id: str = "default"

class POP(POPBase, table=True):
    id: Optional[int] = Field(default=None, primary_key=True)
    materials_json: str = Field(default="[]")  # Armazenado como JSON array de strings
    steps_json: str = Field(default="[]")      # Armazenado como JSON array de objetos {title, description}
    risks_json: str = Field(default="[]")      # Armazenado como JSON array de strings
    last_updated: str = Field(default_factory=lambda: datetime.utcnow().strftime("%Y-%m-%d"))

    @property
    def materials(self) -> List[str]:
        try:
            return json.loads(self.materials_json)
        except Exception:
            return []

    @materials.setter
    def materials(self, value: List[str]):
        self.materials_json = json.dumps(value)

    @property
    def steps(self) -> List[dict]:
        try:
            return json.loads(self.steps_json)
        except Exception:
            return []

    @steps.setter
    def steps(self, value: List[dict]):
        self.steps_json = json.dumps(value)

    @property
    def risks(self) -> List[str]:
        try:
            return json.loads(self.risks_json)
        except Exception:
            return []

    @risks.setter
    def risks(self, value: List[str]):
        self.risks_json = json.dumps(value)

class POPCreate(POPBase):
    materials: List[str] = []
    steps: List[dict] = []  # Lista de dicionários com {title, description}
    risks: List[str] = []

class POPUpdate(SQLModel):
    title: Optional[str] = None
    area: Optional[str] = None
    objective: Optional[str] = None
    responsible: Optional[str] = None
    prepared_by: Optional[str] = None
    reviewer: Optional[str] = None
    approver: Optional[str] = None
    observations: Optional[str] = None
    version: Optional[str] = None
    status: Optional[str] = None
    materials: Optional[List[str]] = None
    steps: Optional[List[dict]] = None
    risks: Optional[List[str]] = None

class POPResponse(POPBase):
    id: int
    materials: List[str] = []
    steps: List[dict] = []
    risks: List[str] = []
    last_updated: str
