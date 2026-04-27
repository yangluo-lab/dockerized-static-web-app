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