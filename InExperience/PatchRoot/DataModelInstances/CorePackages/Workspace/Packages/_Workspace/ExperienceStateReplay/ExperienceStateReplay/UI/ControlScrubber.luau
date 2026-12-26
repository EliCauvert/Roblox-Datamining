-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local LoadSlicesModule = require(script.Parent.LoadSlices)
local UserInputService = game:GetService("UserInputService")
local ExperienceStateRecordingService = game:GetService("ExperienceStateRecordingService")
local Mouse = game:GetService("Players").LocalPlayer:GetMouse()

function computePercentX(p1, p2, p3)
	local X = p1.X
	
	return (p3 - X) / (X + p2.X - X)
end

local Module = {
	jumpTo = function(p1)
		-- upvalues: Mouse (copy), LoadSlicesModule (copy), ExperienceStateRecordingService (copy)
		local PercentX: number = computePercentX(p1.ScrubberLoadProgress.AbsolutePosition, p1.ScrubberLoadProgress.AbsoluteSize, Mouse.X)
		
		if PercentX < 0 or PercentX > 1 then
			LoadSlicesModule.loadNoncontiguousSlice(p1, (computePercentX(p1.ScrubberButton.AbsolutePosition, p1.ScrubberButton.AbsoluteSize, Mouse.X)))
		else
			ExperienceStateRecordingService:SetPlaybackPercentage(PercentX)
		end
	end
}

function Module.setupControl(p1)
	-- upvalues: UserInputService (copy), Module (copy)
	p1.ScrubberButton.MouseMoved:Connect(function()
		-- upvalues: UserInputService (upval), Module (upval), p1 (copy)
		if UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
			Module.jumpTo(p1)
		end
	end)
	p1.ScrubberButton.MouseButton1Down:Connect(function()
		-- upvalues: Module (upval), p1 (copy)
		Module.jumpTo(p1)
	end)
end

return Module