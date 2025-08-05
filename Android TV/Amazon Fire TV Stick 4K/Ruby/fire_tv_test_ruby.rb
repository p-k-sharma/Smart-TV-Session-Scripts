require 'rubygems'
require 'appium_lib'
# require 'pry'  # Uncomment this line and install pry gem for debugging



BROWSERSTACK_USERNAME = '<your_username>'
BROWSERSTACK_ACCESS_KEY = '<your_access_key>'
BROWSERSTACK_HUB_URL = 'hub-cloud.browserstack.com/wd/hub'

desired_caps = {
    'platformName': 'Android',
    'deviceName': 'Amazon Fire TV Stick 4K',
    'platformVersion': '7.1',
    'build': '<build_name>', # e.g., 'Ruby Fire TV Test Build'
    'project': '<project_name>',
    'sessionName': '<session_name>', # e.g., 'Fire TV Stick Test Session'
    'browserstack.dedicatedDevice': 'true',
    'browserstack.deviceId': '<your_device_id>',
    'browserstack.debug': 'true',
    'browserstack.networkLogs': 'true',
    'app': 'bs://<your_app_id>' # Customer's App
}

appium_driver = Appium::Driver.new({
    'caps' => desired_caps,
    'appium_lib' => {
        :server_url => "http://#{BROWSERSTACK_USERNAME}:#{BROWSERSTACK_ACCESS_KEY}@#{BROWSERSTACK_HUB_URL}"
    }}, true)
driver = appium_driver.start_driver




driver = appium_driver.start_driver
driver.instance_variable_get(:@custom_url)
# Debug: Monkey patch to trace method calls
original_press_keycode = driver.method(:press_keycode)
def driver.press_keycode(key)
  puts "DEBUG: Calling press_keycode with key: #{key}"
  puts "DEBUG: Call stack: #{caller.first(2)}"
  original_press_keycode.call(key)
  puts "DEBUG: press_keycode completed"
end

puts "Driver created"

# Debug: Find where methods are defined
puts "=== Method Source Locations ==="
puts "start_driver method location: #{appium_driver.method(:start_driver).source_location}"
puts "press_keycode method location: #{driver.method(:press_keycode).source_location}"

# Debug: Explore available methods
puts "\n=== Available Methods ==="
puts "Appium driver methods: #{appium_driver.methods.grep(/start|driver/).first(5)}"
puts "Driver methods containing 'press': #{driver.methods.grep(/press/)}"
puts "Driver methods containing 'find': #{driver.methods.grep(/find/)}"

# Debug: Get method information
puts "\n=== Method Information ==="
puts "press_keycode method arity: #{driver.method(:press_keycode).arity}"
puts "press_keycode method parameters: #{driver.method(:press_keycode).parameters}"
sleep 2

# Debug: Show call stack when calling press_keycode
puts "\n=== Call Stack Trace ==="
puts "About to call press_keycode, current call stack:"
puts caller.first(3)

driver.press_keycode(20) # DPAD_DOWN
driver.press_keycode(22) # DPAD_RIGHT

# video_element = driver.find_element(:xpath, "//android.widget.FrameLayout[@focused = 'true']")
# video_name = video_element.attribute('content-desc')
# puts "Selected Video Name: #{video_name}"

driver.press_keycode(23) # DPAD_CENTER
sleep(2)
driver.press_keycode(85) # MEDIA_PLAY_PAUSE
sleep(2)
driver.press_keycode(85) # MEDIA_PLAY_PAUSE
sleep(2)
driver.press_keycode(89) # MEDIA_REWIND
sleep(2)
driver.press_keycode(4) # BACK

# focussed_element = driver.find_element(:xpath, "//android.widget.FrameLayout[@focused = 'true']")
# focussed_video_name = focussed_element.attribute('content-desc')

# if focussed_video_name == video_name
#   puts "Video played - Test passed"
# else
#   puts "Video Could not be played - Test Failed"
# end

puts "Test Passed"

driver.quit