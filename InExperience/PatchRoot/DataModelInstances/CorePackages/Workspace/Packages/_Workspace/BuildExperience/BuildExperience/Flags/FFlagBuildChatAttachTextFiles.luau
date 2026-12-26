-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")

return game:DefineFastFlag("BuildChatAttachTextFiles2", false) and (require(BuildExperience.Flags.FFlagBuildChatAttachmentMenu) and require(BuildExperience.Flags.FFlagBuildChatPasteAsAttachment))