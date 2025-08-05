# Amazon Fire TV Stick 4K - Ruby Test Automation

This project contains automated test scripts for Amazon Fire TV Stick 4K using Appium and BrowserStack.

## Prerequisites

- Ruby (version 2.7.2 recommended)
- Bundler gem
- BrowserStack account with access to Smart TV devices
- Valid BrowserStack username and access key

## Project Setup

### 1. Install Ruby Version

Ensure you have Ruby 2.7.2 installed. You can use a version manager like rbenv or rvm:

```bash
# Using rbenv
rbenv install 2.7.2
rbenv local 2.7.2

# Using rvm
rvm install 2.7.2
rvm use 2.7.2
```

### 2. Install Bundler

If you don't have Bundler installed:

```bash
gem install bundler
```

### 3. Create Gemfile

Create a `Gemfile` in your project directory with the following content:

or 

`bundle init ` for initilising the ruby project
```ruby
# frozen_string_literal: true

source "https://rubygems.org"

gem "appium_lib", "~> 9.8.4"
```

### 4. Install Dependencies

Install the required gems using Bundler:

```bash
bundle install
```

## Dependencies

The project uses the following main dependency:

- **appium_lib**: Ruby bindings for Appium WebDriver
  - Version: ~> 9.8.4
  - Used for automating interactions with the Fire TV device
  - Provides methods for key presses, element selection, and session management

### Optional Development Dependencies

For better development experience, you can add to your Gemfile:

```ruby
group :development, :test do
  gem "pry", "~> 0.14.0"  # For debugging
  gem "rspec", "~> 3.10"  # For testing framework
end
```

## Configuration

### 1. BrowserStack Credentials

Before running the tests, update the following placeholders in `fire_tv_test_ruby.rb`:

- `<your_username>`: Replace with your BrowserStack username
- `<your_access_key>`: Replace with your BrowserStack access key
- `<your_app_id>`: Replace with your app's BrowserStack app ID (format: `123abc456def7890ghijklmnopqrs`)
- `<build_name>`: Replace with your build name (e.g., 'Ruby Fire TV Test Build')
- `<project_name>`: Replace with your project name
- `<session_name>`: Replace with your session name (e.g., 'Fire TV Stick Test Session')
- `<your_device_id>`: Replace with your dedicated device ID

### 2. Device Configuration

The current configuration targets:
- **Platform**: Android 7.1
- **Device**: Amazon Fire TV Stick 4K
- **Dedicated Device**: Enabled for consistent testing
- **Debug Mode**: Enabled for detailed logging
- **Network Logs**: Enabled for debugging

## Running the Test

Execute the test script using Ruby:

```bash
ruby fire_tv_test_ruby.rb
```

Or if using Bundler:

```bash
bundle exec ruby fire_tv_test_ruby.rb
```

## Test Features

The automation script performs the following actions:

1. **Device Connection**: Establishes connection to Fire TV Stick 4K on BrowserStack
2. **Navigation**: Uses D-pad controls (DOWN, RIGHT) to navigate the interface
3. **Video Selection**: Identifies and selects a focused video element (currently commented for debugging)
4. **Video Playback**: 
   - Starts video playback (DPAD_CENTER)
   - Toggles play/pause (MEDIA_PLAY_PAUSE)
   - Tests rewind functionality (MEDIA_REWIND)
   - Returns to previous screen (BACK)
5. **Validation**: Verifies that the correct video was played (currently commented for debugging)

## Key Codes Used

- `20`: DPAD_DOWN - Navigate down
- `22`: DPAD_RIGHT - Navigate right  
- `23`: DPAD_CENTER - Select/Enter
- `85`: MEDIA_PLAY_PAUSE - Play/Pause toggle
- `89`: MEDIA_REWIND - Rewind media
- `4`: BACK - Go back

## Debugging Features

The script includes extensive debugging capabilities:

- **Method Tracing**: Monkey-patched `press_keycode` method with debug output
- **Call Stack Inspection**: Shows method call origins
- **Method Exploration**: Lists available methods and their information
- **Source Location Tracking**: Shows where methods are defined

### Enabling Pry Debugging

To enable interactive debugging, uncomment the pry requirement and add breakpoints:

```ruby
require 'pry'

# Add binding.pry where you want to pause execution
binding.pry
```

## Troubleshooting

### Common Issues

1. **Authentication Errors**: Verify your BrowserStack credentials are correct
2. **App Not Found**: Ensure your app ID is valid and the app is uploaded to BrowserStack
3. **Element Not Found**: The app structure might have changed; verify the XPath selectors
4. **Ruby Version Issues**: Ensure you're using Ruby 2.7.2 for compatibility
5. **Gem Installation Issues**: Run `bundle install` to ensure all dependencies are installed

### Debug Mode

The script has comprehensive debugging enabled:
- BrowserStack debug mode for detailed logs
- Network logs for connection analysis
- Method tracing for Ruby-level debugging
- Call stack inspection for troubleshooting

## Gemfile Example

Complete `Gemfile` for this project:

```ruby
# frozen_string_literal: true

source "https://rubygems.org"

git_source(:github) {|repo_name| "https://github.com/#{repo_name}" }

gem "appium_lib", "~> 9.8.4"

group :development, :test do
  gem "pry", "~> 0.14.0"
  gem "rspec", "~> 3.10"
end
```

## Version Requirements

- **Ruby**: 2.7.2 (recommended)
- **appium_lib**: ~> 9.8.4
- **Bundler**: Latest stable version

## Monitoring Test Runs

### BrowserStack Dashboard

After running your tests, you can monitor and review your test executions in the BrowserStack dashboard:

**[View Your Builds and Test Sessions](https://app-automate.browserstack.com/overview?tab=myBuilds)**

## Support

For issues related to:
- **BrowserStack**: Check [BrowserStack Documentation](https://www.browserstack.com/docs/app-automate)
- **Appium Ruby**: Visit [Appium Ruby Documentation](https://github.com/appium/ruby_lib)
- **Ruby Language**: Refer to [Ruby Documentation](https://ruby-doc.org/)
- **Fire TV Development**: Refer to [Amazon Fire TV Documentation](https://developer.amazon.com/docs/fire-tv/getting-started-developing-apps-and-games.html)

## Best Practices

1. **Use Bundler**: Always use `bundle exec` to ensure consistent gem versions
2. **Version Control**: Include `Gemfile.lock` in your repository for reproducible builds
3. **Environment Variables**: Consider using environment variables for sensitive credentials
4. **Error Handling**: Add proper error handling for production use
5. **Logging**: Implement structured logging for better debugging
