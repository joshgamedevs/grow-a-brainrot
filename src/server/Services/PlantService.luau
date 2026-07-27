local Workspace = game:GetService("Workspace")

local PlantService = {}

local plantsFolder = Workspace:FindFirstChild("Plants")

if not plantsFolder then
    plantsFolder = Instance.new("Folder")
    plantsFolder.Name = "Plants"
    plantsFolder.Parent = Workspace
end

function PlantService:Plant(plot, player)

    if plot:GetAttribute("Occupied") then
        return
    end

    plot:SetAttribute("Occupied", true)

    local plant = Instance.new("Part")
    plant.Name = "SigmaSeed"

    plant.Size = Vector3.new(1,1,1)
    plant.Anchored = true
    plant.Color = Color3.fromRGB(0,255,0)

    plant.Position = plot.Position + Vector3.new(0,1,0)

    plant.Parent = plantsFolder

    print(player.Name .. " planted Sigma Seed")

end

function PlantService:Init()

    print("[PlantService] Initialized")

end

return PlantService