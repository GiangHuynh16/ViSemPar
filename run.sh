#!/bin/bash

# Vietnamese AMR Parser - Quick Run Script
# This script sets up the environment and runs training

set -e  # Exit on error

echo "╔══════════════════════════════════════════════════════════════╗"
echo "║                                                              ║"
echo "║         VIETNAMESE AMR PARSER - SETUP & RUN                 ║"
echo "║                                                              ║"
echo "╚══════════════════════════════════════════════════════════════╝"
echo ""

# Check Python version
echo "🐍 Checking Python version..."
python_version=$(python --version 2>&1 | awk '{print $2}')
echo "   Python version: $python_version"

# Check CUDA
echo "🎮 Checking CUDA availability..."
python -c "import torch; print('   CUDA available:', torch.cuda.is_available())"
if python -c "import torch; exit(0 if torch.cuda.is_available() else 1)"; then
    python -c "import torch; print('   GPU:', torch.cuda.get_device_name(0))"
else
    echo "   ⚠️  WARNING: CUDA not available. Training will be very slow!"
    echo "   This script requires GPU for reasonable training time."
    read -p "   Continue anyway? (y/N) " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo "   Exiting..."
        exit 1
    fi
fi

# Check if dependencies are installed
echo ""
echo "📦 Checking dependencies..."
if python -c "import torch, transformers, unsloth" 2>/dev/null; then
    echo "   ✅ Core dependencies found"
else
    echo "   ⚠️  Some dependencies missing"
    echo "   Installing requirements..."
    pip install -q -r requirements.txt
    echo "   ✅ Dependencies installed"
fi

# Check data files
echo ""
echo "📁 Checking data files..."
required_files=("train_amr_1.txt" "train_amr_2.txt")
missing=0
for file in "${required_files[@]}"; do
    if [ ! -f "data/$file" ]; then
        echo "   ❌ Missing: data/$file"
        missing=1
    else
        echo "   ✅ Found: data/$file"
    fi
done

if [ $missing -eq 1 ]; then
    echo ""
    echo "   ⚠️  ERROR: Missing required training files!"
    echo "   Please place training data in the data/ directory"
    exit 1
fi

# Optional files
optional_files=("public_test.txt" "private_test.txt")
for file in "${optional_files[@]}"; do
    if [ -f "data/$file" ]; then
        echo "   ✅ Found: data/$file"
    else
        echo "   ⚠️  Optional file not found: data/$file"
    fi
done

echo ""
echo "══════════════════════════════════════════════════════════════"
echo "🚀 STARTING TRAINING PIPELINE"
echo "══════════════════════════════════════════════════════════════"
echo ""

# Parse arguments
ARGS=""
while [[ $# -gt 0 ]]; do
    case $1 in
        --skip-training)
            ARGS="$ARGS --skip-training"
            shift
            ;;
        --skip-public-test)
            ARGS="$ARGS --skip-public-test"
            shift
            ;;
        --skip-private-test)
            ARGS="$ARGS --skip-private-test"
            shift
            ;;
        --model-path)
            ARGS="$ARGS --model-path $2"
            shift 2
            ;;
        *)
            echo "Unknown option: $1"
            echo "Usage: $0 [--skip-training] [--skip-public-test] [--skip-private-test] [--model-path PATH]"
            exit 1
            ;;
    esac
done

# Run main script
python main.py $ARGS

echo ""
echo "══════════════════════════════════════════════════════════════"
echo "✨ PIPELINE COMPLETE!"
echo "══════════════════════════════════════════════════════════════"
echo ""
echo "📊 Check your results in:"
echo "   - outputs/      (models and predictions)"
echo "   - logs/         (training logs)"
echo ""
echo "🎉 Good luck with VLSP 2025!"
