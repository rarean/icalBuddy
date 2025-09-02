#!/bin/bash

# icalBuddy 1.9.0 Deployment Package Creator

VERSION="2.0.0"
PACKAGE_NAME="icalBuddy-${VERSION}"
BUILD_DIR="build"

echo "Creating icalBuddy ${VERSION} deployment package..."

# Clean and build
make clean > /dev/null 2>&1
make > /dev/null 2>&1

if [ ! -f "icalBuddy" ]; then
    echo "❌ Build failed"
    exit 1
fi

# Create package directory
rm -rf "${BUILD_DIR}"
mkdir -p "${BUILD_DIR}/${PACKAGE_NAME}"

# Copy files
cp icalBuddy "${BUILD_DIR}/${PACKAGE_NAME}/"
cp README.md "${BUILD_DIR}/${PACKAGE_NAME}/"
cp RELEASE-NOTES-2.0.0.md "${BUILD_DIR}/${PACKAGE_NAME}/"

# Create install script
cat > "${BUILD_DIR}/${PACKAGE_NAME}/install.sh" << 'EOF'
#!/bin/bash
echo "Installing icalBuddy 2.0.0..."
sudo cp icalBuddy /usr/local/bin/
sudo chmod +x /usr/local/bin/icalBuddy
echo "✅ icalBuddy installed to /usr/local/bin/"
echo "Run 'icalBuddy --help' to get started"
EOF

chmod +x "${BUILD_DIR}/${PACKAGE_NAME}/install.sh"

# Create archive
cd "${BUILD_DIR}"
tar -czf "${PACKAGE_NAME}.tar.gz" "${PACKAGE_NAME}"
cd ..

echo "✅ Package created: ${BUILD_DIR}/${PACKAGE_NAME}.tar.gz"
echo "   Size: $(ls -lh ${BUILD_DIR}/${PACKAGE_NAME}.tar.gz | awk '{print $5}')"
echo "   Contents: Binary, README, Release Notes, Install Script"
