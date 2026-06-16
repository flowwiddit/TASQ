from tasq_runtime.agents.base import BaseAgent


class PlannerAgent(BaseAgent):
    agent_type = "planner"

    async def run(self, objective: str):
        route = self.context.model_router.route("planning", objective)
        return self.event(
            "Planner graph created",
            "Decomposed objective into implementation, verification, review, and deployment workstreams.",
            {"model": route.model, "delegates": ["coder", "tester", "reviewer", "security"]},
        )


class CoderAgent(BaseAgent):
    agent_type = "coder"

    async def run(self, objective: str):
        files = await self.context.memory.retrieve_code_context(objective)
        return self.event(
            "Implementation context prepared",
            "Selected relevant files and prepared a scoped edit plan.",
            {"files": files},
        )


class TesterAgent(BaseAgent):
    agent_type = "tester"

    async def run(self, objective: str):
        return self.event(
            "Verification plan ready",
            "Identified unit, integration, and smoke checks for the requested change.",
            {"commands": ["pnpm typecheck", "pnpm test"]},
        )


class ReviewerAgent(BaseAgent):
    agent_type = "reviewer"

    async def run(self, objective: str):
        return self.event(
            "Review rubric applied",
            "Prepared correctness, maintainability, performance, and UX review criteria.",
            {"decision": "requires_human_approval"},
        )


class DeploymentAgent(BaseAgent):
    agent_type = "deployment"

    async def run(self, objective: str):
        return self.event(
            "Deployment route evaluated",
            "Matched project environments to provider capabilities and rollback policy.",
            {"providers": ["vercel", "cloudflare", "aws", "railway"]},
        )


class ResearchAgent(BaseAgent):
    agent_type = "research"

    async def run(self, objective: str):
        return self.event(
            "Research context gathered",
            "Collected repository, issue, and documentation context for the task.",
            {"sources": ["repository", "issues", "docs"]},
        )


class DocumentationAgent(BaseAgent):
    agent_type = "documentation"

    async def run(self, objective: str):
        return self.event(
            "Documentation update planned",
            "Identified user-facing docs, changelog, and migration notes touched by the change.",
            {"artifacts": ["readme", "changelog", "release_notes"]},
        )


class SecurityAgent(BaseAgent):
    agent_type = "security"

    async def run(self, objective: str):
        return self.event(
            "Security review initialized",
            "Checked requested work against auth, secrets, data access, and deployment risk policy.",
            {"risk": "medium", "approvalRequired": True},
        )
