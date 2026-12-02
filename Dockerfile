FROM python:alpine
RUN mkdir /app
WORKDIR /app
COPY ./sample_app.py /app/
COPY ./static /app/static/
COPY ./templates /app/templates/
RUN pip install flask
EXPOSE 8080
CMD python3 /app/sample_app.py