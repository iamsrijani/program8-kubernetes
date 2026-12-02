#!/bin/bash

echo "Starting Program 8..."

kubectl apply -f python-pod.yaml

echo "Waiting for Python Pod to start..."
kubectl wait --for=condition=Ready pod/python-pod --timeout=180s

echo "Checking Pod status..."
kubectl get pods

echo "Displaying Python Pod logs..."
kubectl logs -f python-pod

echo "Cleaning up..."
kubectl delete pod python-pod

kubectl get pods

echo "Program 8 completed successfully!"
