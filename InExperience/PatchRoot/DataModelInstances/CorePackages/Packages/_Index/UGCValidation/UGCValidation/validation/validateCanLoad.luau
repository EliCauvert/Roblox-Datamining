-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent
local AnalyticsModule = require(Parent.Analytics)
local _ = require(Parent.util.Types)

return function(AssetId, p1)
	-- upvalues: UGCValidationService (copy), AnalyticsModule (copy)
	local Success, Result = pcall(function()
		-- upvalues: UGCValidationService (upval), AssetId (copy)
		return UGCValidationService:CanLoadAsset(AssetId)
	end)
	
	if Success and Result then
		return true
	else
		AnalyticsModule.reportFailure(AnalyticsModule.ErrorType.validateCanLoad, nil, p1)
		
		return false, { "Asset could not be loaded" }
	end
end