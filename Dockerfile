FROM python:3.12

WORKDIR /MYAPP

COPY ..

EXPOSE 5000

CMD ["python" "hello.py"]
