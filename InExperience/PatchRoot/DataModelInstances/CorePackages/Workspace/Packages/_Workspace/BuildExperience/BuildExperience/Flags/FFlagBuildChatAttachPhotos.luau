local BuildExperience = script:FindFirstAncestor("BuildExperience")

return game:DefineFastFlag("BuildChatAttachPhotos", false) and (require(BuildExperience.Flags.FFlagBuildChatAttachmentMenu) and require(BuildExperience.Flags.FFlagBuildChatAttachmentsInComposer))