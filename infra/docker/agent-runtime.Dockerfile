FROM python:3.12-slim AS runner
WORKDIR /app
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1
COPY services/agent-runtime/pyproject.toml services/agent-runtime/pyproject.toml
COPY services/agent-runtime/tasq_runtime services/agent-runtime/tasq_runtime
RUN pip install --no-cache-dir services/agent-runtime
EXPOSE 8080
CMD ["uvicorn", "tasq_runtime.main:app", "--host", "0.0.0.0", "--port", "8080", "--app-dir", "services/agent-runtime"]
