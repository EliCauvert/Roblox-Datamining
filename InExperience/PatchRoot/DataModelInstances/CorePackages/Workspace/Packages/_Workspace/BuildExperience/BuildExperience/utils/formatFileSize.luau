local BuildExperience = script:FindFirstAncestor("BuildExperience")
local NumberLocalization = require(BuildExperience.Parent.Localization).NumberLocalization
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)

return function(p1: number)
	-- upvalues: LocalizationStringsModule (copy), NumberLocalization (copy)
	local v1 = p1 >= 1048576
	
	return {
		if v1 then LocalizationStringsModule.FILE_SIZE_MB else LocalizationStringsModule.FILE_SIZE_KB,
		number = NumberLocalization.localizeDecimal(p1 / (if v1 then 1048576 else 1024), game:GetService("LocalizationService").RobloxLocaleId, 1)
	}
end