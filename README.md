# chandu-tic-tac-toe

A responsive two-player Tic-Tac-Toe game built with plain HTML, CSS, and JavaScript.

## Features

- Two-player gameplay (X and O) on the same device
- Winner and draw detection
- Winning combination highlighted
- Score tracking for X, O, and draws
- **New Round** clears the board (starting player alternates each round)
- **Reset Scores** zeroes all scores and starts a fresh round with X
- Responsive layout for mobile and desktop

## Project structure

```
chandu-tic-tac-toe/
├── index.html   # Markup
├── style.css    # Styles
├── script.js    # Game logic
├── README.md
├── Dockerfile   # nginx:alpine image
└── deploy/
    └── userdata.sh  # EC2 user-data deploy script
```

## Run locally

From the project directory, start a local HTTP server on port 8080:

```bash
python3 -m http.server 8080
```

Then open http://localhost:8080 in your browser.

## Run with Docker

The `Dockerfile` serves the app with `nginx:alpine` as the non-root `nginx` user on container port 8080.

```bash
docker build -t chandu-tic-tac-toe .
docker run -d --name chandu-ttt -p 8081:8080 chandu-tic-tac-toe
```

Then open http://localhost:8081. Scan the image with Trivy:

```bash
trivy image chandu-tic-tac-toe
```

## Deploy to AWS EC2

`deploy/userdata.sh` installs the app on an Ubuntu EC2 instance: it clones this repo
into `/opt/chandu-tic-tac-toe` and runs it as a systemd service on port 8080.

```bash
export AWS_DEFAULT_REGION=us-east-1
AMI=$(aws ssm get-parameters \
  --names /aws/service/canonical/ubuntu/server/24.04/stable/current/amd64/hvm/ebs-gp3/ami-id \
  --query 'Parameters[0].Value' --output text)

aws ec2 create-key-pair --key-name chandu-ttt-key \
  --query KeyMaterial --output text > chandu-ttt-key.pem && chmod 400 chandu-ttt-key.pem

SG=$(aws ec2 create-security-group --group-name chandu-ttt-sg \
  --description "chandu-tic-tac-toe SSH and app" --query GroupId --output text)
aws ec2 authorize-security-group-ingress --group-id $SG --protocol tcp --port 22 --cidr 0.0.0.0/0
aws ec2 authorize-security-group-ingress --group-id $SG --protocol tcp --port 8080 --cidr 0.0.0.0/0

aws ec2 run-instances --image-id $AMI --instance-type t3.micro \
  --key-name chandu-ttt-key --security-group-ids $SG \
  --user-data file://deploy/userdata.sh \
  --tag-specifications 'ResourceType=instance,Tags=[{Key=Name,Value=chandu-tic-tac-toe}]'
```

Once the instance is running, open `http://<public-ip>:8080`, or SSH in with
`ssh -i chandu-ttt-key.pem ubuntu@<public-ip>`.
