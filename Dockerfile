#Base Image
FROM python:3.11-slim

# Install git and update the package manager
RUN apt-get update && apt-get install -y git

#Pip update
RUN pip install --upgrade pip

#Clone repo from git repo
RUN git clone https://github.com/160Swiftly/Image_Classification_App.git /app

#Working Directory
WORKDIR /app

#Installing dependencies 
RUN pip install -r requirements.txt

EXPOSE 8000

CMD [ "python", "app.py" ]




