# Portfolio Website — AWS CI/CD Lab 13

A responsive static portfolio website, ready to upload to GitHub and deploy to an Amazon Linux EC2 instance using AWS CodePipeline, CodeBuild and CodeDeploy.

## Files
- `index.html` — portfolio content
- `style.css` — responsive styling
- `script.js` — mobile navigation and current year
- `buildspec.yml` — AWS CodeBuild instructions
- `appspec.yml` — AWS CodeDeploy instructions
- `scripts/restart_nginx.sh` — sets permissions and restarts NGINX

## Before uploading to GitHub
Edit `index.html` and replace:
- Alex Morgan / AM with your name and initials
- Your City with your location
- hello@example.com with your email
- LinkedIn and GitHub links with your profiles
- Sample project descriptions with your real projects

## GitHub
Create a repository, upload the CONTENTS of this folder to the repository root, and use the `main` branch.

## AWS deployment assumptions
- EC2 runs Amazon Linux 2023.
- NGINX is installed and the CodeDeploy agent is running.
- EC2 instance has an IAM instance profile with CodeDeploy permissions.
- CodeDeploy deployment group targets the EC2 instance by its tag.
- The instance security group allows HTTP (TCP 80).
- NGINX serves `/var/www/html`.

## Build and deploy
Use `buildspec.yml` as the CodeBuild build specification and `appspec.yml` as the CodeDeploy AppSpec file. Configure CodePipeline stages:
1. Source: GitHub
2. Build: AWS CodeBuild
3. Deploy: AWS CodeDeploy

After successful deployment, visit `http://EC2-PUBLIC-IP`.

## Note
This is a static portfolio template. The contact email link opens the visitor's email application; it does not submit a server-side contact form.
