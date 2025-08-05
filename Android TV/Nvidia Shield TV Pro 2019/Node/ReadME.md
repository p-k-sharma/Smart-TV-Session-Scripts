# Nvidia Shield TV Pro 2019 - Node.js Test Automation

This project contains automated test scripts for Nvidia Shield TV Pro 2019 using WebDriverIO and BrowserStack.

## Prerequisites

- Node.js (version 14 or higher)
- npm (Node Package Manager)
- BrowserStack account with access to Smart TV devices
- Valid BrowserStack username and access key

## Project Setup

### 1. Initialize the Project

If this is a new project, initialize npm:

```bash
npm init -y
```

### 2. Install Dependencies

Install the required dependencies for the project:

```bash
npm install webdriverio
```

### Optional Development Dependencies

For better development experience, you can also install:

```bash
npm install --save-dev @wdio/cli @wdio/local-runner @wdio/mocha-framework
```

## Dependencies

The project uses the following main dependency:

- **webdriverio**: WebDriver protocol implementation for Node.js
  - Used for automating interactions with the Nvidia Shield TV device
  - Provides methods for key presses, element selection, and session management

## Configuration

### 1. BrowserStack Credentials

Before running the tests, update the following placeholders in `nvidia_test_node.js`:

- `<your_username>`: Replace with your BrowserStack username
- `<your_access_key>`: Replace with your BrowserStack access key
- `<app_id>`: Replace with your app's BrowserStack app ID (format: `bs://123abc456def7890ghijklmnopqrs`)

### 2. Device Configuration

The current configuration targets:
- **Platform**: Android 11.0
- **Device**: Nvidia Shield TV Pro 2019
- **Debug Mode**: Enabled for detailed logging

## Running the Test

Execute the test script using Node.js:

```bash
node nvidia_test_node.js
```

## Test Features

The automation script performs the following actions:

1. **Device Connection**: Establishes connection to Nvidia Shield TV Pro 2019 on BrowserStack
2. **Navigation**: Uses D-pad controls (DOWN, RIGHT) to navigate the interface
3. **Video Selection**: Identifies and selects a focused video element
4. **Video Playback**: 
   - Starts video playback (DPAD_CENTER)
   - Toggles play/pause (MEDIA_PLAY_PAUSE)
   - Tests rewind functionality (MEDIA_REWIND)
   - Returns to previous screen (BACK)
5. **Validation**: Verifies that the correct video was played and returns to the expected state

## Key Codes Used

- `20`: DPAD_DOWN - Navigate down
- `22`: DPAD_RIGHT - Navigate right  
- `23`: DPAD_CENTER - Select/Enter
- `85`: MEDIA_PLAY_PAUSE - Play/Pause toggle
- `89`: MEDIA_REWIND - Rewind media
- `4`: BACK - Go back

## Device-Specific Features

### Nvidia Shield TV Pro 2019 Specifications

- **Android Version**: 11.0
- **Processor**: NVIDIA Tegra X1+ with 256-core NVIDIA GPU
- **RAM**: 3GB
- **Storage**: 16GB
- **Streaming**: 4K HDR, Dolby Vision, Dolby Atmos
- **Gaming**: GeForce NOW, Google Play Games


## Troubleshooting

### Common Issues

1. **Authentication Errors**: Verify your BrowserStack credentials are correct
2. **App Not Found**: Ensure your app ID is valid and the app is uploaded to BrowserStack
3. **Element Not Found**: The app structure might have changed; verify the XPath selectors
4. **Timeout Issues**: Increase pause durations if the device is responding slowly
5. **High Resolution Content**: Some apps may take longer to load due to 4K content

### Debug Mode

The script has `browserstack.debug: true` enabled, which provides:
- Detailed logs in BrowserStack dashboard
- Screenshots of test execution
- Network logs and device interactions

## Package.json Example

Here's a sample `package.json` for this project:

```json
{
  "name": "nvidia-shield-automation",
  "version": "1.0.0",
  "description": "Automated testing for Nvidia Shield TV Pro 2019",
  "main": "nvidia_test_node.js",
  "scripts": {
    "test": "node nvidia_test_node.js"
  },
  "dependencies": {
    "webdriverio": "^8.0.0"
  },

  "author": "Your Name",
  "license": "ISC"
}
```

## Monitoring Test Runs

### BrowserStack Dashboard

After running your tests, you can monitor and review your test executions in the BrowserStack dashboard:

**[View Your Builds and Test Sessions](https://app-automate.browserstack.com/overview?tab=myBuilds)**


## Support

For issues related to:
- **BrowserStack**: Check [BrowserStack Documentation](https://www.browserstack.com/docs/app-automate)
- **WebDriverIO**: Visit [WebDriverIO Documentation](https://webdriver.io/docs/gettingstarted)
- **Nvidia Shield TV**: Refer to [Nvidia Shield TV Developer Documentation](https://developer.nvidia.com/shield)
- **Android TV Development**: Check [Android TV Developer Guide](https://developer.android.com/tv)

## Best Practices

1. **Performance Optimization**: Account for the high-performance nature of the device
2. **Resolution Testing**: Test across different resolution settings (1080p, 4K)
3. **Network Testing**: Verify streaming performance across different network conditions

