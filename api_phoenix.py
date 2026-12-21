from fastapi import FastAPI
from pydantic import BaseModel
from typing import Dict, Any, List

from phoenixengine_v3 import PhoenixEngineV3, PhoenixConfig
from qpe_engine import QPEEngine
from dragon_node import DragonNode
from vinculum_primum import VinculumPrimum

class ChainModel(BaseModel):
    state: Dict[str, Any]
    ops: List[str]

class StateModel(BaseModel):
    state: Dict[str, Any]

class DiffModel(BaseModel):
    before: Dict[str, Any]
    after: Dict[str, Any]

config = PhoenixConfig(allow_apex_escape=True, divide_to_zero_entropy_max=0.15)
phoenix = PhoenixEngineV3(config)
qpe = QPEEngine()
dragon = DragonNode()
vinculum = VinculumPrimum(qpe, dragon)

app = FastAPI(title="Phoenix 2.0 Apex Engine API")

@app.post("/apply-chain")
def apply_chain(payload: ChainModel):
    state = phoenix.apply_chain(payload.ops, payload.state)
    state = vinculum.route(state)
    report = phoenix.verify_convergence(state)
    return {"state": state, "report": report}

@app.post("/verify")
def verify(payload: StateModel):
    return phoenix.verify_convergence(payload.state)

@app.post("/diff")
def diff(payload: DiffModel):
    return {"delta": phoenix.diff(payload.before, payload.after)}

@app.post("/undo-last")
def undo_last(payload: StateModel):
    state = phoenix.undo_last(payload.state)
    report = phoenix.verify_convergence(state)
    return {"state": state, "report": report}
