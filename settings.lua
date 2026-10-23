-- Trains Mk2 Mod by Orbital917
-- Settings definitions for wagon upgrades
-- File: settings.lua

data:extend({
  -- Tungsten Wagon Settings
  {
    type = "double-setting",
    name = "trains-mk2-tungsten-capacity-multiplier",
    setting_type = "startup",
    default_value = 2.0,
    minimum_value = 1.0,
    maximum_value = 10.0,
    order = "a-a"
  },
  {
    type = "double-setting", 
    name = "trains-mk2-tungsten-weight-multiplier",
    setting_type = "startup",
    default_value = 1.0,
    minimum_value = 0.1,
    maximum_value = 5.0,
    order = "a-b"
  },
  
  -- Holmium Wagon Settings
  {
    type = "double-setting",
    name = "trains-mk2-holmium-capacity-multiplier", 
    setting_type = "startup",
    default_value = 1.0,
    minimum_value = 0.1,
    maximum_value = 10.0,
    order = "b-a"
  },
  {
    type = "double-setting",
    name = "trains-mk2-holmium-weight-multiplier",
    setting_type = "startup", 
    default_value = 0.4,
    minimum_value = 0.1,
    maximum_value = 5.0,
    order = "b-b"
  },
  
  -- Carbon Fiber Wagon Settings
  {
    type = "double-setting",
    name = "trains-mk2-carbon-fiber-capacity-multiplier",
    setting_type = "startup",
    default_value = 3.0,
    minimum_value = 1.0,
    maximum_value = 10.0,
    order = "c-a"
  },
  {
    type = "double-setting",
    name = "trains-mk2-carbon-fiber-weight-multiplier",
    setting_type = "startup",
    default_value = 0.3,
    minimum_value = 0.1,
    maximum_value = 5.0,
    order = "c-b"
  },
  {
    type = "bool-setting",
    name = "trains-mk2-tint-enabled",
    setting_type = "startup",
    default_value = true,
    order = "a-a"
  }
})
