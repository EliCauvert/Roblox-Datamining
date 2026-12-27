local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent

return game:DefineFastFlag("BuildChatAttachmentsInComposer", false) and (require(BuildExperience.Flags.FFlagBuildExperienceUseCommonTextArea) and require(Parent.SharedFlags).FFlagComposerHeader)