

#!/bin/bash
 
# ==========================================

# SERVER SETUP SCRIPT

# ==========================================
 
set -e
 
# Configuration

USERNAME="appuser"

APP_DIR="/opt/myapp"
 
echo "=================================="

echo "       SERVER SETUP STARTED"

echo "=================================="
 
# ==========================================

# 1. CREATE LINUX USER

# ==========================================
 
echo ""

echo "Step 1: Creating Linux user..."
 
if id "$USERNAME" &>/dev/null; then

    echo "User $USERNAME already exists."

else

    useradd -m "$USERNAME"

    echo "User $USERNAME created successfully."

fi
 
# ==========================================

# 2. CREATE APPLICATION FOLDER

# ==========================================
 
echo ""

echo "Step 2: Creating application folder..."
 
mkdir -p "$APP_DIR"
 
echo "Application folder created: $APP_DIR"
 
# ==========================================

# 3. SET FOLDER OWNERSHIP

# ==========================================
 
echo ""

echo "Step 3: Setting folder ownership..."
 
chown "$USERNAME:$USERNAME" "$APP_DIR"
 
echo "Folder ownership assigned to $USERNAME."
 
# ==========================================

# 4. SET FOLDER PERMISSIONS

# ==========================================
 
echo ""

echo "Step 4: Setting folder permissions..."
 
chmod 755 "$APP_DIR"
 
echo "Folder permissions set successfully."
 
# ==========================================

# 5. SERVER HEALTH CHECK

# ==========================================
 
echo ""

echo "Step 5: Running server health checks..."
 
# Check current hostname

echo ""

echo "Server Name:"

hostname
 
# Check disk space

echo ""

echo "Disk Space:"

df -h /
 
# Check application folder

echo ""

echo "Application Folder Status:"
 
if [ -d "$APP_DIR" ]; then

    echo "Application folder exists."

else

    echo "Application folder is missing."

    exit 1

fi
 
# Check user

echo ""

echo "User Status:"
 
if id "$USERNAME" &>/dev/null; then

    echo "User $USERNAME exists."

else

    echo "User $USERNAME does not exist."

    exit 1

fi
 
# Check ownership and permissions

echo ""

echo "Folder Permissions:"

ls -ld "$APP_DIR"
 
# Verify exact permissions and ownership

OWNER=$(stat -c "%U:%G" "$APP_DIR")

PERMISSIONS=$(stat -c "%a" "$APP_DIR")
 
if [ "$OWNER" = "$USERNAME:$USERNAME" ] && [ "$PERMISSIONS" = "755" ]; then

    echo "Ownership and permissions are correct."

else

    echo "Ownership or permissions are incorrect."

    exit 1

fi
 
# ==========================================

# FINAL STATUS

# ==========================================
 
echo ""

echo "=================================="

echo "   SERVER SETUP COMPLETED"

echo "=================================="

 