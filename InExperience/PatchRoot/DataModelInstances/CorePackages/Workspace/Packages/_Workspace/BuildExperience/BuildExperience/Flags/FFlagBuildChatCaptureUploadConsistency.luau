local BuildExperience = script:FindFirstAncestor("BuildExperience")

return game:DefineFastFlag("BuildChatCaptureUploadConsistency", false) and require(BuildExperience.Flags.FFlagBuildChatAttachPhotos)