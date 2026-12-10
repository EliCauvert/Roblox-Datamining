local BuildExperience = script:FindFirstAncestor("BuildExperience")

return game:DefineFastFlag("BuildChatPromptAttachmentTelemetry", false) and require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)