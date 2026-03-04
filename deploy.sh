set -e

NAME="kubernetes-demo-api"
USERNAME="pradnyandev"
IMAGE="$USERNAME/$NAME:latest"

echo "Building Docker image..."
docker build -t $IMAGE .

echo "Pushing imagee to docker hub..."
docker push $IMAGE

echo "Applying kubernetes manifests..."
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml

echo "Getting pods..."
kubectl get pods

echo "Getting services..."
kubectl get services

echo "Fetchimg the main services..."
kubectl get services $NAME-service

