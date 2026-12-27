local BuildExperience = script:FindFirstAncestor("BuildExperience")

return game:DefineFastFlag("BuildChatCapturesMaxImagesMessage", false) and require(BuildExperience.Flags.FFlagBuildChatAttachmentMenu)