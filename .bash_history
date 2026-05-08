#!/bin/bash
set -e
if [ $# -ne 1 ]; then   echo "Usage: $0 <app_name>";   exit 1; fi
#!/bin/bash
set -e
if [ $# -ne 1 ]; then   echo "Usage: $0 <app_name>";   exit 1; fi
#!/bin/bash
set -e
if [ $# -ne 1 ]; then   echo "Usage: $0 <app_name>";   exit 1; fi
#!/bin/bash
set -e
if [ $# -ne 1 ]; then   echo "Usage: $0 <app_name>";   exit 1; fi
#!/bin/bash
set -e
if [ $# -ne 1 ]; then   echo "Usage: $0 <app_name>";   exit 1; fi
#!/bin/bash
set -e
if [ $# -ne 1 ]; then   echo "Usage: $0 <app_name>";   exit 1; fi
cd.
#!/bin/bash
cls
clear
#!/bin/bash
set -e
if [ $# -ne 1 ]; then   echo "Usage: $0 <app_name>";   exit 1; fi
#!/bin/bash
set -e
if [ $# -ne 1 ]; then   echo "Usage: $0 <app_name>";   exit 1; fi
#!/bin/bash
set -e
if [ $# -ne 1 ]; then   echo "Usage: $0 <app_name>";   exit 1; fi
clear
#!/bin/bash
set -e
if [ $# -ne 1 ]; then   echo "Usage: $0 <app_name>";   exit 1; fi
#!/bin/bash
set -e
if [ $# -ne 1 ]; then   echo "Usage: $0 <app_name>";   exit 1; fi
#!/bin/bash
set -e
if [ $# -ne 1 ]; then   echo "Usage: $0 <app_name>";   exit 1; fi
#!/bin/bash
set -e
if [ $# -ne 1 ]; then   echo "Usage: $0 <app_name>";   exit 1; fi
#!/bin/bash
set -e
if [ $# -ne 1 ]; then   echo "Usage: $0 <app_name>";   exit 1; fi
#!/bin/bash
set -e
if [ $# -ne 1 ]; then   echo "Usage: $0 <app_name>";   exit 1; fi
exit
aws rds describe-db-instances --db-instance-identifier elospot-db --query 'DBInstances[0].Endpoint.Address' --output text
exit
# Lista as tarefas e extrai o IP público (isso pressupõe que o serviço está RUNNING)
TASK_ARN=$(aws ecs list-tasks --cluster EloSpotCluster --service-name elospot-service --query 'taskArns[0]' --output text)
ENI_ID=$(aws ecs describe-tasks --cluster EloSpotCluster --tasks $TASK_ARN --query 'tasks[0].attachments[0].details[?name==`networkInterfaceId`].value' --output text)
PUBLIC_IP=$(aws ec2 describe-network-interfaces --network-interface-ids $ENI_ID --query 'NetworkInterfaces[0].Association.PublicIp' --output text)
echo "URL do Servidor: http://$PUBLIC_IP:3000"
git remote add origin https://github.com/cluisfernando-bot/EloSpot.git
git branch -M main
git push -u origin main
echo "# EloSpot" >> README.md
git init
git add README.md
git commit -m "first commit"
git branch -M main
git remote add origin https://github.com/cluisfernando-bot/EloSpot.git
git push -u origin main
exit
