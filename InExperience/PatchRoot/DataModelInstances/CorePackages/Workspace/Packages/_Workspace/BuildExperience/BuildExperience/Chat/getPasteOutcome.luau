-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local FIntBuildChatPasteAttachmentMinCharactersModule = require(BuildExperience.Flags.FIntBuildChatPasteAttachmentMinCharacters)
local FIntBuildChatPasteAttachmentMaxUtf16CodeUnitsModule = require(BuildExperience.Flags.FIntBuildChatPasteAttachmentMaxUtf16CodeUnits)
local GetUtf16LengthModule = require(BuildExperience.utils.getUtf16Length)

return function(Text): string
	-- upvalues: FIntBuildChatPasteAttachmentMinCharactersModule (copy), GetUtf16LengthModule (copy), FIntBuildChatPasteAttachmentMaxUtf16CodeUnitsModule (copy)
	return if assert(utf8.len(Text), "Pasted text must be valid UTF-8") < FIntBuildChatPasteAttachmentMinCharactersModule then "UnderThreshold" elseif FIntBuildChatPasteAttachmentMaxUtf16CodeUnitsModule < GetUtf16LengthModule(Text) then "OverThreshold" else "WithinThreshold"
end