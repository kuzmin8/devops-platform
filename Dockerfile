FROM python:3.14-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app

RUN groupadd --gid 10001 appgroup \
    && useradd --uid 10001 --gid appgroup --no-create-home \
        --shell /usr/sbin/nologin appuser

COPY requirements.txt ./
RUN python -m pip install --no-cache-dir -r requirements.txt

COPY app/ ./app/
COPY gunicorn.conf.py ./
RUN chmod -R a+rX,go-w app gunicorn.conf.py

EXPOSE 5000
USER 10001:10001
CMD ["gunicorn", "--config", "gunicorn.conf.py", "app.main:app"]
