local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local Parent = ExperienceStoreServerDrivenUi.Parent
local _ = require(Parent.SduiCoreSystem)
local FFlagLuaAppLogOmnisearchGameItemsExposureModule = require(ExperienceStoreServerDrivenUi.Flags.FFlagLuaAppLogOmnisearchGameItemsExposure)
local FStringOmnisearchGameItemsIXPLayersCommaSeparatedModule = require(ExperienceStoreServerDrivenUi.Flags.FStringOmnisearchGameItemsIXPLayersCommaSeparated)
local Flag = false

return function(_, p1, _, _, _)
	-- upvalues: FFlagLuaAppLogOmnisearchGameItemsExposureModule (copy), Flag (ref), Parent (copy), FStringOmnisearchGameItemsIXPLayersCommaSeparatedModule (copy)
	if not FFlagLuaAppLogOmnisearchGameItemsExposureModule or Flag or #p1 == 0 then return end
	Flag = true
	local IXPServiceWrapper = require(Parent.IxpServiceWrapper).IXPServiceWrapper
	
	for _, value in string.split(FStringOmnisearchGameItemsIXPLayersCommaSeparatedModule, ",") do
		local Match: string? = string.match(value, "^%s*(.-)%s*$")
		
		if Match ~= nil and Match ~= "" then
			IXPServiceWrapper:LogUserLayerExposure(Match)
		end
	end
end