local Parent = script:FindFirstAncestor("Adaptivity").Parent
local SignalsModule = require(Parent.Signals)
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)
local WatchSafeAreaProbesModule = require(script.Parent.watchSafeAreaProbes)
local config = {
	[Enum.Platform.XBoxOne] = true,
	[Enum.Platform.XBox360] = true,
	[Enum.Platform.WiiU] = true,
	[Enum.Platform.PS3] = true,
	[Enum.Platform.PS4] = true,
	[Enum.Platform.PS5] = true,
	[Enum.Platform.Ouya] = true,
	[Enum.Platform.AndroidTV] = true
}
local config1 = { left = 0, top = 0, right = 0, bottom = 0 }

local function _(Value: number, p1: number): number
	return math.round(Value + p1) - math.round(Value)
end

return function(p1)
	-- upvalues: config (copy), config1 (copy), SignalsModule (copy), WatchSafeAreaProbesModule (copy), TypedTutilsModule (copy)
	local Success, Result = pcall(function()
		return game:GetService("UserInputService"):GetPlatform()
	end)
	
	if Success and config[Result] == true then
		local GuiService = game:GetService("GuiService")
		local Signal, Signal2 = SignalsModule.createSignal(0)
		local Count = 0
		local WatchSafeAreaProbesModuleResult = WatchSafeAreaProbesModule(function()
			-- upvalues: Count (ref), Signal2 (copy)
			Count += 1
			Signal2(Count)
		end)
		
		return SignalsModule.createComputed(function(p2)
			-- upvalues: p1 (copy), Signal (copy), GuiService (copy)
			local ViewportSize: number = p1.getViewportSize(p2)
			Signal(p2)
			local InsetArea = GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets)
			local InsetArea1 = GuiService:GetInsetArea(Enum.ScreenInsets.None)
			local MinDelta = InsetArea.Min - InsetArea1.Min
			local MaxDelta = InsetArea1.Max - InsetArea.Max
			local ScaledViewportSize = ViewportSize * 0.05
			local X: number = MinDelta.X
			local RoundedDelta = math.round(X + ScaledViewportSize.X) - math.round(X)
			local Y: number = MinDelta.Y
			local RoundedDelta1 = math.round(Y + ScaledViewportSize.Y) - math.round(Y)
			local X1: number = MaxDelta.X
			local RoundedDelta2 = math.round(X1 + ScaledViewportSize.X) - math.round(X1)
			local Y1: number = MaxDelta.Y
			
			return {
				left = RoundedDelta,
				top = RoundedDelta1,
				right = RoundedDelta2,
				bottom = math.round(Y1 + ScaledViewportSize.Y) - math.round(Y1)
			}
		end, TypedTutilsModule.shallowEqual), function()
			-- upvalues: WatchSafeAreaProbesModuleResult (copy)
			WatchSafeAreaProbesModuleResult()
		end
	else
		return function(_)
			-- upvalues: config1 (upval)
			return config1
		end, function() end
	end
end