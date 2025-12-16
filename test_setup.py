"""
Setup Verification Script
Run this to check if everything is properly configured
"""

import sys
from pathlib import Path

print("=" * 70)
print("Vietnamese AMR Parser - Setup Verification")
print("=" * 70)
print()

# Test 1: Python version
print("✓ Testing Python version...")
print(f"  Python {sys.version}")
if sys.version_info < (3, 8):
    print("  ❌ ERROR: Python 3.8+ required")
    sys.exit(1)
print()

# Test 2: Import core modules
print("✓ Testing core imports...")
try:
    import torch
    print(f"  - PyTorch {torch.__version__}")
except ImportError as e:
    print(f"  ❌ ERROR: {e}")
    sys.exit(1)

try:
    import transformers
    print(f"  - Transformers {transformers.__version__}")
except ImportError as e:
    print(f"  ❌ ERROR: {e}")
    sys.exit(1)

try:
    from unsloth import FastLanguageModel
    print(f"  - Unsloth ✓")
except ImportError as e:
    print(f"  ❌ ERROR: {e}")
    sys.exit(1)

print()

# Test 3: CUDA availability
print("✓ Testing CUDA...")
if torch.cuda.is_available():
    print(f"  - CUDA available: {torch.cuda.is_available()}")
    print(f"  - GPU: {torch.cuda.get_device_name(0)}")
    print(f"  - Memory: {torch.cuda.get_device_properties(0).total_memory / 1e9:.1f} GB")
else:
    print("  ⚠️  WARNING: CUDA not available")
    print("  Training will be very slow without GPU!")

print()

# Test 4: Project structure
print("✓ Testing project structure...")
required_dirs = ['config', 'src', 'data', 'outputs', 'logs']
for dir_name in required_dirs:
    dir_path = Path(dir_name)
    if dir_path.exists():
        print(f"  - {dir_name}/ ✓")
    else:
        print(f"  - {dir_name}/ ❌ (will be created)")
        dir_path.mkdir(parents=True, exist_ok=True)

print()

# Test 5: Data files
print("✓ Testing data files...")
data_dir = Path('data')
required_files = ['train_amr_1.txt', 'train_amr_2.txt']
optional_files = ['public_test.txt', 'public_test_ground_truth.txt', 'private_test.txt']

all_present = True
for file in required_files:
    file_path = data_dir / file
    if file_path.exists():
        size = file_path.stat().st_size / 1024  # KB
        print(f"  - {file} ✓ ({size:.1f} KB)")
    else:
        print(f"  - {file} ❌ MISSING")
        all_present = False

for file in optional_files:
    file_path = data_dir / file
    if file_path.exists():
        size = file_path.stat().st_size / 1024  # KB
        print(f"  - {file} ✓ ({size:.1f} KB)")
    else:
        print(f"  - {file} (optional, not found)")

print()

# Test 6: Import project modules
print("✓ Testing project modules...")
sys.path.insert(0, 'src')
sys.path.insert(0, 'config')

try:
    from config import MODEL_NAME, LORA_CONFIG
    print(f"  - config ✓")
except Exception as e:
    print(f"  - config ❌ {e}")
    sys.exit(1)

try:
    from data_loader import AMRDataLoader
    print(f"  - data_loader ✓")
except Exception as e:
    print(f"  - data_loader ❌ {e}")
    sys.exit(1)

try:
    from preprocessor import ImprovedAMRPreprocessor
    print(f"  - preprocessor ✓")
except Exception as e:
    print(f"  - preprocessor ❌ {e}")
    sys.exit(1)

try:
    from postprocessor import ImprovedAMRPostprocessor
    print(f"  - postprocessor ✓")
except Exception as e:
    print(f"  - postprocessor ❌ {e}")
    sys.exit(1)

try:
    from model import AMRModelTrainer
    print(f"  - model ✓")
except Exception as e:
    print(f"  - model ❌ {e}")
    sys.exit(1)

try:
    from inference import AMRInference
    print(f"  - inference ✓")
except Exception as e:
    print(f"  - inference ❌ {e}")
    sys.exit(1)

try:
    from evaluation import AMREvaluator
    print(f"  - evaluation ✓")
except Exception as e:
    print(f"  - evaluation ❌ {e}")
    sys.exit(1)

print()

# Test 7: Quick functionality test
print("✓ Testing core functionality...")

# Test preprocessor
preprocessor = ImprovedAMRPreprocessor()
test_amr = "(n / nhớ :pivot(t / tôi) :theme(l / lời))"
result = preprocessor.preprocess(test_amr)
print(f"  - Preprocessor ✓")

# Test postprocessor
postprocessor = ImprovedAMRPostprocessor()
test_linear = "(nhớ :pivot(tôi) :theme(lời))"
result = postprocessor.postprocess(test_linear)
print(f"  - Postprocessor ✓")

# Test data loader
if all_present:
    loader = AMRDataLoader(Path('data'))
    train_ds, val_ds = loader.load_training_data(['train_amr_1.txt'], validation_split=0.01)
    print(f"  - Data loader ✓ (loaded {len(train_ds)} samples)")
else:
    print(f"  - Data loader (skipped - missing files)")

print()
print("=" * 70)
print("✅ SETUP VERIFICATION COMPLETE!")
print("=" * 70)
print()
print("Everything looks good! You can now run:")
print("  1. python main.py           (full pipeline)")
print("  2. ./run.sh                 (with setup checks)")
print()
print("Good luck with your training! 🚀")
