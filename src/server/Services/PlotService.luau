local Workspace = game:GetService("Workspace")

local PlotService = {}

function PlotService:Init()
	local farms = Workspace:WaitForChild("Farms")

	for _, farm in ipairs(farms:GetChildren()) do
		local plotsFolder = farm:FindFirstChild("Plots")

		if plotsFolder then
			for _, plot in ipairs(plotsFolder:GetChildren()) do
				local clickDetector = plot:FindFirstChildOfClass("ClickDetector")

				if not clickDetector then
					clickDetector = Instance.new("ClickDetector")
					clickDetector.MaxActivationDistance = 20
					clickDetector.Parent = plot
				end

				print("[PlotService] Registered", plot.Name)
			end
		end
	end

	print("[PlotService] Initialized")
end

return PlotService