from datetime import datetime, timezone
from typing import Any, Literal
from uuid import uuid4

from pydantic import BaseModel, Field

AgentType = Literal[
    "planner",
    "coder",
    "reviewer",
    "tester",
    "deployment",
    "research",
    "documentation",
    "security",
]


class RuntimePolicy(BaseModel):
    organization_id: str
    tasq_id: str
    agent_run_id: str
    allowed_tools: list[str] = Field(default_factory=list)
    model_policy: str = "policy:auto"
    max_cost_cents: int = 2500
    requires_human_approval: bool = True


class AgentStepEvent(BaseModel):
    id: str = Field(default_factory=lambda: f"evt_{uuid4().hex}")
    type: str = "agent.step.created"
    organization_id: str
    tasq_id: str
    agent_run_id: str
    agent_type: AgentType
    title: str
    summary: str
    payload: dict[str, Any] = Field(default_factory=dict)
    occurred_at: datetime = Field(default_factory=lambda: datetime.now(timezone.utc))
