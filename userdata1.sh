#!/bin/bash
yum update -y
yum install -y httpd

# Get the Instance ID using IMDSv2 (secure metadata fetch for Amazon Linux 2)
TOKEN=$(curl -s -X PUT "http://169.254.169.254/latest/api/token" \
  -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")
INSTANCE_ID=$(curl -s -H "X-aws-ec2-metadata-token: $TOKEN" \
  http://169.254.169.254/latest/meta-data/instance-id)

# Install the AWS CLI
yum install -y aws-cli

# Create the HTML page — shows the real AWS Instance ID
cat <<HTML > /var/www/html/index.html
<!DOCTYPE html>
<html>
<head>
  <title>This is Sanjay_portfolio</title>
  <style>
    @keyframes colorChange {
      0%   { color: red; }
      50%  { color: green; }
      100% { color: blue; }
    }
    h1 { animation: colorChange 2s infinite; }
    body { font-family: Arial, sans-serif; text-align: center; margin-top: 80px; }
  </style>
</head>
<body>
  <h1>Terraform Project Server 2</h1>
  <h2>Instance ID: <span style="color:green">${INSTANCE_ID}</span></h2>
  <p>Welcome to all my lovely students</p>
</body>
</html>
HTML

# Start Apache and enable on boot
systemctl start httpd
systemctl enable httpd

