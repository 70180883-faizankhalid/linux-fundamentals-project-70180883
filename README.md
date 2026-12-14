# Linux Fundamentals Project – AWS Portfolio Website

## 1. Project Overview

This project demonstrates the deployment and security hardening of a personal portfolio website using AWS EC2, Ubuntu Linux, Docker, Bash scripting, Cron jobs, and GitHub.

The website presents my academic background, technical skills, and projects related to Robotics and Artificial Intelligence.

## 2. Technologies Used

- AWS EC2
- Ubuntu Server
- Docker
- Nginx
- HTML5 and CSS3
- Bash Scripting
- Cron
- Git and GitHub

## 3. Website Features

The portfolio website contains four linked pages:

- Home
- About
- Projects
- Contact

Additional features:
- Responsive CSS styling
- Technical skills section
- Project descriptions
- Website health check endpoint

## 4. Docker Deployment

The website is packaged using Docker with the official Nginx Alpine image.

### Build Docker Image

```bash
docker build -t mysite:1.0 .
```

### Run Docker Container

```bash
docker run -d --name mysite-container --restart unless-stopped -p 80:80 mysite:1.0
```

### Verify Container

```bash
docker ps
```

The website is served through Nginx on HTTP port 80.

## 5. Bash Automation

Three Bash scripts are included in the `scripts/` directory.

- `deploy.sh` – Builds the Docker image and deploys the website.
- `healthcheck.sh` – Checks website availability and records the result.
- `backup.sh` – Creates timestamped backups and retains the latest three backups.

### Run Deployment Script

```bash
./scripts/deploy.sh
```

### Run Health Check

```bash
./scripts/healthcheck.sh
```

### Run Backup Script

```bash
./scripts/backup.sh
```

## 6. Scheduled Tasks Using Cron

Cron jobs automate routine server maintenance.

- Website health checks run every five minutes.
- Website backups run daily at 02:00.

View scheduled jobs:

```bash
crontab -l
```

## 7. Server Security and Hardening

The following security measures were implemented:

1. System packages updated.
2. Automatic security updates enabled using unattended-upgrades.
3. SSH root login disabled.
4. SSH password authentication disabled.
5. SSH maximum authentication attempts limited to three.
6. UFW firewall enabled with SSH and HTTP rules.
7. Unnecessary Apache packages removed.
8. Bash script permissions restricted to 750.
9. SSH login activity monitored.
10. Lynis security audit performed.

## 8. Website Health Check

The website includes a health check file:

`site/health.txt`

Expected response:

```text
OK
```

The health check endpoint is:

`http://PUBLIC_IP/health.txt`

Replace `PUBLIC_IP` with the current public IP address of the EC2 instance.

## 9. Project Structure

```text
linux-fundamentals-project/
├── site/
│   ├── index.html
│   ├── about.html
│   ├── projects.html
│   ├── contact.html
│   ├── style.css
│   ├── health.txt
│   └── images/
├── scripts/
│   ├── deploy.sh
│   ├── healthcheck.sh
│   └── backup.sh
├── evidence/
├── Dockerfile
├── .dockerignore
├── .gitignore
└── README.md
```

## 10. Author

**Faizan Khalid**

BS Robotics and Artificial Intelligence  
The University of Lahore

GitHub: https://github.com/70180883-faizankhalid

---

This project was developed as part of the Linux Fundamentals course to demonstrate practical skills in Linux administration, cloud deployment, containerization, automation, and server security.

## Security and Maintenance

- Automatic security updates are enabled.
- SSH root login and password authentication are disabled.
- UFW firewall allows SSH and HTTP traffic.
- Project scripts use restricted permissions.
- Lynis is used for security auditing.
- Automated health checks run every five minutes.
- Daily backups are scheduled using cron.
- Docker container uses the unless-stopped restart policy.

## Monitoring Commands

Check website health:

    ./scripts/healthcheck.sh

Create a backup:

    ./scripts/backup.sh

Check Docker containers:

    docker ps

## Project Structure

- `site/` - Portfolio website pages, styles, and images.
- `scripts/deploy.sh` - Builds and deploys the Docker container.
- `scripts/healthcheck.sh` - Checks website availability.
- `scripts/backup.sh` - Creates timestamped backups.
- `Dockerfile` - Defines the Nginx website image.
- `evidence/` - Project implementation evidence.
