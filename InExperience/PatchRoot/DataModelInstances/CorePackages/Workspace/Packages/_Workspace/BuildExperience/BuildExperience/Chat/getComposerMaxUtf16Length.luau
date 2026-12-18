local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FFlagBuildExperienceUseBuildUIModule = require(BuildExperience.Flags.FFlagBuildExperienceUseBuildUI)

local function getComposerMaxUtf16Length(): number
	return if game:GetService("UserInputService"):GetPlatform() == Enum.Platform.Android then 5000 else 1e999
end

return if FFlagBuildExperienceUseBuildUIModule then require(Parent.BuildUI).ChatCore.getComposerMaxUtf16Length else getComposerMaxUtf16Length