local BuildExperience = script:FindFirstAncestor("BuildExperience")

return game:DefineFastFlag("BuildChatPickMacPhotosFromFiles", false) and require(BuildExperience.Flags.FFlagBuildChatAttachPhotos)