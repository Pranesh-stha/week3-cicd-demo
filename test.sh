#!/usr/bin/env bash
echo "FAIL: deliberate failure for the assignment"; exit 1
# test.sh - runs app.sh and checks its exit code and output
echo "===== Running tests ====="
FAILED=0

pass() { echo "PASS: $1"; }
fail() { echo "FAIL: $1"; FAILED=1; }

chmod +x app.sh
OUTPUT=$(./app.sh)
STATUS=$?

# Test 1: app.sh must exit with code 0
if [ "$STATUS" -eq 0 ]; then pass "app.sh exited with code 0"; else fail "app.sh exited with code $STATUS"; fi

# Test 2: output must contain the version line
if echo "$OUTPUT" | grep -q "^Version"; then pass "version is printed"; else fail "version line missing"; fi

# Test 3: output must contain the hostname line
if echo "$OUTPUT" | grep -q "^Hostname"; then pass "hostname is printed"; else fail "hostname line missing"; fi

# Test 4: output must contain all 3 system info items
for item in Kernel "CPU cores" Memory; do
  if echo "$OUTPUT" | grep -q "^$item"; then pass "$item is printed"; else fail "$item missing"; fi
done

echo "========================="
if [ "$FAILED" -eq 0 ]; then echo "RESULT: ALL TESTS PASSED"; else echo "RESULT: TESTS FAILED"; fi
exit $FAILED
