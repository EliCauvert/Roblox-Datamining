local BuildExperience = script:FindFirstAncestor("BuildExperience")
local UseLocalizationFunction = require(BuildExperience.Parent.Localization).Hooks.useLocalization
local FormatFileSizeModule = require(BuildExperience.utils.formatFileSize)

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), FormatFileSizeModule (copy)
	return UseLocalizationFunction({ size = FormatFileSizeModule(p1) }).size
end