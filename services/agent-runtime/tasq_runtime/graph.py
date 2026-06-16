from tasq_runtime.agents.base import AgentContext
from tasq_runtime.agents.specialists import (
    CoderAgent,
    DeploymentAgent,
    DocumentationAgent,
    PlannerAgent,
    ResearchAgent,
    ReviewerAgent,
    SecurityAgent,
    TesterAgent,
)
from tasq_runtime.config import settings
from tasq_runtime.events.models import AgentStepEvent, RuntimePolicy
from tasq_runtime.memory.repository_memory import RepositoryMemory
from tasq_runtime.routing.model_router import ModelRouter
from tasq_runtime.tools.registry import ToolRegistry


class AgentGraphRunner:
    """LangGraph-ready orchestration facade for TASQ specialist agents."""

    def __init__(self, memory: RepositoryMemory, tools: ToolRegistry, router: ModelRouter) -> None:
        self.memory = memory
        self.tools = tools
        self.router = router

    async def run(self, policy: RuntimePolicy, objective: str) -> list[AgentStepEvent]:
        context = AgentContext(policy=policy, memory=self.memory, tools=self.tools, model_router=self.router)
        agents = [
            PlannerAgent(context),
            ResearchAgent(context),
            CoderAgent(context),
            TesterAgent(context),
            ReviewerAgent(context),
            SecurityAgent(context),
            DocumentationAgent(context),
            DeploymentAgent(context),
        ]

        events: list[AgentStepEvent] = []
        for agent in agents[: settings.max_agent_steps]:
            events.append(await agent.run(objective))

        return events


def build_runner() -> AgentGraphRunner:
    return AgentGraphRunner(
        memory=RepositoryMemory(),
        tools=ToolRegistry(),
        router=ModelRouter(default_model=settings.default_model),
    )
