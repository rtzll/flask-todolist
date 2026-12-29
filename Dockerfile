FROM ghcr.io/astral-sh/uv:0.14.0@sha256:63f073253f2826c7776cfd6072c08003422c4ada0ed87c7edc734ad2358f2c7f AS uv
FROM python:3.14.11-alpine@sha256:9d944bbbe74e157fd2489f44c5217fdf29c5edde90a11f1a99626570ae0ce193 AS base

COPY --from=uv /uv /usr/local/bin/uv

WORKDIR /code
ENV UV_PYTHON_DOWNLOADS=never UV_LOCKED=1 PATH="/code/.venv/bin:$PATH"

COPY pyproject.toml uv.lock ./
RUN uv sync --locked --no-dev --no-cache

COPY app/ app/
COPY migrations/ migrations/
COPY config.py todolist.py ./

FROM base AS dev
RUN uv sync --locked --dev --no-cache
COPY utils/ utils/
COPY tests/ tests/
