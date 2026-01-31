🚀 Dockerized Static Website Deployment (Nginx)

This project demonstrates end-to-end Docker workflow for deploying a static HTML website using Nginx, Docker, and Docker Hub.
It covers everything from building Docker images to pushing and deploying them from Docker Hub.

📌 Project Overview

Built a Docker image for a static website

Used Nginx as a web server

Containerized the application using Docker

Pushed the image to Docker Hub

Deployed the website using a Docker container

🛠️ Technologies Used

Docker

Nginx

HTML

Docker Hub

Linux Commands

📂 Project Structure
.
├── Dockerfile
├── index.html
├── about.html
├── contact.html
└── README.md

📝 Dockerfile
# Use official lightweight Nginx image
FROM nginx:alpine

# Remove default Nginx content
RUN rm -rf /usr/share/nginx/html/*

# Copy website files to Nginx directory
COPY . /usr/share/nginx/html

# Expose port 80
EXPOSE 80

# Start Nginx in foreground
CMD ["nginx", "-g", "daemon off;"]

🔧 Step 1: Build Docker Image
docker build -t index-page-app .


✔ Creates a Docker image using the Dockerfile
✔ index-page-app is the image name

▶ Step 2: Run Docker Container
docker run -d -p 8080:80 index-page-app


-d → detached mode

8080 → host port

80 → container port

🌐 Access the website:

http://localhost:8080

🔐 Step 3: Login to Docker Hub
docker login


Enter:

Docker Hub username

Password or access token

🏷 Step 4: Tag Docker Image
docker tag index-page-app <dockerhub-username>/index-page-app:latest


Example:

docker tag index-page-app anjalisonavane/index-page-app:latest

☁ Step 5: Push Image to Docker Hub
docker push anjalisonavane/index-page-app:latest


✔ Image is now available publicly on Docker Hub

📦 Docker Hub Repository

You can pull and run this image directly:

docker pull anjalisonavane/index-page-app:latest
docker run -d -p 8080:80 anjalisonavane/index-page-app

🧠 Key Learnings

Docker image creation using Dockerfile

Containerizing static web applications

Using Nginx inside Docker

Image tagging and versioning

Publishing images to Docker Hub

Deploying applications using containers
