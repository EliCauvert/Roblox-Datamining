-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Parent = script.Parent.Parent
local ThunkModule = require(Parent.Thunk)
local AnalyticsModule = require(Parent.Services.Analytics)
local UtilityFunctionsModule = require(Parent.UtilityFunctions)
local SendCounterModule = require(Parent.Thunks.SendCounter)
local ConstantsModule = require(Parent.Constants)
local List = { AnalyticsModule }

return function(p1)
	-- upvalues: ThunkModule (copy), List (copy), AnalyticsModule (copy), UtilityFunctionsModule (copy), SendCounterModule (copy), ConstantsModule (copy)
	return ThunkModule.new(script.Name, List, function(p2, p3)
		-- upvalues: AnalyticsModule (upval), p1 (copy), UtilityFunctionsModule (upval), SendCounterModule (upval), ConstantsModule (upval)
		local v1 = p3[AnalyticsModule]
		local Str = nil
		local BundleId = nil
		
		if p1 and p1.parentBundleId ~= nil then
			Str = "Bundle"
			BundleId = UtilityFunctionsModule.getBundleId(p1)
		else
			Str = "Asset"
			BundleId = p1.assetId
		end
		v1.reportItemDetailPageOpened(Str, BundleId)
		p2:dispatch(SendCounterModule(ConstantsModule.Counters.ItemDetailPageOpened))
	end)
end