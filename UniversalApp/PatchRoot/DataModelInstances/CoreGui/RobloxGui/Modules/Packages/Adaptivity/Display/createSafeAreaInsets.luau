local Parent = script:FindFirstAncestor("Adaptivity").Parent
local SignalsModule = require(Parent.Signals)
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)
local WatchSafeAreaProbesModule = require(script.Parent.watchSafeAreaProbes)

return function(p1)
	-- upvalues: SignalsModule (copy), WatchSafeAreaProbesModule (copy), TypedTutilsModule (copy)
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
		p1.getViewportSize(p2)
		Signal(p2)
		local InsetArea = GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets)
		local InsetArea1 = GuiService:GetInsetArea(Enum.ScreenInsets.None)
		local MinDelta = InsetArea.Min - InsetArea1.Min
		local MaxDelta = InsetArea1.Max - InsetArea.Max
		
		return {
			left = math.round(MinDelta.X),
			top = math.round(MinDelta.Y),
			right = math.round(MaxDelta.X),
			bottom = math.round(MaxDelta.Y),
			coreUiTop = math.round(GuiService:GetInsetArea(Enum.ScreenInsets.CoreUISafeInsets).Min.Y - InsetArea.Min.Y)
		}
	end, TypedTutilsModule.shallowEqual), function()
		-- upvalues: WatchSafeAreaProbesModuleResult (copy)
		WatchSafeAreaProbesModuleResult()
	end
end