-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local UseLocalizationFunction = require(BuildExperience.Parent.Localization).Hooks.useLocalization
local FormatFileSizeModule = require(BuildExperience.utils.formatFileSize)

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), FormatFileSizeModule (copy)
	return UseLocalizationFunction({ size = FormatFileSizeModule(p1) }).size
end