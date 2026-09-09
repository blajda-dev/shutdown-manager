controls = 
{
  {
    Name = "occupancy",
    ControlType = "Indicator", IndicatorType = "Led",
    UserPin = false, PinStyle = "Input",
  },
  {
    Name = "vacancy_time_seconds",
    ControlType = "Knob", ControlUnit = "Integer",
    UserPin = true, PinStyle = "Both",
    Min = 60, Max = 21600
  },
  {
    Name = "increment_vacancy_time",
    ControlType = "Button", ButtonType = "Momentary",
    UserPin = true, PinStyle = "Input",
  },
  {
    Name = "decrement_vacancy_time",
    ControlType = "Button", ButtonType = "Momentary",
    UserPin = true, PinStyle = "Input",
  },
  {
    Name = "countdown_time_seconds",
    ControlType = "Knob", ControlUnit = "Integer",
    UserPin = true, PinStyle = "Output",
    Min = 5, Max = 360
  },
  {
    Name = "countdown_time_remaining",
    ControlType = "Knob", ControlUnit = "Integer",
    UserPin = true, PinStyle = "Both",
    Min = 0, Max = 360
  },
  {
    Name = "vacancy_time_remaining",
    ControlType = "Knob", ControlUnit = "Integer",
    UserPin = true, PinStyle = "Both",
    Min = 0, Max = 21600
  },
  {
    Name = "increment_countdown_time",
    ControlType = "Button", ButtonType = "Momentary",
    UserPin = true, PinStyle = "Input",
  },
  {
    Name = "decrement_countdown_time",
    ControlType = "Button", ButtonType = "Momentary",
    UserPin = true, PinStyle = "Input",
  },
  {
    Name = "auto_shutdown_hours",
    ControlType = "Knob", ControlUnit = "Integer",
    UserPin = true, PinStyle = "Input",
    Min = 1, Max = 12
  },
  {
    Name = "increment_shutdown_hours",
    ControlType = "Button", ButtonType = "Momentary",
    UserPin = true, PinStyle = "Input",
  },
  {
    Name = "decrement_shutdown_hours",
    ControlType = "Button", ButtonType = "Momentary",
    UserPin = true, PinStyle = "Input",
  },
  {
    Name = "auto_shutdown_minutes",
    ControlType = "Knob", ControlUnit = "Integer",
    UserPin = true, PinStyle = "Input",
    Min = 0, Max = 59
  },
  {
    Name = "auto_shutdown_time_enabled",
    ControlType = "Button", ButtonType = "Toggle",
    UserPin = false
  },
  {
    Name = "increment_shutdown_minutes",
    ControlType = "Button", ButtonType = "Momentary",
    UserPin = true, PinStyle = "Input",
  },
  {
    Name = "decrement_shutdown_minutes",
    ControlType = "Button", ButtonType = "Momentary",
    UserPin = true, PinStyle = "Input",
  },
  {
    Name = "auto_shutdown_pm",
    ControlType = "Button", ButtonType = "Toggle",
    UserPin = true, PinStyle = "Input",
  },
  {
    Name = "start_countdown",
    ControlType = "Button", ButtonType = "Momentary",
    UserPin = true, PinStyle = "Input",
  },
  {
    Name = "stop_countdown",
    ControlType = "Button", ButtonType = "Momentary",
    UserPin = true, PinStyle = "Input",
  },
  {
    Name = "countdown_active",
    ControlType = "Indicator", IndicatorType = "Led",
    UserPin = false, PinStyle = "Output",
  },
   {
    Name = "occupancy_countdown_active",
    ControlType = "Indicator", IndicatorType = "Led",
    UserPin = false, PinStyle = "Output",
  },
  {
    Name = "shutdown",
    ControlType = "Indicator", IndicatorType = "Led",
    UserPin = false, PinStyle = "Output",
  }
}

for _, control in pairs(controls) do
  table.insert(ctrls, control)
end