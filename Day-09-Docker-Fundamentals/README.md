# Day 09 – Docker Fundamentals & Containerization

[⬅️ Day 08](../Day-08-Process-Monitoring/README.md) | [🏠 Main README](../README.md)

## Overview

On Day 9 I started learning **Docker**, the containerization platform used everywhere in modern DevOps workflows. I checked my Docker installation, troubleshot why `docker.service` didn't exist (I had **Docker Desktop** installed, not a standalone Docker Engine), explored **Docker contexts**, inspected the Docker environment, ran my first container, and deployed an **Nginx web server** in a container with port mapping.

## Learning Objectives

- Understand what Docker and containerization are
- Learn the difference between **images** and **containers**
- Understand the role of **Docker Hub**, the **Docker Client**, and the **Docker Engine**
- Learn what **Docker contexts** are and check which one is active
- Run Docker Desktop on Linux as a user-level service
- Run containers and map ports from the host to a container

## Topics Covered

| Topic | Description |
| --- | --- |
| Containerization | Packaging an app with everything it needs so it runs the same everywhere. |
| Docker Images | Read-only templates used to create containers. |
| Docker Containers | Running instances of an image. |
| Docker Hub | Public registry with ready-to-use images like `nginx` and `hello-world`. |
| Docker Client & Engine | The `docker` CLI (client) sends commands to the Docker Engine (server/daemon). |
| Docker Contexts | Let the CLI connect to different Docker environments. |
| Docker Desktop on Linux | Runs Docker inside a VM, managed as a **user** systemd service. |
| Port mapping | `-p host:container` makes a container's port reachable from the host. |

### Key terms

| Term | Meaning |
| --- | --- |
| **Image** | A template (app + dependencies) used to create containers |
| **Container** | A running (or stopped) instance of an image |
| **Registry** | A place that stores images. Docker Hub is the default |
| **Daemon (`dockerd`)** | The background service that builds and runs containers |
| **Context** | A named connection telling the CLI which Docker Engine to talk to |

## Commands Practiced

### 🐳 Checking the Docker installation

```bash
docker --version
```

Then I tried to manage Docker with `systemctl`:

```bash
sudo systemctl status docker
sudo systemctl start docker
```

This failed with:

```text
Unit docker.service could not be found.
```

### 🔧 Troubleshooting

| Command | What it does |
| --- | --- |
| `which docker` | Shows where the `docker` CLI binary is |
| `which dockerd` | Shows where the Docker daemon binary is (if installed) |
| `dpkg -l \| grep -E 'docker\|containerd'` | Lists installed Docker / containerd packages |
| `sudo systemctl list-unit-files \| grep docker` | Lists system-level Docker services |

```bash
which docker
which dockerd

dpkg -l | grep -E 'docker|containerd'

sudo systemctl list-unit-files | grep docker
```

The investigation showed that **Docker Desktop** was installed instead of a standalone Docker Engine. Docker Desktop runs as a **user** service, so it is managed with `systemctl --user` (no `sudo`):

```bash
systemctl --user start docker-desktop
systemctl --user status docker-desktop
```

### 🔀 Docker contexts

```bash
docker context ls
```

My active context was **`desktop-linux`**. Docker contexts let the same CLI connect to different Docker environments (for example, Docker Desktop or a native Docker Engine).

### 🔍 Inspecting the Docker environment

```bash
docker info
```

What I explored in the output:

- Docker **Client** and **Server** details
- Number of **containers** and **images**
- **Storage driver**
- **Operating system**
- **CPU** and **memory** available to Docker
- **Container runtime**

### ▶️ Running my first container

```bash
docker run hello-world
```

Docker couldn't find the image locally, so it **downloaded it from Docker Hub**, created a container, and ran it. Output:

```text
Hello from Docker!
```

### 📥 Downloading the Nginx image

```bash
docker pull nginx
```

Downloads the official Nginx image from Docker Hub without running it.

### 🌐 Running an Nginx container

```bash
docker run -d --name my-mginx-aarogya -p 8081:80 nginx
```

| Part | Description |
| --- | --- |
| `docker run` | Create and run a container |
| `-d` | Detached mode (runs in the background) |
| `--name my-mginx-aarogya` | Assign a name to the container |
| `-p 8081:80` | Map host port **8081** to container port **80** |
| `nginx` | The image to use |

Then I opened the server in the browser:

```text
http://localhost:8081
```

#### How port mapping works

```text
Browser ──> localhost:8081 (host) ──> port 80 (container) ──> Nginx
```

Nginx listens on port **80** inside the container. `-p 8081:80` forwards traffic from port **8081** on my laptop to that port.

### 📋 Managing containers and images

| Command | What it does |
| --- | --- |
| `docker ps` | List **running** containers |
| `docker ps -a` | List **all** containers (including stopped) |
| `docker images` | List downloaded images |
| `docker logs my-mginx-aarogya` | Show the container's logs |
| `docker stop my-mginx-aarogya` | Stop the container |
| `docker start my-mginx-aarogya` | Start the stopped container again |

```bash
docker ps
docker ps -a
docker images
docker logs my-mginx-aarogya
docker stop my-mginx-aarogya
docker start my-mginx-aarogya
```

## Practical Implementation

My Day 9 session, in order:

```bash
docker --version
sudo systemctl status docker          # Unit docker.service could not be found.
sudo systemctl start docker
which docker
which dockerd
dpkg -l | grep -E 'docker|containerd'
sudo systemctl list-unit-files | grep docker
systemctl --user start docker-desktop
systemctl --user status docker-desktop
docker context ls                     # active: desktop-linux
docker info
docker run hello-world                # Hello from Docker!
docker pull nginx
docker run -d --name my-mginx-aarogya -p 8081:80 nginx
# opened http://localhost:8081 in the browser
docker ps
docker ps -a
docker images
docker logs my-mginx-aarogya
docker stop my-mginx-aarogya
docker start my-mginx-aarogya
```

## Mini Project

### 🌐 Nginx Web Server in a Docker Container

**Goal:** run a real web server without installing Nginx on my laptop.

1. Start Docker Desktop: `systemctl --user start docker-desktop`
2. Pull the image: `docker pull nginx`
3. Run it in the background with port mapping: `docker run -d --name my-mginx-aarogya -p 8081:80 nginx`
4. Verify it is running: `docker ps`
5. Open `http://localhost:8081` and see the **"Welcome to nginx!"** page
6. Check the access logs: `docker logs my-mginx-aarogya`
7. Stop and start it again: `docker stop` / `docker start`

> 💡 Nginx was never installed on my host system. Everything it needs lives inside the image, which is the whole point of containers.

## What I Learned

- Docker makes application deployment more consistent.
- Images are templates used to create containers.
- Docker Hub provides ready-to-use images.
- Docker Desktop can run as a user-level service on Linux (`systemctl --user`).
- Docker contexts decide which Docker environment the CLI talks to.
- Port mapping (`-p host:container`) allows access to containerized applications.
- Nginx can run inside a Docker container with a single command.

## Challenges Faced

| Problem | What happened | Fix / lesson |
| --- | --- | --- |
| `sudo systemctl start docker` | `Unit docker.service could not be found.` | Docker Desktop was installed, not Docker Engine. Started it with `systemctl --user start docker-desktop` |
| Finding what was installed | Wasn't sure which Docker setup I had | Used `which`, `dpkg -l`, and `systemctl list-unit-files` to investigate |
| Container name | Typed `my-mginx-aarogya` instead of `my-nginx-aarogya` | Works fine, but I must use the exact same name in `logs`, `stop`, and `start` |

## Conclusion

Day 9 was my first step into containers. I learned the difference between images and containers, figured out how Docker Desktop runs on Linux, and deployed a working Nginx server in seconds. Next, I want to learn the container lifecycle and build my own images.

### Next learning goals

- Docker container lifecycle
- Dockerfiles
- Building custom images
- Docker volumes
- Docker networks
- Docker Compose

---

[⬅️ Day 08](../Day-08-Process-Monitoring/README.md) | [🏠 Main README](../README.md)
