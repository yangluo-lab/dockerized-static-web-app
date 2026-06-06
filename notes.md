# Project Notes

## Today's Goal

Start a simple cloud and DevOps learning project.

## What I created

- A project folder
- index.html
- Dockerfile
- README.md
- notes.md

## What I learned

- index.html is the homepage of a simple website.
- README.md explains what the project is and why it exists.
- notes.md is used to record my learning process.
- Dockerfile is used to describe how Docker should build and run the project.
- This project helps me connect HTML, Docker, Linux, AWS, and deployment concepts.

## Current Project Structure

```text
cloud-devops-learning-project/
├── Dockerfile
├── README.md
├── index.html
└── notes.md
```

## My Understanding

This project is not about building a complex website. It is about understanding how a simple app can be packaged, run, and later deployed.

## Dockerfile Notes

This Dockerfile uses nginx to serve the simple HTML page.

- FROM nginx:alpine means the project uses a lightweight nginx web server image.
- COPY index.html /usr/share/nginx/html/index.html means the HTML file is copied into nginx's default web page folder.
- EXPOSE 80 means the container is expected to serve web traffic on port 80.

## How to Build the Image

To build the Docker image, I can run:

docker build -t my-nginx-app .

This command creates a Docker image from the Dockerfile in the current project folder.

## How to Run the Container

To run the Docker container, I can use:

docker run -p 8080:80 --name my-nginx-container my-nginx-app

This starts a container from the image and maps port 8080 on my computer to port 80 inside the container.

After running it, I can open the app in the browser:

http://localhost:8080

## If I deploy this project to AWS EC2

At the moment, this project runs locally on my MacBook.

If I deploy this project to AWS EC2, it would run on a virtual server in the cloud. EC2 is the AWS service that provides cloud servers. In this project, EC2 would be the place where the application runs after deployment.

The EC2 instance would normally use Linux as the server operating system. Linux provides the environment for running Docker, managing project files, using command-line tools, and checking logs.

SSH would allow me to connect to the EC2 server remotely from my laptop. After connecting with SSH, I could run Linux commands, install Docker, pull the project code, build the Docker image, run the container, and troubleshoot problems.

Logs would help me understand what is happening on the server or inside the application. If the application does not work as expected, I could check logs to find error messages, failed requests, or container issues.

In simple terms, the deployment idea is:

My MacBook → GitHub → AWS EC2 Linux server → Docker container → Web app runs online

## SSH and Logs Notes

### SSH

SSH means Secure Shell.

SSH is used to connect to a remote server securely from a local computer.

In this project, SSH would be used to connect from my MacBook to an AWS EC2 Linux server.

After connecting to the server through SSH, I could:

- check project files
- run Linux commands
- install Docker
- pull code from GitHub
- build a Docker image
- run a Docker container
- restart the application
- check logs
- troubleshoot deployment issues

For example, if the app is not working on EC2, I could SSH into the server and check whether the Docker container is running.

### Logs

Logs are records of what happens in an application, container, or server.

Logs are useful because they help me understand problems instead of guessing.

Logs can show:

- whether the application started successfully
- whether a user request reached the server
- whether an error happened
- when the error happened
- what part of the system may be causing the issue

### Useful log commands

`tail` shows the last lines of a file.

Example:

```bash
tail app.log
```

## CI/CD Notes

CI means Continuous Integration. It means automatically checking, building, or testing code when changes are made.

CD means Continuous Delivery or Continuous Deployment. It means preparing or releasing code to an environment such as a server or cloud platform.

A pipeline is a series of automated steps that run in order.

Common pipeline steps include:

- build: package the code into something runnable, such as a Docker image
- test: check whether the project works correctly
- deploy: put the project onto a server or cloud environment

GitHub Actions is a tool in GitHub that can run automated workflows. For example, it can run a workflow when code is pushed to GitHub.

## How CI/CD could be used in this project

CI/CD could be used to make the update and deployment process more automatic and reliable.

In this project, a simple CI/CD workflow could work like this:

1. I update the HTML file or project files on my laptop.
2. I push the changes to GitHub.
3. GitHub Actions runs an automated workflow.
4. The workflow checks the project files.
5. The workflow builds the Docker image using the Dockerfile.
6. In the future, the workflow could help deploy the project to an AWS EC2 Linux server.

For this mini project, CI/CD is still at a concept level. However, connecting CI/CD to this project helps me understand how real cloud and DevOps teams update applications more safely and consistently.

## Dockerizing This Project

This is a simple web app. The goal of this project is to understand how a basic application can be packaged with Docker and later deployed to AWS EC2.

The most important file at this stage is the `Dockerfile`. The Dockerfile is used to build a Docker image. It defines the environment and setup steps needed to package and run the app.

In this project, the Dockerfile connects the simple web app with Docker. Without the Dockerfile, the app is just a local HTML file. With the Dockerfile, the app can be packaged into an image and run as a container.

The basic Docker workflow is:

```text
Dockerfile → docker build → image → docker run → container
```

## What Problem Docker Solves Here

Docker helps package the app and its running environment together.

Without Docker, I would need to set up the correct web server and environment manually on each machine. This could cause environment differences and configuration problems.

With Docker, the app can run in a consistent environment. The same Docker image can be used to run the app locally or later on a server.

For this mini project, Docker helps me understand how an app can be packaged, run, tested, and prepared for future cloud deployment.


## Docker Build / Run Practice Notes

Today I practised building and running a simple Dockerised static web app.

I built a Docker image from a Dockerfile using:

```bash
docker build -t my-nginx-app .
```

The `docker build` command creates a Docker image based on the instructions in the Dockerfile.

The `-t` option gives the image a name or tag. In this case, I named the image `my-nginx-app`.

The `.` means Docker uses the current project folder as the build context. This allows Docker to find the `Dockerfile` and the `index.html` file in the current folder.

After building the image, I checked it using:

```bash
docker images
```

I then ran a container from the image using:

```bash
docker run -d -p 8080:80 --name my-nginx-container my-nginx-app
```

The `docker run` command creates and starts a container from an image.

The `-d` option runs the container in the background.

The `-p 8080:80` option maps local port `8080` on my computer to port `80` inside the container.

The `--name my-nginx-container` option gives the container a clear name.

The final `my-nginx-app` tells Docker which image to use.

I opened the app in the browser at:

```text
http://localhost:8080
```

The web page loaded successfully.

I checked the running container using:

```bash
docker ps
```

I checked the container logs using:

```bash
docker logs my-nginx-container
```

In the logs, I saw a successful browser request:

```text
GET / HTTP/1.1" 200
```

This means Nginx successfully served the web page.

I also saw a `favicon.ico` 404 message. This is not a problem because the browser automatically looks for a website icon, but this project does not include one.

Finally, I stopped and removed the container using:

```bash
docker stop my-nginx-container
docker rm my-nginx-container
```

Summary:

* I built a Docker image from a Dockerfile.
* I ran a container from the image.
* I mapped local port 8080 to container port 80.
* I opened the app successfully at `http://localhost:8080`.
* I checked running containers and logs using Docker CLI.
* I stopped and removed the container after testing.
