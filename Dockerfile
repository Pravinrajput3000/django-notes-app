FROM python:3.9

# set workdir
WORKDIR /app

# copy only req file
COPY requirements.txt .

# install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# copy full project
COPY . .

# expose port
EXPOSE 8000

# start server
CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]

