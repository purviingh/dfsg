#!/bin/bash

# 🧪 Quick Test Script Runner
# Run this to test your Polymarket bot with a $2 trade

set -e

echo "🧪 Polymarket Bot Test Script"
echo "=============================="
echo ""

# Check if .env exists
if [ ! -f .env ]; then
    echo "❌ Error: .env file not found!"
    echo ""
    echo "Please create a .env file with:"
    echo "  PRIVATE_KEY=..."
    echo "  PROXY_WALLET=..."
    echo "  POLY_API_KEY=..."
    echo "  POLY_API_SECRET=..."
    echo "  POLY_API_PASSPHRASE=..."
    echo ""
    exit 1
fi

# Check if cargo is installed
if ! command -v cargo &> /dev/null; then
    echo "❌ Error: Rust/Cargo not installed!"
    echo ""
    echo "Install Rust from: https://rustup.rs/"
    echo ""
    exit 1
fi

echo "✅ Environment check passed"
echo ""
echo "🚀 Building and running test script..."
echo ""

# Build and run
cargo run --bin test_trade --release

echo ""
echo "✅ Test complete!"
