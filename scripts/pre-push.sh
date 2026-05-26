#!/bin/sh

# Pre-push hook to run flutter analyze and flutter test.
# If any command fails, the push is aborted.

echo "=========================================="
echo "🚀 Running local pre-push checks..."
echo "=========================================="

# 1. Run Flutter Analyze
echo "📝 Running static analysis (flutter analyze)..."
flutter analyze
ANALYZE_RESULT=$?

if [ $ANALYZE_RESULT -ne 0 ]; then
  echo "❌ Error: Static analysis failed. Please fix warnings/errors before pushing."
  exit 1
fi

# 2. Run Flutter Test
echo "🧪 Running unit & widget tests (flutter test)..."
flutter test
TEST_RESULT=$?

if [ $TEST_RESULT -ne 0 ]; then
  echo "❌ Error: Tests failed. Please fix failing tests before pushing."
  exit 1
fi

echo "✅ Pre-push verification successful! Proceeding to push."
exit 0
