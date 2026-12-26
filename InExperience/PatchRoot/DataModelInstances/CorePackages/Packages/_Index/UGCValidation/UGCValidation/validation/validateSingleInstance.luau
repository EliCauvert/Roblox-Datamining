-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script.Parent.Parent
local AnalyticsModule = require(Parent.Analytics)
local _ = require(Parent.util.Types)

return function(p1, p2)
	-- upvalues: AnalyticsModule (copy)
	local AssetTypeEnum = p2.assetTypeEnum
	
	if #p1 == 0 then
		AnalyticsModule.reportFailure(AnalyticsModule.ErrorType.validateSingleInstance_ZeroInstances, nil, p2)
		
		return false, {
			string.format("Failed to find an instance of the asset type '%s'. Make sure one exists and try again.", AssetTypeEnum.Name)
		}
	elseif #p1 > 1 then
		AnalyticsModule.reportFailure(AnalyticsModule.ErrorType.validateSingleInstance_MultipleInstances, nil, p2)
		
		return false, {
			string.format("Selected more than one instance of type '%s'. Please, select a single instance of this type and try again.", AssetTypeEnum.Name)
		}
	else
		return true
	end
end