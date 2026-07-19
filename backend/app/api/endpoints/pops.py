from fastapi import APIRouter, Depends, Header, HTTPException, status
from sqlmodel import Session, select
from typing import List, Optional
from app.db.session import get_session
from app.db.models import POP, POPCreate, POPUpdate, POPResponse
from datetime import datetime

router = APIRouter()

def get_tenant_id(x_tenant_id: str = Header(default="default")) -> str:
    return x_tenant_id

@router.get("/", response_model=List[POPResponse])
def read_pops(
    session: Session = Depends(get_session),
    tenant_id: str = Depends(get_tenant_id),
    status_filter: Optional[str] = None
):
    query = select(POP).where(POP.tenant_id == tenant_id)
    if status_filter:
        query = query.where(POP.status == status_filter)
    
    db_pops = session.exec(query).all()
    
    # Mapear para POPResponse
    response_list = []
    for db_pop in db_pops:
        res = POPResponse(**db_pop.model_dump())
        res.materials = db_pop.materials
        res.steps = db_pop.steps
        res.risks = db_pop.risks
        response_list.append(res)
        
    return response_list

@router.get("/{pop_id}", response_model=POPResponse)
def read_pop(
    pop_id: int,
    session: Session = Depends(get_session),
    tenant_id: str = Depends(get_tenant_id)
):
    db_pop = session.get(POP, pop_id)
    if not db_pop or db_pop.tenant_id != tenant_id:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND, 
            detail="Procedimento não encontrado"
        )
        
    res = POPResponse(**db_pop.model_dump())
    res.materials = db_pop.materials
    res.steps = db_pop.steps
    res.risks = db_pop.risks
    return res

@router.post("/", response_model=POPResponse)
def create_pop(
    pop_in: POPCreate,
    session: Session = Depends(get_session),
    tenant_id: str = Depends(get_tenant_id)
):
    # Criar registro
    db_pop = POP(
        title=pop_in.title,
        area=pop_in.area,
        objective=pop_in.objective,
        responsible=pop_in.responsible,
        prepared_by=pop_in.prepared_by,
        reviewer=pop_in.reviewer,
        approver=pop_in.approver,
        observations=pop_in.observations,
        version=pop_in.version,
        status=pop_in.status,
        tenant_id=tenant_id
    )
    db_pop.materials = pop_in.materials
    db_pop.steps = pop_in.steps
    db_pop.risks = pop_in.risks
    
    session.add(db_pop)
    session.commit()
    session.refresh(db_pop)
    
    res = POPResponse(**db_pop.model_dump())
    res.materials = db_pop.materials
    res.steps = db_pop.steps
    res.risks = db_pop.risks
    return res

@router.put("/{pop_id}", response_model=POPResponse)
def update_pop(
    pop_id: int,
    pop_in: POPUpdate,
    session: Session = Depends(get_session),
    tenant_id: str = Depends(get_tenant_id)
):
    db_pop = session.get(POP, pop_id)
    if not db_pop or db_pop.tenant_id != tenant_id:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND, 
            detail="Procedimento não encontrado"
        )
        
    update_data = pop_in.model_dump(exclude_unset=True)
    
    for key, value in update_data.items():
        if key in ["materials", "steps", "risks"]:
            if key == "materials" and pop_in.materials is not None:
                db_pop.materials = pop_in.materials
            elif key == "steps" and pop_in.steps is not None:
                db_pop.steps = pop_in.steps
            elif key == "risks" and pop_in.risks is not None:
                db_pop.risks = pop_in.risks
        else:
            setattr(db_pop, key, value)
            
    db_pop.last_updated = datetime.utcnow().strftime("%Y-%m-%d")
    
    session.add(db_pop)
    session.commit()
    session.refresh(db_pop)
    
    res = POPResponse(**db_pop.model_dump())
    res.materials = db_pop.materials
    res.steps = db_pop.steps
    res.risks = db_pop.risks
    return res

@router.delete("/{pop_id}")
def delete_pop(
    pop_id: int,
    session: Session = Depends(get_session),
    tenant_id: str = Depends(get_tenant_id)
):
    db_pop = session.get(POP, pop_id)
    if not db_pop or db_pop.tenant_id != tenant_id:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND, 
            detail="Procedimento não encontrado"
        )
        
    session.delete(db_pop)
    session.commit()
    return {"status": "success", "message": f"Procedimento {pop_id} deletado."}
