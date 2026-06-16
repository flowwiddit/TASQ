from pydantic_settings import BaseSettings, SettingsConfigDict


class RuntimeSettings(BaseSettings):
    model_config = SettingsConfigDict(env_prefix="TASQ_", env_file=".env", extra="ignore")

    api_base_url: str = "http://localhost:3000"
    redis_url: str = "redis://localhost:6379"
    qdrant_url: str = "http://localhost:6333"
    default_model: str = "policy:auto"
    max_agent_steps: int = 80
    max_cost_cents: int = 2500


settings = RuntimeSettings()
