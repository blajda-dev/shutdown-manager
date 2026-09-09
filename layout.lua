local CurrentPage = PageNames[props["page_index"].Value]

local instructionsText = "Instructions:\r\rThe active LEDs are intended to show pages on the user interface.\r\rProvide the stop countdown button, or wire other buttons on the UCI so that end users can stop countdowns as necessary from the system off page.\r\rThe vacancy countdown & auto off both trigger the main countdown cycle, allowing the end user to cancel the shutdown if needed."

local colors = {
  LightRed = {255, 128, 128},  -- Light red
  MediumRed = {229, 57,  53 },  -- Mid red
  DarkRed = {127, 0,   0  },  -- Dark red
  LightGreen = {128, 224, 128},  -- Light green
  MediumGreen = {46,  125, 50 },  -- Mid green
  DarkGreen = {10,  61,  10 },  -- Dark green
  LightBlue = {128, 179, 255},  -- Light blue
  MediumBlue = {21,  101, 192},  -- Mid blue
  DarkBlue = {10,  31,  92 },  -- Dark blue
}

local currentVerticalPosition = 5
local controlMargin = 5

local labelHeight = 25
local labelWidth = 160

local ledHeight = 25
local ledWidth = 25

local meterHeight = 25
local meterWidth = 100

local buttonWidth = 150
local buttonHeight = 50

local countdownTimeIndicatorWidth = 105
local countdownTimeIndicatorHeight = 105

local function getVerticalStartPosition(margin, start, height)
  currentVerticalPosition = margin + start + height
  return currentVerticalPosition
end

local function getHorizontalStartPosition(margin, start, width)
  return margin + start + width
end

if CurrentPage == "Main" then
  --header label row
  table.insert(graphics, {Type="Label", Text="Sensors & Outputs", Position = {5, currentVerticalPosition}, Size = {labelWidth, labelHeight}, FontSize = 18, HTextAlign="Left"})
  
  --occ sensor row / shutdown pulse row
  currentVerticalPosition = getVerticalStartPosition(controlMargin, currentVerticalPosition, ledHeight)
  table.insert(graphics, {Type="Label", Text="Occupancy Detected", Position = {5, currentVerticalPosition}, Size = {labelWidth, labelHeight}, FontSize = 12, HTextAlign="Left"})
  
  local currentHorizontalPosition = getHorizontalStartPosition(controlMargin, 5, labelWidth + (meterWidth / 2) - (ledWidth / 2))
  layout["occupancy"]                   = { PrettyName = "Occupancy Sensor~Occupancy", Style = "Led", Position = {currentHorizontalPosition, currentVerticalPosition}, Size = {ledWidth, ledHeight}, Color = colors.LightRed }
  
  currentHorizontalPosition = getHorizontalStartPosition(controlMargin, currentHorizontalPosition, (meterWidth / 2) + (ledWidth / 2))
  table.insert(graphics, {Type="Label", Text="Shutdown Pulse", Position = {currentHorizontalPosition, currentVerticalPosition}, Size = {labelWidth, labelHeight}, FontSize = 12, HTextAlign="Left"})
  
  currentHorizontalPosition = getHorizontalStartPosition(controlMargin, currentHorizontalPosition, labelWidth)
  layout["shutdown"]                    = { PrettyName = "Outputs~Shutdown", Style = "Led", Position = {currentHorizontalPosition, currentVerticalPosition}, Size = {ledWidth, ledHeight}, Color = colors.DarkGreen }
  
  ---vacancy countdown row
  currentVerticalPosition = getVerticalStartPosition(controlMargin, currentVerticalPosition, labelHeight)
  table.insert(graphics, {Type="Label", Text="Vacancy Time Remaining", Position = {5, currentVerticalPosition}, Size = {labelWidth, labelHeight}, FontSize = 12, HTextAlign="Left"})
  
  currentHorizontalPosition = getHorizontalStartPosition(controlMargin, 5, labelWidth)
  layout["vacancy_time_remaining"]      = { PrettyName = "Outputs~Vacancy Time Remaining", Style = "Meter", Position = {currentHorizontalPosition, currentVerticalPosition}, Size = {meterWidth, meterHeight}, Color = colors.MediumRed }
  
  currentHorizontalPosition = getHorizontalStartPosition(controlMargin, currentHorizontalPosition, meterWidth)
  table.insert(graphics, {Type="Label", Text="Vacancy Countdown Active", Position = {currentHorizontalPosition, currentVerticalPosition}, Size = {labelWidth, labelHeight}, FontSize = 12, HTextAlign="Left"})
  
  currentHorizontalPosition = getHorizontalStartPosition(controlMargin, currentHorizontalPosition, labelWidth)
  layout["occupancy_countdown_active"]            = { PrettyName = "Outputs~Vacancy Countdown Active", Style = "Led", Position = {currentHorizontalPosition, currentVerticalPosition}, Size = {ledWidth, ledHeight}, Color = colors.MediumRed }

  ----countdown row
  currentVerticalPosition = getVerticalStartPosition(controlMargin, currentVerticalPosition, labelHeight)
  table.insert(graphics, {Type="Label", Text="Countdown Time Remaining", Position = {5, currentVerticalPosition}, Size = {labelWidth, labelHeight}, FontSize = 12, HTextAlign="Left"})
  
  currentHorizontalPosition = getHorizontalStartPosition(controlMargin, 5, labelWidth)
  layout["countdown_time_remaining"]    = { PrettyName = "Outputs~Time Remaining", Style = "Meter", Position = {currentHorizontalPosition, currentVerticalPosition}, Size = {meterWidth, meterHeight}, Color = colors.MediumBlue }
  
  currentHorizontalPosition = getHorizontalStartPosition(controlMargin, currentHorizontalPosition, meterWidth)
  table.insert(graphics, {Type="Label", Text="Countdown Active", Position = {currentHorizontalPosition, currentVerticalPosition}, Size = {labelWidth, labelHeight}, FontSize = 12, HTextAlign="Left"})
  
  currentHorizontalPosition = getHorizontalStartPosition(controlMargin, currentHorizontalPosition, labelWidth)
  layout["countdown_active"]            = { PrettyName = "Outputs~Countdown Active", Style = "Led", Position = {currentHorizontalPosition, currentVerticalPosition}, Size = {ledWidth, ledHeight}, Color = colors.LightBlue }
  
  --vacancy time row
  currentVerticalPosition = getVerticalStartPosition(controlMargin, currentVerticalPosition, ledHeight)
  table.insert(graphics, {Type="Label", Text="Vacancy Time", Position = {5, currentVerticalPosition}, Size = {labelWidth, labelHeight}, FontSize = 18, HTextAlign="Left"})
  
  --vacancy time button start row
  currentVerticalPosition = getVerticalStartPosition(controlMargin, currentVerticalPosition, labelHeight)
  
  layout["increment_vacancy_time"]      = { PrettyName = "Occupancy Sensor~Increment Vacancy Time", Style="Button", Legend="Vacancy Time +", ButtonStyle = "Momentary", Position = {5, currentVerticalPosition}, Size = {buttonWidth, buttonHeight}, Color = colors.MediumRed, FontSize = 18, ButtonVisualStyle = "Flat"}
  currentHorizontalPosition = getHorizontalStartPosition(controlMargin, 5, buttonWidth)
  layout["vacancy_time_seconds"]        = { PrettyName = "Occupancy Sensor~Vacancy Time", Style = "Text", Position = {currentHorizontalPosition, currentVerticalPosition}, Size = {countdownTimeIndicatorWidth, countdownTimeIndicatorHeight}, Color = colors.LightRed, FontSize = 18}
  currentHorizontalPosition = getHorizontalStartPosition(controlMargin, currentHorizontalPosition, countdownTimeIndicatorWidth)
  table.insert(graphics, {Type="Label", Text=instructionsText, Position = { currentHorizontalPosition, currentVerticalPosition}, Size = { labelWidth + controlMargin + ledWidth, (countdownTimeIndicatorHeight * 2 + controlMargin * 2 + labelHeight) }, FontSize= 12, HTextAlign = "Center"})
  
  --vacancy time button end row
  currentVerticalPosition = getVerticalStartPosition(controlMargin, currentVerticalPosition, buttonHeight)
  layout["decrement_vacancy_time"]      = { PrettyName = "Occupancy Sensor~Decrement Vacancy Time", Style="Button",  Legend="Vacancy Time -", ButtonStyle = "Momentary", Position = {5, currentVerticalPosition}, Size = {buttonWidth, buttonHeight}, Color = colors.MediumRed, FontSize = 18, ButtonVisualStyle = "Flat" }
  
  --countdown time adjustment label row
  currentVerticalPosition = getVerticalStartPosition(controlMargin, currentVerticalPosition, buttonHeight)
  table.insert(graphics, {Type="Label", Text="Countdown Time", Position = {5, currentVerticalPosition}, Size = {labelWidth, labelHeight}, FontSize = 18, HTextAlign="Left"})
  
  --countdown time button start row
  currentVerticalPosition = getVerticalStartPosition(controlMargin, currentVerticalPosition, labelHeight)
  layout["increment_countdown_time"]    = { PrettyName = "Countdown~Increment Countdown Time", Style="Button", Legend="Countdown Time +", ButtonStyle = "Momentary", Position = {5, currentVerticalPosition}, Size = {buttonWidth, buttonHeight}, Color = colors.MediumBlue, FontSize = 16, ButtonVisualStyle = "Flat" }
  currentHorizontalPosition = getHorizontalStartPosition(controlMargin, 5, buttonWidth)
  layout["countdown_time_seconds"]      = { PrettyName = "Countdown~Countdown Time", Style = "Text", Position = {currentHorizontalPosition, currentVerticalPosition}, Size = {countdownTimeIndicatorWidth, countdownTimeIndicatorHeight}, Color = colors.LightBlue, FontSize = 18}

  --countdown time button end row
  currentVerticalPosition = getVerticalStartPosition(controlMargin, currentVerticalPosition, buttonHeight)
  layout["decrement_countdown_time"]    = { PrettyName = "Countdown~Decrement Countdown Time", Style="Button", Legend="Countdown Time -", ButtonStyle = "Momentary", Position = {5, currentVerticalPosition}, Size = {buttonWidth, buttonHeight}, Color = colors.MediumBlue, FontSize = 16, ButtonVisualStyle = "Flat" }
  
  --countdown label row
  currentVerticalPosition = getVerticalStartPosition(controlMargin, currentVerticalPosition, buttonHeight)
  table.insert(graphics, {Type="Label", Text="Countdown Control", Position = {5, currentVerticalPosition}, Size = {labelWidth, labelHeight}, FontSize = 18, HTextAlign="Left"})
  
  --countdown control start row
  currentVerticalPosition = getVerticalStartPosition(controlMargin, currentVerticalPosition, labelHeight)
  layout["start_countdown"]             = { PrettyName = "Countdown~Start Countdown", Style="Button", Legend="Start Countdown", ButtonStyle = "Momentary", Position = {5, currentVerticalPosition}, Size = {buttonWidth, buttonHeight}, Color = colors.DarkBlue, FontSize = 18, ButtonVisualStyle = "Flat" }
  
  --countdown control end row
  currentVerticalPosition = getVerticalStartPosition(controlMargin, currentVerticalPosition, buttonHeight)
  layout["stop_countdown"]              = { PrettyName = "Countdown~Stop Countdown", Style="Button", Legend="Stop Countdown", ButtonStyle = "Momentary", Position = {5, currentVerticalPosition}, Size = {buttonWidth, buttonHeight}, Color = colors.DarkBlue, FontSize = 18, ButtonVisualStyle = "Flat" }
  
  --auto off label row 
  currentVerticalPosition = getVerticalStartPosition(controlMargin, currentVerticalPosition, buttonHeight)
  table.insert(graphics, {Type="Label", Text="Auto Off", Position = {5, currentVerticalPosition}, Size = {labelWidth, labelHeight}, FontSize = 18, HTextAlign="Left"})
  
  currentVerticalPosition = getVerticalStartPosition(controlMargin, currentVerticalPosition, labelHeight)
  layout['auto_shutdown_time_enabled']  = { PrettyName = "Auto Off~Enabled", Style="Button", Position = {5, currentVerticalPosition}, Size={buttonWidth, buttonHeight}, FontSize = 18, Color = colors.LightRed }
  
  --auto off time indicator row
  currentVerticalPosition = getVerticalStartPosition(controlMargin, currentVerticalPosition, buttonHeight)
  layout["auto_shutdown_hours"]         = { PrettyName = "Auto Off~Time Hours", Style = "Text", Position = {5, currentVerticalPosition}, Size = {buttonWidth, buttonHeight}, FontSize = 18, Color = colors.LightGreen }
  currentHorizontalPosition = getHorizontalStartPosition(controlMargin, 5, labelWidth)
  layout["auto_shutdown_minutes"]       = { PrettyName = "Auto Off~Time Minutes", Style = "Text", Position = {currentHorizontalPosition, currentVerticalPosition}, Size = {buttonWidth, buttonHeight}, FontSize = 18, Color = colors.LightGreen}
  currentHorizontalPosition = getHorizontalStartPosition(controlMargin, currentHorizontalPosition, labelWidth)
  layout["auto_shutdown_pm"]       = { PrettyName = "Auto Off~Time PM?", Style="Button", Legend="PM", ButtonStyle = "Toggle", Position = {currentHorizontalPosition, currentVerticalPosition}, Size = {buttonWidth, buttonHeight}, Color = colors.MediumGreen, FontSize = 16, ButtonVisualStyle = "Flat" }
  
  --auto off time start row
  currentVerticalPosition = getVerticalStartPosition(controlMargin, currentVerticalPosition, buttonHeight)
  layout["increment_shutdown_hours"]    = { PrettyName = "Auto Off~Increment Hour", Style="Button", Legend="Hour +", ButtonStyle = "Momentary", Position = {5, currentVerticalPosition}, Size = {buttonWidth, buttonHeight}, Color = colors.DarkGreem, FontSize = 16, ButtonVisualStyle = "Flat" }
  currentHorizontalPosition = getHorizontalStartPosition(controlMargin, 5, labelWidth)
  layout["increment_shutdown_minutes"]  = { PrettyName = "Auto Off~Increment Minute", Style="Button", Legend="Minute +", ButtonStyle = "Momentary", Position = {currentHorizontalPosition, currentVerticalPosition}, Size = {buttonWidth, buttonHeight}, Color = colors.DarkGreem, FontSize = 16, ButtonVisualStyle = "Flat" }
  
  --auto off time end row
  currentVerticalPosition = getVerticalStartPosition(controlMargin, currentVerticalPosition, buttonHeight)
  layout["decrement_shutdown_hours"]    = { PrettyName = "Auto Off~Decrement Hour", Style="Button", Legend="Hour -", ButtonStyle = "Momentary", Position = {5, currentVerticalPosition}, Size = {buttonWidth, buttonHeight}, Color = colors.DarkGreem, FontSize = 16, ButtonVisualStyle = "Flat" }
  currentHorizontalPosition = getHorizontalStartPosition(controlMargin, 5, labelWidth)
  layout["decrement_shutdown_minutes"]  = { PrettyName = "Auto Off~Decrement Minute", Style="Button", Legend="Minute -", ButtonStyle = "Momentary", Position = {currentHorizontalPosition, currentVerticalPosition}, Size = {buttonWidth, buttonHeight}, Color = colors.DarkGreem, FontSize = 16, ButtonVisualStyle = "Flat" }
end