from abc import ABC, abstractmethod

from tasq_runtime.events.models import AgentStepEvent, AgentType, RuntimePolicy
from tasq_runtime.memory.repository_memory import RepositoryMemory
from tasq_runtime.routing.model_router import ModelRouter
from tasq_runtime.tools.registry import ToolRegistry


class AgentContext:
    def __init__(
        self,
        policy: RuntimePolicy,
        memory: RepositoryMemory,
        tools: ToolRegistry,
        model_router: ModelRouter,
    ) -> None:
        self.policy = policy
        self.memory = memory
        self.tools = tools
        self.model_router = model_router


class BaseAgent(ABC):
    agent_type: AgentType

    def __init__(self, context: AgentContext) -> None:
        self.context = context

    @abstractmethod
    async def run(self, objective: str) -> AgentStepEvent:
        """Execute one high-level agent step and return a structured event."""

    def event(self, title: str, summary: str, payload: dict[str, object] | None = None) -> AgentStepEvent:
        return AgentStepEvent(
            organization_id=self.context.policy.organization_id,
            tasq_id=self.context.policy.tasq_id,
            agent_run_id=self.context.policy.agent_run_id,
            agent_type=self.agent_type,
            title=title,
            summary=summary,
            payload=payload or {},
        )
