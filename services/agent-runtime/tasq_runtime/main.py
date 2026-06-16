from fastapi import FastAPI
from pydantic import BaseModel, Field

from tasq_runtime.events.models import RuntimePolicy
from tasq_runtime.graph import build_runner

app = FastAPI(title="TASQ Agent Runtime", version="0.1.0")
runner = build_runner()


class RunAgentGraphRequest(BaseModel):
    objective: str = Field(min_length=10)
    policy: RuntimePolicy


@app.get("/health")
async def health() -> dict[str, str]:
    return {"status": "ok", "service": "tasq-agent-runtime"}


@app.post("/runs")
async def run_agent_graph(request: RunAgentGraphRequest):
    events = await runner.run(policy=request.policy, objective=request.objective)
    return {"events": [event.model_dump(mode="json") for event in events]}
