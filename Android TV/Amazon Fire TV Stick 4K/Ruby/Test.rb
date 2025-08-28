require 'rubygems'
require 'appium_lib'

# BROWSERSTACK_USERNAME = '' # Your BrowserStack username
# BROWSERSTACK_ACCESS_KEY = '' # Your BrowserStack access key
BROWSERSTACK_HUB_URL = 'hub-cloud.browserstack.com/wd/hub'

desired_caps = {
    'platformName': 'Android',
    'deviceName': 'Amazon Fire TV Stick 4K',
    'platformVersion': '7.1',
    'build': 'Test Build',
    'project': 'Test Project',
    'browserstack.debug': 'true',
    'browserstack.networkLogs': 'true',
    'sessionName': 'Test Session',
    'browserstack.deviceId': '', # Your BrowserStack device ID
    'app': '' # Your BrowserStack app URL (e.g. bs://<app-id>)
}

appium_driver = Appium::Driver.new({
    caps: desired_caps,
    appium_lib: {
        server_url: "https://#{BROWSERSTACK_USERNAME}:#{BROWSERSTACK_ACCESS_KEY}@#{BROWSERSTACK_HUB_URL}"
    }
}, true)

driver = appium_driver.start_driver

def wait_for_element(driver, class_name, match_text, max_wait=20)
  waited = 0
  while waited < max_wait
    elements = driver.find_elements(:class_name, class_name)
    elements.each do |el|
      desc = el.attribute("contentDescription")
      text = el.attribute("text")
      clickable = el.attribute("clickable")
      focusable = el.attribute("focusable")
      if ((desc == match_text) || (text == match_text)) && clickable == "true" && focusable == "true"
        return el
      end
    end
    # Random swipe left every 3 seconds to help slides progress
    if waited % 3 == 0
      puts "Trying swipe left as random action..."
      driver.execute_script('mobile: swipeGesture', {
        left: 1000, top: 540, width: 400, height: 400, direction: 'left', percent: 0.8
      }) rescue nil
    end
    sleep 1
    waited += 1
  end
  nil
end

begin
  max_next = 3
  next_clicks = 0
  while next_clicks < max_next
    puts "Waiting for Next button (slide #{next_clicks + 1})..."
    btn = wait_for_element(driver, "android.view.View", "Next", 20)
    if btn
      btn.click
      puts "Clicked Next button on slide #{next_clicks + 1}!"
      sleep 2
      next_clicks += 1
    else
      puts "Next button not found after waiting. Stopping slide navigation."
      break
    end
  end

  puts "Waiting for GET STARTED button on main screen..."
  get_started = wait_for_element(driver, "android.widget.Button", "GET STARTED", 20)
  if get_started
    get_started.click
    puts "Clicked GET STARTED button!"
    sleep 2
  else
    puts "GET STARTED button not found after waiting."
  end

  # --- New Section: Random Element and Gesture Navigation ---
  puts "Randomly interacting with clickable/focusable elements and performing gestures..."

  5.times do |i|
    # Find all clickable/focusable elements (excluding navigation/orb buttons)
    clickables = driver.find_elements(:xpath, "//*[@clickable='true' and @focusable='true']")
    if clickables.any?
      # Pick a random clickable element and click it
      el = clickables.sample
      begin
        desc = el.attribute('contentDescription')
        txt  = el.attribute('text')
        puts "Step #{i+1}: Clicking element with desc='#{desc}' text='#{txt}'"
        el.click
      rescue => e
        puts "Failed to click element: #{e}"
      end
    else
      puts "No clickable/focusable elements found on step #{i+1}."
    end

    # Perform a random swipe gesture (direction alternates)
    direction = (i % 2 == 0) ? 'down' : 'right'
    puts "Step #{i+1}: Performing swipe #{direction}"
    driver.execute_script('mobile: swipeGesture', {
      left: 900, top: 540, width: 400, height: 400, direction: direction, percent: 0.7
    }) rescue nil

    sleep 2
  end

  puts "Final page source after random navigation:"
  puts driver.page_source

rescue => e
  puts "Error during slide/main navigation: #{e}"
ensure
  sleep 5
  puts "Quitting driver..."
  driver.quit
  puts "Session Ended"
end
