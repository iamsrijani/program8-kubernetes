
#!/bin/bash

echo "Starting Program 8..."

kubectl apply -f python-pod.yaml

echo "Checking Pod status..."
kubectl get pods

echo "Displaying Python Pod logs..."
kubectl logs -f python-pod

echo "Cleaning up..."
kubectl delete pod python-pod

kubectl get pods

echo "Program 8 completed successfully!"
