local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

local FarmService = {}

local farmsFolder = Workspace:WaitForChild("Farms")
local assignedFarms = {}

local function findOpenFarm()
	for _, farm in ipairs(farmsFolder:GetChildren()) do
		if not assignedFarms[farm] then
			return farm
		end
	end
	return nil
end

function FarmService:Assign(player)
	local farm = findOpenFarm()

	if not farm then
		warn("No available farms.")
		return
	end

	assignedFarms[farm] = player

	local spawn = farm:FindFirstChild("Spawn")

	if spawn then
		local function teleport(character)
			local root = character:WaitForChild("HumanoidRootPart")
			root.CFrame = spawn.CFrame + Vector3.new(0, 3, 0)
		end

		if player.Character then
			teleport(player.Character)
		end

		player.CharacterAdded:Connect(teleport)
	end

	print(("[FarmService] %s assigned to %s"):format(player.Name, farm.Name))
end

function FarmService:Init()
	Players.PlayerAdded:Connect(function(player)
		self:Assign(player)
	end)

	print("[FarmService] Initialized")
end

return FarmService