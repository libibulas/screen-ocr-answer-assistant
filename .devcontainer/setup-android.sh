#!/bin/bash
set -e

echo "🔧 Installing Android SDK (command-line only)..."

# Create SDK directory
mkdir -p ～/android-sdk

# Download command line tools
if [ ! -f /tmp/cmdline-tools.zip ]; then
  wget -O /tmp/cmdline-tools.zip https://dl.google.com/android/repository/commandlinetools-linux-11076708_latest.zip
fi

# Extract
rm -rf ～/android-sdk/cmdline-tools
mkdir -p ～/android-sdk/cmdline-tools
unzip -q /tmp/cmdline-tools.zip -d ～/android-sdk/cmdline-tools
mv ～/android-sdk/cmdline-tools/cmdline-tools ～/android-sdk/cmdline-tools/latest

# Set environment
echo 'export ANDROID_HOME=$HOME/android-sdk' >> ～/.bashrc
echo 'export PATH=$PATH:$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools' >> ～/.bashrc
export ANDROID_HOME=$HOME/android-sdk
export PATH=$PATH:$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools

# Install SDK components
echo "📦 Installing SDK components..."
yes | sdkmanager --sdk_root=$ANDROID_HOME "platforms;android-34" "build-tools;34.0.0" "platform-tools" > /dev/null

echo "✅ Android SDK installed successfully!"
echo "💡 Run 'source ～/.bashrc' in new terminals."
