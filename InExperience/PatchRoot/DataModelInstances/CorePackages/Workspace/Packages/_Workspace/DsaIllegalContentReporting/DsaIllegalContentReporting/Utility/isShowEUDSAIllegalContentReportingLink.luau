-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local DsaIllegalContentReporting = script:FindFirstAncestor("DsaIllegalContentReporting")
local Parent = DsaIllegalContentReporting.Parent
local ConstantsModule = require(DsaIllegalContentReporting.Utility.Constants)
local SharedFlagsModule = require(Parent.SharedFlags)
local IsInDSAFeaturesOverrideListModule = require(DsaIllegalContentReporting.Utility.isInDSAFeaturesOverrideList)
local GetFFlagDSAIllegalContentReportingFunction = SharedFlagsModule.GetFFlagDSAIllegalContentReporting
local LocalizationService = game:GetService("LocalizationService")
local Players = game:GetService("Players")
local Flag = false

if GetFFlagDSAIllegalContentReportingFunction() then
	task.spawn(function()
		-- upvalues: Players (copy), LocalizationService (copy), ConstantsModule (copy), Flag (ref)
		local LocalPlayer = Players.LocalPlayer
		while not LocalPlayer do
			Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
			LocalPlayer = Players.LocalPlayer
		end
		local Success, Result = pcall(LocalizationService.GetCountryRegionForPlayerAsync, LocalizationService, LocalPlayer)
		
		if not Success then return end
		for _, EligibleCountryRegionCode in ipairs(ConstantsModule.ELIGIBLE_COUNTRY_REGION_CODES) do
			if Result == EligibleCountryRegionCode then
				Flag = true
				break
			end
		end
	end)
end
function isShowEUDSAIllegalContentReportingLink()
	-- upvalues: IsInDSAFeaturesOverrideListModule (copy), GetFFlagDSAIllegalContentReportingFunction (copy), Flag (ref)
	return if IsInDSAFeaturesOverrideListModule() then true else GetFFlagDSAIllegalContentReportingFunction() and Flag
end

return isShowEUDSAIllegalContentReportingLink