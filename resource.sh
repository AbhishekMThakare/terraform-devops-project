#!/bin/bash
set -e

# Update system
sudo apt update -y

# Install Java 21
echo "Installing Java 21..."
sudo apt install openjdk-21-jdk -y
java -version

# Install Jenkins
echo "Installing Jenkins..."
sudo rm -f /etc/apt/sources.list.d/jenkins.list
sudo rm -f /usr/share/keyrings/jenkins-keyring.asc
sudo apt-key adv --keyserver keyserver.ubuntu.com --recv-keys 7198F4B714ABFC68
echo "deb https://pkg.jenkins.io/debian-stable binary/" | sudo tee /etc/apt/sources.list.d/jenkins.list > /dev/null
sudo apt update -y
sudo apt install jenkins -y

# Start Jenkins
sudo systemctl enable jenkins
sudo systemctl start jenkins

# Install Docker
echo "Installing Docker..."
sudo apt install docker.io -y
sudo usermod -aG docker jenkins
sudo usermod -aG docker ubuntu
sudo chmod 777 /var/run/docker.sock
sudo systemctl enable docker
sudo systemctl start docker

# Run SonarQube in Docker
echo "Starting SonarQube container..."
sleep 10
docker run -d --name sonar -p 9000:9000 sonarqube:lts-community || true

# Install Trivy
echo "Installing Trivy..."
sudo apt install wget apt-transport-https gnupg -y
wget -qO - https://aquasecurity.github.io/trivy-repo/deb/public.key | sudo apt-key add -
echo "deb https://aquasecurity.github.io/trivy-repo/deb generic main" | sudo tee /etc/apt/sources.list.d/trivy.list
sudo apt update -y
sudo apt install trivy -y

# Install libatomic1
sudo apt-get install -y libatomic1

echo "✅ All installations completed successfully!"