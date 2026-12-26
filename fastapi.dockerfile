FROM python:3.12

WORKDIR /code

COPY ./backend/requirements/base.txt /code/requirements/base.txt
RUN pip install --no-cache-dir --upgrade -r /code/requirements/base.txt

COPY __init__.py /code/__init__.py
COPY ./backend /code/backend
COPY ./utils /code/utils
COPY ./__init__.py /code/backend/__init__.py

EXPOSE 8000

CMD ["uvicorn", "src.main:app", "--host", "0.0.0.0", "--port", "8000", "--workers", "2", "--app-dir", "/code/backend"]
