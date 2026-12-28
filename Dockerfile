FROM python:3.12-bookworm as builder

ENV POETRY_VERSION=2.4.3
RUN python3 -m pip install poetry==$POETRY_VERSION

WORKDIR /app

COPY poetry.lock pyproject.toml ./
RUN poetry config virtualenvs.in-project true --local
RUN poetry install --only main --no-root

FROM python:3.12-bookworm as runtime

WORKDIR /app

ENV PATH="/app/.venv/bin:$PATH"

COPY --from=builder /app/.venv /app/.venv
COPY app /app/app

EXPOSE 8000

ENTRYPOINT ["uvicorn", "app:app", "--port", "8000"]
