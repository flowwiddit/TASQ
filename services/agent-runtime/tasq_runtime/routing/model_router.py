from dataclasses import dataclass


@dataclass(frozen=True)
class ModelRoute:
    model: str
    provider: str
    reason: str


class ModelRouter:
    def __init__(self, default_model: str = "policy:auto") -> None:
        self.default_model = default_model

    def route(self, capability: str, prompt: str) -> ModelRoute:
        if self.default_model != "policy:auto":
            return ModelRoute(model=self.default_model, provider="configured", reason="Explicit runtime model.")

        if capability in {"security", "review"} or "production" in prompt.lower():
            return ModelRoute(model="high-reasoning", provider="policy", reason="High-risk reasoning path.")

        if capability in {"coding", "planning"}:
            return ModelRoute(model="balanced-coding", provider="policy", reason="Default engineering route.")

        return ModelRoute(model="fast-general", provider="policy", reason="Low-risk support task.")
