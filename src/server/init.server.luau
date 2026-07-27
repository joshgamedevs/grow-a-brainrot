local PlantService = require(script.Services.PlantService)
local FarmService = require(script.Services.FarmService)
local PlotService = require(script.Services.PlotService)

PlantService:Init()
FarmService:Init()
PlotService:Init()

print("[Server] Grow A Brainrot initialized")