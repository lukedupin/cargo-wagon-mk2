-- Item definitions
data:extend({
  -- Tungsten Cargo Wagon Item
  {
    type = "item",
    name = "tungsten-cargo-wagon",
    icon = "__cargo-wagon-mk2__/graphics/icons/tungsten-cargo-wagon.png",
    icon_size = 64,
    subgroup = "train-transport",
    order = "a[train-system]-g[tungsten-cargo-wagon]",
    place_result = "tungsten-cargo-wagon",
    stack_size = 5
  },
  
  -- Holmium Cargo Wagon Item
  {
    type = "item",
    name = "holmium-cargo-wagon",
    icon = "__cargo-wagon-mk2__/graphics/icons/holmium-cargo-wagon.png",
    icon_size = 64,
    subgroup = "train-transport",
    order = "a[train-system]-h[holmium-cargo-wagon]",
    place_result = "holmium-cargo-wagon",
    stack_size = 5
  },
  
  -- Carbon Fiber Cargo Wagon Item
  {
    type = "item",
    name = "carbon-fiber-cargo-wagon",
    icon = "__cargo-wagon-mk2__/graphics/icons/carbon-fiber-cargo-wagon.png",
    icon_size = 64,
    subgroup = "train-transport",
    order = "a[train-system]-i[carbon-fiber-cargo-wagon]",
    place_result = "carbon-fiber-cargo-wagon",
    stack_size = 5
  },
  
  -- Tungsten Fluid Wagon Item
  {
    type = "item",
    name = "tungsten-fluid-wagon",
    icon = "__cargo-wagon-mk2__/graphics/icons/tungsten-fluid-wagon.png",
    icon_size = 64,
    subgroup = "train-transport",
    order = "a[train-system]-j[tungsten-fluid-wagon]",
    place_result = "tungsten-fluid-wagon",
    stack_size = 5
  },
  
  -- Holmium Fluid Wagon Item
  {
    type = "item",
    name = "holmium-fluid-wagon",
    icon = "__cargo-wagon-mk2__/graphics/icons/holmium-fluid-wagon.png",
    icon_size = 64,
    subgroup = "train-transport",
    order = "a[train-system]-k[holmium-fluid-wagon]",
    place_result = "holmium-fluid-wagon",
    stack_size = 5
  },
  
  -- Carbon Fiber Fluid Wagon Item
  {
    type = "item",
    name = "carbon-fiber-fluid-wagon",
    icon = "__cargo-wagon-mk2__/graphics/icons/carbon-fiber-fluid-wagon.png",
    icon_size = 64,
    subgroup = "train-transport",
    order = "a[train-system]-l[carbon-fiber-fluid-wagon]",
    place_result = "carbon-fiber-fluid-wagon",
    stack_size = 5
  }
})



-- Entity definitions using table.deepcopy
local tungsten_cargo_wagon = table.deepcopy(data.raw["cargo-wagon"]["cargo-wagon"])
tungsten_cargo_wagon.name = "tungsten-cargo-wagon"
tungsten_cargo_wagon.minable.result = "tungsten-cargo-wagon"
tungsten_cargo_wagon.inventory_size = data.raw["cargo-wagon"]["cargo-wagon"].inventory_size * settings.startup["trains-mk2-tungsten-capacity-multiplier"].value
tungsten_cargo_wagon.weight = data.raw["cargo-wagon"]["cargo-wagon"].weight * settings.startup["trains-mk2-tungsten-weight-multiplier"].value
tungsten_cargo_wagon.color = {r = 0.7, g = 0.7, b = 0.8, a = 1.0} -- Tungsten gray-blue tint

-- for _, layer in pairs(tungsten_cargo_wagon.pictures.rotated.layers) do
--   layer.tint = {r = 0.7, g = 0.7, b = 0.8, a = 1.0}
-- end

local holmium_cargo_wagon = table.deepcopy(data.raw["cargo-wagon"]["cargo-wagon"])
holmium_cargo_wagon.name = "holmium-cargo-wagon"
holmium_cargo_wagon.minable.result = "holmium-cargo-wagon"
holmium_cargo_wagon.inventory_size = data.raw["cargo-wagon"]["cargo-wagon"].inventory_size * settings.startup["trains-mk2-holmium-capacity-multiplier"].value
holmium_cargo_wagon.weight = data.raw["cargo-wagon"]["cargo-wagon"].weight * settings.startup["trains-mk2-holmium-weight-multiplier"].value
holmium_cargo_wagon.color = {r = 1.0, g = 0.7, b = 0.8, a = 1.0} -- Holmium pink tint

-- for _, layer in pairs(holmium_cargo_wagon.pictures.rotated.layers) do
--   layer.tint = {r = 1.0, g = 0.7, b = 0.8, a = 1.0}
-- end

local carbon_fiber_cargo_wagon = table.deepcopy(data.raw["cargo-wagon"]["cargo-wagon"])
carbon_fiber_cargo_wagon.name = "carbon-fiber-cargo-wagon"
carbon_fiber_cargo_wagon.minable.result = "carbon-fiber-cargo-wagon"
carbon_fiber_cargo_wagon.inventory_size = data.raw["cargo-wagon"]["cargo-wagon"].inventory_size * settings.startup["trains-mk2-carbon-fiber-capacity-multiplier"].value
carbon_fiber_cargo_wagon.weight = data.raw["cargo-wagon"]["cargo-wagon"].weight * settings.startup["trains-mk2-carbon-fiber-weight-multiplier"].value
carbon_fiber_cargo_wagon.max_health = data.raw["cargo-wagon"]["cargo-wagon"].max_health * 1.25
carbon_fiber_cargo_wagon.color = {r = 0.2, g = 0.2, b = 0.2, a = 1.0} -- Carbon fiber dark tint
-- for _, layer in pairs(carbon_fiber_cargo_wagon.pictures.rotated.layers) do
--   layer.tint = {r = 0.2, g = 0.2, b = 0.2, a = 1.0}
-- end

local tungsten_fluid_wagon = table.deepcopy(data.raw["fluid-wagon"]["fluid-wagon"])
tungsten_fluid_wagon.name = "tungsten-fluid-wagon"
tungsten_fluid_wagon.minable.result = "tungsten-fluid-wagon"
tungsten_fluid_wagon.capacity = data.raw["fluid-wagon"]["fluid-wagon"].capacity * settings.startup["trains-mk2-tungsten-capacity-multiplier"].value
tungsten_fluid_wagon.weight = data.raw["fluid-wagon"]["fluid-wagon"].weight * settings.startup["trains-mk2-tungsten-weight-multiplier"].value
tungsten_fluid_wagon.color = {r = 0.8, g = 0.9, b = 1.0, a = 1.0} -- Titanium blue tint
-- for _, layer in pairs(tungsten_fluid_wagon.pictures.rotated.layers) do
--   layer.tint = {r = 0.8, g = 0.9, b = 1.0, a = 1.0}
-- end

local holmium_fluid_wagon = table.deepcopy(data.raw["fluid-wagon"]["fluid-wagon"])
holmium_fluid_wagon.name = "holmium-fluid-wagon"
holmium_fluid_wagon.minable.result = "holmium-fluid-wagon"
holmium_fluid_wagon.capacity = data.raw["fluid-wagon"]["fluid-wagon"].capacity * settings.startup["trains-mk2-holmium-capacity-multiplier"].value
holmium_fluid_wagon.weight = data.raw["fluid-wagon"]["fluid-wagon"].weight * settings.startup["trains-mk2-holmium-weight-multiplier"].value
holmium_fluid_wagon.color = {r = 1.0, g = 0.7, b = 0.8, a = 1.0} -- Holmium pink tint
-- for _, layer in pairs(holmium_fluid_wagon.pictures.rotated.layers) do
--   layer.tint = {r = 1.0, g = 0.7, b = 0.8, a = 1.0}
-- end

local carbon_fiber_fluid_wagon = table.deepcopy(data.raw["fluid-wagon"]["fluid-wagon"])
carbon_fiber_fluid_wagon.name = "carbon-fiber-fluid-wagon"
carbon_fiber_fluid_wagon.minable.result = "carbon-fiber-fluid-wagon"
carbon_fiber_fluid_wagon.capacity = data.raw["fluid-wagon"]["fluid-wagon"].capacity * settings.startup["trains-mk2-carbon-fiber-capacity-multiplier"].value
carbon_fiber_fluid_wagon.weight = data.raw["fluid-wagon"]["fluid-wagon"].weight * settings.startup["trains-mk2-carbon-fiber-weight-multiplier"].value
carbon_fiber_fluid_wagon.max_health = data.raw["fluid-wagon"]["fluid-wagon"].max_health * 1.25
carbon_fiber_fluid_wagon.color = {r = 0.2, g = 0.2, b = 0.2, a = 1.0} -- Carbon fiber dark tint
-- for _, layer in pairs(carbon_fiber_fluid_wagon.pictures.rotated.layers) do
--   layer.tint = {r = 0.2, g = 0.2, b = 0.2, a = 1.0}
-- end

-- Add all the new entities to data
data:extend({
  tungsten_cargo_wagon,
  holmium_cargo_wagon,
  carbon_fiber_cargo_wagon,
  tungsten_fluid_wagon,
  holmium_fluid_wagon,
  carbon_fiber_fluid_wagon
})









-- Recipe definitions
data:extend({
  -- Tungsten Cargo Wagon Recipe
  {
    type = "recipe",
    name = "tungsten-cargo-wagon",
    categories = {"crafting"},
    enabled = false,
    energy_required = 10,
    ingredients = {
      {type = "item", name = "cargo-wagon", amount = 1},
      {type = "item", name = "tungsten-plate", amount = 10}
    },
    results = {
      {type = "item", name = "tungsten-cargo-wagon", amount = 1}
    }
  },
  
  -- Holmium Cargo Wagon Recipe
  {
    type = "recipe", 
    name = "holmium-cargo-wagon",
    categories = {"crafting"},
    enabled = false,
    energy_required = 10,
    ingredients = {
      {type = "item", name = "cargo-wagon", amount = 1},
      {type = "item", name = "holmium-plate", amount = 10}
    },
    results = {
      {type = "item", name = "holmium-cargo-wagon", amount = 1}
    }
  },
  
  -- Carbon Fiber Cargo Wagon Recipe (Ultimate)
  {
    type = "recipe",
    name = "carbon-fiber-cargo-wagon",
    categories = {"crafting"},
    enabled = false,
    energy_required = 15,
    ingredients = {
      {type = "item", name = "tungsten-cargo-wagon", amount = 1},
      {type = "item", name = "holmium-cargo-wagon", amount = 1},
      {type = "item", name = "carbon-fiber", amount = 10}
    },
    results = {
      {type = "item", name = "carbon-fiber-cargo-wagon", amount = 1}
    }
  },
  
  -- Tungsten Fluid Wagon Recipe
  {
    type = "recipe",
    name = "tungsten-fluid-wagon",
    categories = {"crafting"},
    enabled = false,
    energy_required = 10,
    ingredients = {
      {type = "item", name = "fluid-wagon", amount = 1},
      {type = "item", name = "tungsten-plate", amount = 10}
    },
    results = {
      {type = "item", name = "tungsten-fluid-wagon", amount = 1}
    }
  },
  
  -- Holmium Fluid Wagon Recipe
  {
    type = "recipe",
    name = "holmium-fluid-wagon",
    categories = {"crafting"},
    enabled = false, 
    energy_required = 10,
    ingredients = {
      {type = "item", name = "fluid-wagon", amount = 1},
      {type = "item", name = "holmium-plate", amount = 10}
    },
    results = {
      {type = "item", name = "holmium-fluid-wagon", amount = 1}
    }
  },
  
  -- Carbon Fiber Fluid Wagon Recipe (Ultimate)
  {
    type = "recipe",
    name = "carbon-fiber-fluid-wagon",
    categories = {"crafting"},
    enabled = false,
    energy_required = 15, 
    ingredients = {
      {type = "item", name = "tungsten-fluid-wagon", amount = 1},
      {type = "item", name = "holmium-fluid-wagon", amount = 1},
      {type = "item", name = "carbon-fiber", amount = 10}
    },
    results = {
      {type = "item", name = "carbon-fiber-fluid-wagon", amount = 1}
    }
  }
})


-- Trains Mk2 Mod by Orbital917
-- Technology definitions for upgraded wagons

data:extend({
  -- Tungsten Wagons Technology
  {
    type = "technology",
    name = "tungsten-wagons",
    icon_size = 256,
    icon = "__cargo-wagon-mk2__/graphics/tungsten-cargo-wagon.png",
    effects = {
      {
        type = "unlock-recipe",
        recipe = "tungsten-cargo-wagon"
      },
      {
        type = "unlock-recipe", 
        recipe = "tungsten-fluid-wagon"
      }
    },
    prerequisites = {
      "railway",
      "metallurgic-science-pack"  -- Vulcanus planet tech (tungsten source)
    },
    unit = {
      count = 500,
      ingredients = {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"chemical-science-pack", 1},
        {"metallurgic-science-pack", 1}
      },
      time = 60
    },
    order = "c-g-c-a"
  },
  
  -- Holmium Wagons Technology
  {
    type = "technology", 
    name = "holmium-wagons",
    icon_size = 256,
    icon = "__cargo-wagon-mk2__/graphics/holmium-cargo-wagon.png",
    effects = {
      {
        type = "unlock-recipe",
        recipe = "holmium-cargo-wagon"
      },
      {
        type = "unlock-recipe",
        recipe = "holmium-fluid-wagon"
      }
    },
    prerequisites = {
      "railway",
      "electromagnetic-science-pack"  -- Fulgora planet tech (holmium source)
    },
    unit = {
      count = 500,
      ingredients = {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"chemical-science-pack", 1},
        {"electromagnetic-science-pack", 1}
      },
      time = 60
    },
    order = "c-g-c-b"
  },
  
  -- Carbon Fiber Wagons Technology (Ultimate)
  {
    type = "technology",
    name = "carbon-fiber-wagons", 
    icon_size = 256,
    icon = "__cargo-wagon-mk2__/graphics/carbon-fiber-cargo-wagon.png",
    effects = {
      {
        type = "unlock-recipe",
        recipe = "carbon-fiber-cargo-wagon"
      },
      {
        type = "unlock-recipe",
        recipe = "carbon-fiber-fluid-wagon"
      }
    },
    prerequisites = {
      "tungsten-wagons",
      "holmium-wagons",
      "agricultural-science-pack"  -- Gleba planet tech (carbon fiber source)
    },
    unit = {
      count = 500,
      ingredients = {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"chemical-science-pack", 1},
        {"metallurgic-science-pack", 1},
        {"electromagnetic-science-pack", 1},
        {"agricultural-science-pack", 1}
      },
      time = 60
    },
    order = "c-g-c-c"
  }
})
