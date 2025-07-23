#!/bin/bash

echo "🚀 Deploying Minimal Trading Platform..."

# Delete existing deployments to free up resources
echo "🗑️  Cleaning up existing deployments..."
kubectl delete deployment -n REDACTED --all --grace-period=0 --force

# Wait for cleanup
echo "⏳ Waiting for cleanup..."
sleep 30

# Deploy minimal configuration
echo "📦 Deploying minimal configuration..."
kubectl apply -f k8s/trading-platform-minimal.yaml

# Wait for deployments to be ready
echo "⏳ Waiting for deployments to be ready..."
kubectl wait --for=condition=available --timeout=300s deployment/trading-core-service -n REDACTED
kubectl wait --for=condition=available --timeout=300s deployment/ai-analysis-service -n REDACTED
kubectl wait --for=condition=available --timeout=300s deployment/central-hub-dashboard -n REDACTED
kubectl wait --for=condition=available --timeout=300s deployment/REDACTED -n REDACTED
kubectl wait --for=condition=available --timeout=300s deployment/trading-gateway -n REDACTED

# Show status
echo "📊 Current pod status:"
kubectl get pods -n REDACTED

echo "✅ Minimal deployment complete!"
echo ""
echo "🌐 Access your services:"
echo "   Central Hub: http://localhost:11080/"
echo "   AI Analysis: http://localhost:11085/"
echo "   Trading Core: http://localhost:11090/"
echo "   Gateway: http://localhost:11081/" 