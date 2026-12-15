local BuildExperience = script:FindFirstAncestor("BuildExperience")

return game:DefineFastFlag("BuildChatAttachTextFiles2", false) and (require(BuildExperience.Flags.FFlagBuildChatAttachmentMenu) and require(BuildExperience.Flags.FFlagBuildChatPasteAsAttachment))