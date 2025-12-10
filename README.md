# 🐳 Docker + Node.js Starter Guide

This project is an educational example demonstrating how to package (containerize) and run a simple **Node.js (Express)** application using **Docker**.

The goal is not just to run the app, but to understand the logic behind the `Dockerfile` and `docker-compose.yml` configurations.

## 🚀 Quick Start

You need **Docker Desktop** or **Docker Engine** installed on your machine. You do **not** need Node.js installed locally to run this!

### 1. Clone the Repository

```bash
git clone https://github.com/aligunesv/docker-nodejs-starter.git
````
```bash
cd docker-nodejs-starter
````

### 2\. Start the Application

Run the entire environment with a single command using Docker Compose:

```bash
docker-compose up --build
```

*Note: The `--build` flag ensures the image is rebuilt if you have made changes to the code.*

### 3\. Test in Browser

Open your browser and visit:
[http://localhost:3000](https://www.google.com/search?q=http://localhost:3000)

-----

## 🧐 How It Works (The Educational Part)

Here is a breakdown of why we created these specific files and what they do:

### 1\. `Dockerfile` (The Recipe)

This file tells Docker how to build the "virtual computer" (container) for our app.

  - **FROM node:18-alpine:** We use a lightweight Linux distribution (Alpine) with Node.js pre-installed to keep the image size small.
  - **WORKDIR /app:** Sets the working directory inside the container to `/app`.
  - **COPY package\*.json .:** *Key Concept:* We copy the package file **before** the source code. This allows Docker to cache the installed modules. If you change your code but not your dependencies, Docker skips the install step, making builds much faster.
  - **RUN npm install:** Installs the dependencies inside the container.

### 2\. `.dockerignore` (The Filter)

Just like `.gitignore`, this tells Docker what **not** to copy into the container.

  - **node\_modules:** We exclude this folder intentionally. Docker should install the modules itself (inside the Linux container) to ensure compatibility. This prevents the "It works on my machine" issue.

### 3\. `docker-compose.yml` (The Conductor)

Instead of running long, complex Docker commands, we define everything here.

  - **volumes:** Maps your local folder to the container. This enables **Hot Reloading** workflow if you change code on your laptop, it updates inside the container immediately.
  - **ports:** `"3000:3000"` maps port 3000 on your computer to port 3000 inside the container.

-----

## 🛠 Common Commands

Here are some useful commands for your development workflow:

| Command | Description |
| :--- | :--- |
| `docker-compose up` | Starts the application and shows logs in the terminal. |
| `docker-compose up -d` | Starts the application in the background (detached mode). |
| `docker-compose down` | Stops and removes the containers. |
| `docker-compose logs -f` | Follows the logs of the running container. |

## 📂 Project Structure

```text
.
├── Dockerfile          # Instructions to build the image
├── docker-compose.yml  # Service configuration
├── .dockerignore       # Files to exclude from the image
├── package.json        # App dependencies
├── index.js            # Main application entry point
└── README.md           # Documentation
```

## 🤝 Contributing

This project is for educational purposes. If you learn something new about Docker or Node.js, feel free to fork the repo and improve it\!
**Happy Coding! 🐋**
