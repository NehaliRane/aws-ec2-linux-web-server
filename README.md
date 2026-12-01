# AWS EC2 Linux Web Server Deployment

## Project Overview

A hands-on cloud infrastructure and Linux system administration project involving deployment, configuration, security, and monitoring of an Ubuntu Linux web server hosted on Amazon EC2.

The project demonstrates practical experience with remote Linux administration, Nginx web hosting, AWS Security Groups, systemd service management, Bash scripting, and basic server health checks.

**Project status:** Core deployment and monitoring implemented and validated.

## Technologies Used

- Amazon Web Services (AWS)
- Amazon EC2
- Ubuntu Linux 26.04.1 LTS
- Nginx
- Bash scripting
- SSH key-based authentication
- AWS Security Groups
- HTML and CSS
- Git and GitHub

## Architecture

```text
             Internet
                 |
          +------+------+
          |             |
       HTTP :80      SSH :22
          |        Restricted IP
          |             |
          +------+------+
                 |
          AWS Security Group
                 |
           AWS EC2 Instance
                 |
           Ubuntu Linux
                 |
          +------+------+
          |             |
        Nginx       Bash Health
          |          Check Script
     Custom Website   |
                  System Metrics
```

## Implementation

### 1. EC2 Provisioning
- Launched an Ubuntu Linux EC2 instance in the AWS Mumbai region.
- Connected to the instance using an SSH key pair.

### 2. Secure Remote Administration
- Established SSH connectivity using key-based authentication.
- Restricted inbound SSH access to a specific trusted IP address.

### 3. Network Security
Configured the EC2 Security Group with:
- SSH (TCP 22): restricted source IP.
- HTTP (TCP 80): public web access.
- No unnecessary inbound HTTPS rule was retained.

### 4. Web Server Deployment
- Installed Nginx using the Ubuntu package manager.
- Started and enabled Nginx using systemd.
- Published a custom HTML landing page.

### 5. Bash Server Health Monitoring
Created an executable Bash script to report:
- Hostname
- Current date
- Server uptime
- Memory usage
- Root filesystem disk usage
- Top five memory-consuming processes
- Nginx service status

### 6. Validation and Testing
The following checks were successfully performed:
- Opened the custom website through the EC2 public IPv4 address.
- Ran `curl -I http://localhost` and received **HTTP 200 OK**.
- Ran `sudo nginx -t`; Nginx configuration syntax and test passed.
- Reviewed Nginx access logs.
- Executed the Bash health-check script and confirmed that it reported Nginx as **active**.

## Repository Structure

```text
aws-ec2-linux-web-server/
├── README.md
├── index.html
└── scripts/
    └── server-health-check.sh
```

## Useful Linux Commands Practised

| Command | Purpose |
|---|---|
| `free -h` | View memory usage |
| `df -h /` | View root filesystem usage |
| `uptime` | View uptime and load averages |
| `ps aux` | Inspect running processes |
| `systemctl` | Manage and inspect services |
| `journalctl` | Inspect system logs |
| `curl -I` | Verify HTTP response headers |
| `nginx -t` | Validate Nginx configuration |

## Security Notes

- SSH access is restricted to a trusted source IP.
- Only the required inbound HTTP port is publicly accessible.
- Private SSH keys, passwords, and AWS credentials must never be committed to this repository.

## Cost and Cleanup

The EC2 instance and associated AWS resources may incur charges while running. Stop or terminate resources when they are no longer required, and check for remaining EBS volumes, snapshots, and Elastic IP addresses.

## Learning Outcomes

Practical experience in:
- Provisioning and accessing Linux servers on AWS EC2.
- Configuring network access with Security Groups.
- Installing and managing Nginx with systemd.
- Hosting a custom web page.
- Writing and executing Bash-based health checks.
- Validating services and reviewing web server logs.

## Author

**Nehali Rane**  
GitHub: [NehaliRane](https://github.com/NehaliRane)

## Project Screenshots

### 1. Live EC2 Website
![Live EC2 Website](Screenshot%202026-12-01%20105546.png)

### 2. Nginx Service Status
![Nginx Service Running](Screenshot%202026-12-01%20105700.png)

### 3. Bash Server Health Monitoring
![Server Health Monitoring Output](Screenshot%202026-12-01%20105815.png)
