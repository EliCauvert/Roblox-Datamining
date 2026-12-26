-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local NumberLocalization = require(BuildExperience.Parent.Localization).NumberLocalization
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)

return function(A: number)
	-- upvalues: LocalizationStringsModule (copy), NumberLocalization (copy)
	local Enabled = A >= 1048576
	
	return {
		if Enabled then LocalizationStringsModule.FILE_SIZE_MB else LocalizationStringsModule.FILE_SIZE_KB,
		number = NumberLocalization.localizeDecimal(A / (if Enabled then 1048576 else 1024), game:GetService("LocalizationService").RobloxLocaleId, 1)
	}
end