
#!/usr/bin/env bash
set -Eeuo pipefail

fail() {
    echo "[FAIL] $*" >&2
    exit 1
}

pass() {
    echo "[PASS] $*"
}

check_command() {
    local cmd="$1"

    if command -v "$cmd" >/dev/null 2>&1; then
        pass "Command available: $cmd"
    else
        fail "Missing command: $cmd"
    fi
}

echo ""
echo "===================================="
echo " RAILWAY LINUX ENVIRONMENT TEST"
echo "===================================="
echo ""

for cmd in \
    bash curl wget git unzip zip tar \
    tmux sudo nano vim htop screen jq \
    ps ip dig nc ssh node npm python3 pip3
do
    check_command "$cmd"
done

echo ""
echo "Checking versions..."

node --version
npm --version
python3 --version
pip3 --version
git --version
tmux -V

echo ""
echo "Checking workspace..."

for dir in \
    /data \
    /data/projects \
    /data/scripts \
    /data/backups
do
    [[ -d "$dir" ]] || fail "Missing directory: $dir"
    pass "Directory exists: $dir"
done

echo ""
echo "Checking write permission..."

TEST_FILE="/data/.railway-test-$$"

echo "Railway Linux Test" > "$TEST_FILE" \
    || fail "Cannot write to /data"

grep -qx "Railway Linux Test" "$TEST_FILE" \
    || fail "Cannot read from /data"

rm -f "$TEST_FILE" \
    || fail "Cannot remove test file"

pass "Workspace read/write successful"

echo ""
echo "Checking SSH server..."

if command -v sshd >/dev/null 2>&1; then
    fail "Unexpected SSH server installed"
else
    pass "No public SSH daemon installed"
fi

echo ""
echo "===================================="
echo " ALL TESTS PASSED"
echo "===================================="
