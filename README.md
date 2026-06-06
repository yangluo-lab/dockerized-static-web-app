# Dockerized Static Web App Deployment Project

## Project Overview

This is a simple static web application containerised with Docker and served using Nginx. The project demonstrates how a basic web app can be packaged into a Docker image, run as a container, accessed through port mapping, and prepared for future deployment to AWS EC2.

## Project Status

This project currently runs locally using Docker and Nginx. It includes a Dockerfile, local build/run instructions, basic container log inspection, and troubleshooting notes. Future improvements may include deployment to AWS EC2 and a simple GitHub Actions CI/CD workflow.

## Why I built this

I built this project because I wanted to turn abstract cloud and DevOps concepts into something practical. Instead of only learning separate terms, I want to understand how a simple application can be packaged, run, and potentially deployed to the cloud.

## Key Learning Outcomes

Through this project, I practised:

- Creating a simple static web page with HTML
- Writing a Dockerfile using the Nginx base image
- Building a Docker image from a project directory
- Running a Docker container in detached mode
- Mapping a local port to a container port
- Checking running containers with Docker CLI
- Reading container logs for basic troubleshooting
- Understanding how this project could later be deployed to AWS EC2

## Technologies

- HTML
- Docker
- Nginx
- Linux basics
- Git and GitHub
- AWS EC2 concept
- SSH concept
- Basic logs and troubleshooting concept

## Project Structure

```text

dockerized-static-web-app/

├── Dockerfile
├── README.md
├── index.html
├── notes.md
└── .gitignore
```

## What Docker Does in This Project

Docker packages the application and its environment into a container.

In this project, Docker uses a Nginx image to serve the HTML page. This means the project can run in a consistent environment instead of depending only on my local machine setup.

## How the Project Could Run on AWS EC2

In the future, this project could be deployed to an AWS EC2 instance.

The EC2 instance would act as a cloud server. I could connect to it using SSH, install Docker, copy or pull the project files, build the Docker image, and run the container on the server.

Linux would be the operating system environment on the EC2 server, and SSH would allow me to manage the server remotely.

## Future Deployment Idea

A future deployment flow could be:

1. Push project code to GitHub.
2. Connect to an AWS EC2 instance using SSH.
3. Install Docker on the EC2 Linux server.
4. Build the Docker image.
5. Run the Docker container.
6. Map the container port to the server port.
7. Access the application through the server public address.

## Future CI/CD Idea

In the future, GitHub Actions could be used to automate part of the process.

For example, when I push new code to GitHub, a workflow could check the project, build the Docker image, and eventually help deploy it to AWS EC2.

## How to run locally with Docker

This project can be run locally using Docker.

First, build the Docker image:

```bash
docker build -t my-nginx-app .
```

Then run a container from the image:

```bash
docker run -d -p 8080:80 --name my-nginx-container my-nginx-app
```

Open the application in the browser:

```text
http://localhost:8080
```

To check the running container:

```bash
docker ps
```

To view the container logs:

```bash
docker logs my-nginx-container
```

To stop and remove the container:

```bash
docker stop my-nginx-container
docker rm my-nginx-container
```

## Basic Troubleshooting

During testing, I used Docker CLI commands to check whether the container was running and to inspect logs.

The container logs showed a successful `GET / HTTP/1.1" 200` response, which confirmed that Nginx served the web page correctly.

I also noticed a `favicon.ico` 404 message. This was not a critical issue because the browser automatically requested a site icon, but this project does not include one.

Useful commands:

```bash

docker ps

docker logs my-nginx-container
```

