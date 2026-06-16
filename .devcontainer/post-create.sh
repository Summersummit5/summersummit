#!/bin/bash

# Install CF plugins
echo "Adding CF-Community plugin repository..."
cf add-plugin-repo CF-Community https://plugins.cloudfoundry.org > /dev/null 2>&1
echo "✓ Added CF-Community plugin successfully!"

echo "Installing CF plugins..."
if [ "$(uname -m)" = "aarch64" ]; then
    cf install-plugin -f https://github.com/SAP/cf-html5-apps-repo-cli-plugin/releases/latest/download/cf-html5-apps-repo-cli-plugin-linux-arm64 > /dev/null 2>&1
    cf install-plugin -f https://github.com/cloudfoundry-incubator/multiapps-cli-plugin/releases/latest/download/multiapps-plugin.linuxarm64 > /dev/null 2>&1
else
    cf install-plugin html5-plugin -f > /dev/null 2>&1
    cf install-plugin multiapps -f > /dev/null 2>&1
fi
echo "✓ CF plugins installed successfully!"

# Install required azure extensions
echo "Installing azure extensions..."
az extension add --name azure-devops
echo "✓ Azure extensions installed successfully!"

# Update global npm packages
echo "Updating global npm packages... (this can take a few minutes)"
sudo npm update -g
echo "✓ Global npm packages updated successfully!"
