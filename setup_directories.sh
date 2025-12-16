#!/bin/bash

# Setup script for Vietnamese AMR Parser
# Run this BEFORE training to create all required directories

echo "=========================================="
echo "Vietnamese AMR Parser - Setup"
echo "=========================================="
echo ""

# Get script directory
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
cd "$SCRIPT_DIR"

echo "📁 Creating required directories..."

# Create directories
mkdir -p data
mkdir -p outputs
mkdir -p logs
mkdir -p outputs/checkpoints

# Verify directories were created
if [ -d "data" ] && [ -d "outputs" ] && [ -d "logs" ] && [ -d "outputs/checkpoints" ]; then
    echo "✓ All directories created successfully"
    echo ""
    echo "Created:"
    echo "  - data/                  (place your training files here)"
    echo "  - outputs/               (trained models will be saved here)"
    echo "  - logs/                  (training logs)"
    echo "  - outputs/checkpoints/   (training checkpoints)"
else
    echo "❌ Failed to create some directories"
    echo "Please create them manually with:"
    echo "  mkdir -p data outputs logs outputs/checkpoints"
    exit 1
fi

echo ""
echo "=========================================="
echo "Directory structure:"
echo "=========================================="
ls -la

echo ""
echo "=========================================="
echo "Next steps:"
echo "=========================================="
echo "1. Copy your training data files to the data/ directory:"
echo "   cp /path/to/train_amr_1.txt data/"
echo "   cp /path/to/train_amr_2.txt data/"
echo ""
echo "2. Verify data files exist:"
echo "   ls data/"
echo ""
echo "3. Start training:"
echo "   conda activate amr-parser"
echo "   python train.py --model 7b"
echo ""
echo "✅ Setup complete!"
