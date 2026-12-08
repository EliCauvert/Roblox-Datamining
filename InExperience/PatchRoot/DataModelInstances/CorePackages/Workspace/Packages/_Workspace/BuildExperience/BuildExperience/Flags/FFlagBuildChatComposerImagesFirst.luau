local BuildExperience = script:FindFirstAncestor("BuildExperience")

return game:DefineFastFlag("BuildChatComposerImagesFirst", false) and require(BuildExperience.Flags.FFlagBuildChatCompactMessageAttachments)