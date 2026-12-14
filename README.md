# Provisioning a Docker Container with Terraform (IaC)

This project demonstrates Infrastructure as Code (IaC) using **Terraform** and the **`kreuzwerker/docker`** provider to automate pulling an `nginx:alpine` image and deploying a local Nginx web server container.

---

## 📋 Prerequisites

Before running this project, ensure you have the following installed and running:
* [Terraform](https://hashicorp.com) (`v1.0+`)
* [Docker](https://docker.com) (Docker Engine or Docker Desktop running locally)
* Git

---

## 📁 Project Structure

```text
Task3-IAC/
├── .gitignore             # Excludes local state files and provider binaries
├── .terraform.lock.hcl    # Locks the exact provider version for consistency
├── main.tf                # Terraform configuration for Docker image & container
├── screenshots/           # Verification screenshots
│   ├── nginx-browser.png
│   └── docker-ps.png
└── README.md              # Project documentation
```

---

## ⚙️ Configuration Overview

The `main.tf` configuration defines two primary resources using the `kreuzwerker/docker` (`~> 4.7.0`) provider:

1. **`docker_image.nginx_image`**: Pulls the lightweight `nginx:alpine` image from Docker Hub.
2. **`docker_container.app_container`**:
   * **Container Name**: `terraform-docker-container`
   * **Image**: Referenced dynamically via `docker_image.nginx_image.image_id`
   * **Port Mapping**: Maps host port **`8082`** to container port **`80`** (`8082:80`)
   * **Restart Policy**: `unless-stopped`

---

## 🚀 Usage Instructions

### 1. Clone the Repository
```bash
git clone <your-repository-url>
cd Task3-IAC
```

### 2. Initialize Terraform
Download the required `kreuzwerker/docker` provider plugin:
```bash
terraform init
```

### 3. Preview the Execution Plan
Verify the resources Terraform will create before applying changes:
```bash
terraform plan
```

### 4. Apply the Configuration
Provision the Docker image and start the container:
```bash
terraform apply -auto-approve
```

### 5. Destroy Infrastructure (Cleanup)
When you are finished, tear down the container and image managed by Terraform:
```bash
terraform destroy -auto-approve
```

---

## ✅ Verification

### 1. Check Running Container (`docker ps`)
Confirm the container is active and bound to port `8082`:

```bash
\$ docker ps
CONTAINER ID   IMAGE          COMMAND                  CREATED          STATUS          PORTS                  NAMES
daa86fa821c9   7e8ff0a32da3   "/docker-entrypoint.…"   17 minutes ago   Up 17 minutes   0.0.0.0:8082->80/tcp   terraform-docker-container
```

<img width="1687" height="72" alt="Screenshot 2026-12-14 151514" src="https://github.com/user-attachments/assets/ba8a4bf8-800c-4718-a493-40a318f7e9b7" />
<img width="1912" height="957" alt="Screenshot 2026-12-14 145800" src="https://github.com/user-attachments/assets/a36595e8-ad7d-42c6-8081-50c53f202217" />


![Docker PS Verification](./screenshots/docker-ps.png)

### 2. Access Nginx in the Browser
Open **`http://localhost:8082`** in your web browser to confirm the Nginx welcome page loads properly:

![Nginx Browser Verification](./screenshots/nginx-browser.png)
