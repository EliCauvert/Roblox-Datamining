local BuildExperience = script:FindFirstAncestor("BuildExperience")

return game:DefineFastFlag("BuildChatPasteDetectedTelemetry", false) and require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)