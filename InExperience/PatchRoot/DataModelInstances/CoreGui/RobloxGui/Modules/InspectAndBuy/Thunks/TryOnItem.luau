-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script.Parent.Parent
local ThunkModule = require(Parent.Thunk)
local AnalyticsModule = require(Parent.Services.Analytics)
local SetTryingOnInfoModule = require(Parent.Actions.SetTryingOnInfo)
local SendCounterModule = require(Parent.Thunks.SendCounter)
local ConstantsModule = require(Parent.Constants)
local List = { AnalyticsModule }

return function(p1, p2, p3, p4, p5)
	-- upvalues: ThunkModule (copy), List (copy), AnalyticsModule (copy), SetTryingOnInfoModule (copy), SendCounterModule (copy), ConstantsModule (copy)
	return ThunkModule.new(script.Name, List, function(p6, p7)
		-- upvalues: AnalyticsModule (upval), p4 (copy), p5 (copy), p2 (copy), SetTryingOnInfoModule (upval), p1 (copy), p3 (copy), SendCounterModule (upval), ConstantsModule (upval)
		local v1 = p7[AnalyticsModule]
		local Str = nil
		local v2 = nil
		
		if p4 then
			Str = "Bundle"
			v2 = p5
		else
			Str = "Asset"
			v2 = p2
		end
		v1.reportTryOnButtonClicked(Str, v2)
		p6:dispatch(SetTryingOnInfoModule(p1, p2, p3))
		p6:dispatch(SendCounterModule(ConstantsModule.Counters.TryOnButtonClicked))
	end)
end