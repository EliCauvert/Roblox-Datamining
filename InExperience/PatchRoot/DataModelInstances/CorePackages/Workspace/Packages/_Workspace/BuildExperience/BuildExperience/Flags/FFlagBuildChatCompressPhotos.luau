local BuildExperience = script:FindFirstAncestor("BuildExperience")

return game:DefineFastFlag("BuildChatCompressPhotos", false) and require(BuildExperience.Flags.FFlagBuildChatAttachPhotos)