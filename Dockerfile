FROM python:3.13-slim AS builder
RUN python -m pip install --no-cache-dir pdm
RUN pdm config python.use_venv false

COPY pyproject.toml pdm.lock /project/
WORKDIR /project
RUN pdm install --prod --no-lock --no-editable

FROM python:3.13-slim AS api
ENV PYTHONPATH=/project/pkgs

COPY src/ /project/pkgs/
COPY --from=builder /project/__pypackages__/3.13/lib /project/pkgs
WORKDIR /project
ENTRYPOINT ["python", "-m", "uvicorn"]
CMD ["sonamute.api:app", "--host", "0.0.0.0", "--port", "8000"]
