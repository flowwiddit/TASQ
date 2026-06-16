class RepositoryMemory:
    """Retrieval facade for code graph, semantic chunks, and run memory."""

    async def retrieve_code_context(self, query: str) -> list[str]:
        if "billing" in query.lower():
            return [
                "apps/api/src/modules/billing/billing.service.ts",
                "apps/api/prisma/schema.prisma",
            ]

        return [
            "README.md",
            "docs/tasq-platform-blueprint.md",
        ]
