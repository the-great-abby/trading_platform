#!/bin/bash

# Cleanup Deprecated Services Script
# This script removes deprecated services from the trading system

echo "🏴‍☠️ Cleaning up deprecated services, Captain Abby!"

# Check current status
echo "📋 Current REDACTED services:"
kubectl get pods -n REDACTED | grep REDACTED
echo ""

echo "📋 Current REDACTED services:"
kubectl get services -n REDACTED | grep REDACTED
echo ""

# Confirm with user
read -p "Do you want to remove the deprecated REDACTED-dev service? (y/N): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "🗑️  Removing deprecated REDACTED-dev service..."
    
    # Remove REDACTED-dev deployment
    kubectl delete deployment REDACTED-dev -n REDACTED 2>/dev/null || echo "✅ REDACTED-dev deployment not found"
    
    # Remove REDACTED-dev service
    kubectl delete service REDACTED-dev -n REDACTED 2>/dev/null || echo "✅ REDACTED-dev service not found"
    
    # Check for persistent volumes
    echo "📋 Checking for persistent volumes..."
    kubectl get pvc -n REDACTED | grep REDACTED-dev || echo "No REDACTED-dev PVCs found"
    
    echo ""
    echo "✅ Cleanup completed!"
    echo ""
    echo "📋 Remaining REDACTED services:"
    kubectl get pods -n REDACTED | grep REDACTED
    echo ""
    kubectl get services -n REDACTED | grep REDACTED
    
else
    echo "⏹️  Cleanup cancelled by user"
fi

echo ""
echo "📊 Current database architecture:"
echo "✅ TimescaleDB (Primary) - timescaledb.REDACTED.svc.cluster.local:5432"
echo "✅ Vector Storage - REDACTED-vector-storage.REDACTED.svc.cluster.local:80"
echo "✅ Redis (Cache) - redis.REDACTED.svc.cluster.local:6379"
echo ""
echo "🔗 All services use: REDACTEDql://trading_user:trading_pass@timescaledb.REDACTED.svc.cluster.local:5432/trading_bot"











