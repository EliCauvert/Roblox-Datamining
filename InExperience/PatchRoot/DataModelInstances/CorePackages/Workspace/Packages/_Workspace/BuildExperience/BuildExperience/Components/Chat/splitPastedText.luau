local BuildExperience = script:FindFirstAncestor("BuildExperience")
local FIntBuildChatPasteAttachmentMinCharactersModule = require(BuildExperience.Flags.FIntBuildChatPasteAttachmentMinCharacters)
local FIntBuildChatPasteAttachmentMaxUtf16CodeUnitsModule = require(BuildExperience.Flags.FIntBuildChatPasteAttachmentMaxUtf16CodeUnits)
local GetUtf16LengthModule = require(BuildExperience.utils.getUtf16Length)

return function(p1, Text: string, StartIndex: number)
	-- upvalues: FIntBuildChatPasteAttachmentMinCharactersModule (copy), GetUtf16LengthModule (copy), FIntBuildChatPasteAttachmentMaxUtf16CodeUnitsModule (copy)
	local v1 = #Text - #p1
	local StartIndexDelta = StartIndex - v1
	
	if v1 < FIntBuildChatPasteAttachmentMinCharactersModule or StartIndexDelta < 1 then
		return nil
	elseif string.sub(Text, 1, StartIndexDelta - 1) .. string.sub(Text, StartIndex) == p1 then
		local Segment = string.sub(Text, StartIndexDelta, StartIndex - 1)
		local Length = utf8.len(Segment)
		
		return if Length == nil or Length < FIntBuildChatPasteAttachmentMinCharactersModule or FIntBuildChatPasteAttachmentMaxUtf16CodeUnitsModule < GetUtf16LengthModule(Segment) then nil else { pastedText = Segment, cursorPosition = StartIndexDelta }
	else
		return nil
	end
end