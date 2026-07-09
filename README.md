# AWS DevOps Intern Assignment (1 Day)

Deploy a simple website on an AWS EC2 instance and document the process.

**Live site:** http://52.66.101.10

## Author

- Name: Akash
- College: Chaitanya Bharathi Institute of Technology, Hyderabad
- Branch: Information Technology
- Email: akashportblair2@gmail.com

## Task 1: EC2 Instance Setup

1. Launched an **Ubuntu** EC2 instance from the AWS Console (EC2 → Launch Instance).
2. Created a **Security Group** with inbound rules:
   - Port `22` (SSH) — for remote administration
   - Port `80` (HTTP) — for web traffic
3. Downloaded the `.pem` key pair and connected via SSH:

   ```bash
   ssh -i "DevOps_Assignment.pem" ubuntu@<EC2_PUBLIC_IP>
   ```

   On Windows, the key file permissions were restricted first so OpenSSH accepts it:

   ```powershell
   icacls "DevOps_Assignment.pem" /inheritance:r
   icacls "DevOps_Assignment.pem" /grant:r "$($env:USERNAME):(R)"
   ```

## Task 2: Linux Basics

Commands run on the instance:

```bash
# Update package lists and install Nginx
sudo apt update -y
sudo apt install -y nginx

# Check Nginx status
sudo systemctl status nginx

# Restart Nginx
sudo systemctl restart nginx

# Check disk usage
df -h

# Check memory usage
free -h

# Check running processes
ps aux --sort=-%mem | head -15
```

## Task 3: Host a Simple Website

1. Created `index.html` containing Name, College, Branch, Email, and Date.
2. Copied it to the server and replaced the default Nginx page:

   ```bash
   scp -i "DevOps_Assignment.pem" index.html ubuntu@<EC2_PUBLIC_IP>:/tmp/index.html
   ssh -i "DevOps_Assignment.pem" ubuntu@<EC2_PUBLIC_IP> \
     "sudo mv /tmp/index.html /var/www/html/index.html && sudo systemctl reload nginx"
   ```
3. Verified it's live by visiting `http://<EC2_PUBLIC_IP>` in a browser.

## Task 4: Git & GitHub

Repository contains:
- `index.html` — the deployed website
- `README.md` — this file
- `restart_nginx.sh` — bonus shell script to restart Nginx
- `AWS_DevOps_Intern_Assignment_1_Day.pdf` — original assignment brief

## Bonus

Added `restart_nginx.sh`, a shell script that restarts Nginx and confirms it's active:

```bash
#!/bin/bash
sudo systemctl restart nginx
sudo systemctl is-active nginx
```

## Problems Faced & Learnings

- Windows OpenSSH rejects `.pem` keys with open permissions; fixed using `icacls` to restrict access to the current user only.
- `apt`/`dpkg` prompts (`debconf`) fall back to non-interactive mode over SSH, which is expected and doesn't block installation.
- Learned the full flow of provisioning a cloud VM, securing it with a security group, configuring a web server, and deploying static content via SSH/SCP.
