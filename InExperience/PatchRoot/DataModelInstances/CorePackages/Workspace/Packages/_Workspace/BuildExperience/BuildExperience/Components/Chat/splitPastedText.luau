local BuildExperience = script:FindFirstAncestor("BuildExperience")
local FIntBuildChatPasteAttachmentMinCharactersModule = require(BuildExperience.Flags.FIntBuildChatPasteAttachmentMinCharacters)
local FIntBuildChatPasteAttachmentMaxUtf16CodeUnitsModule = require(BuildExperience.Flags.FIntBuildChatPasteAttachmentMaxUtf16CodeUnits)
local GetUtf16LengthModule = require(BuildExperience.utils.getUtf16Length)

local function getByteOffsetFromUtf16(p1, Total)
	local Total1 = 1
	
	for i, value in utf8.codes(p1) do
		if Total1 == Total then
			return i
		end
		Total1 += if value > 65535 then 2 else 1
	end
	return if Total1 == Total then #p1 + 1 else nil
end

return function(p2, Text: string, Total: number)
	-- upvalues: FIntBuildChatPasteAttachmentMinCharactersModule (copy), getByteOffsetFromUtf16 (copy), GetUtf16LengthModule (copy), FIntBuildChatPasteAttachmentMaxUtf16CodeUnitsModule (copy)
	local v1 = #Text - #p2
	
	if v1 < FIntBuildChatPasteAttachmentMinCharactersModule or Total < 1 then
		return nil
	end
	local function _(p3: number)
		-- upvalues: Text (copy), v1 (copy), p2 (copy)
		return if p3 >= 1 and string.sub(Text, 1, p3 - 1) .. string.sub(Text, p3 + v1) == p2 then p3 else nil
	end
	
	local _ = function(StartIndex: number): string
		-- upvalues: Text (copy), v1 (copy)
		return (string.sub(Text, StartIndex, StartIndex + v1 - 1))
	end
	
	local ByteOffsetFromUtf = getByteOffsetFromUtf16(Text, Total) or 0
	local StartIndex1 = if ByteOffsetFromUtf >= 1 and string.sub(Text, 1, ByteOffsetFromUtf - 1) .. string.sub(Text, ByteOffsetFromUtf + v1) == p2 then ByteOffsetFromUtf else nil
	local TotalDelta = Total - v1
	local StartIndex = (if TotalDelta >= 1 and string.sub(Text, 1, TotalDelta - 1) .. string.sub(Text, TotalDelta + v1) == p2 then TotalDelta else nil) or StartIndex1
	
	if StartIndex == nil then
		return nil
	end
	local Segment = string.sub(Text, StartIndex, StartIndex + v1 - 1)
	
	if StartIndex1 == nil or string.sub(Text, StartIndex1, StartIndex1 + v1 - 1) == Segment then
		local Length = utf8.len(Segment)
		
		return if Length == nil or Length < FIntBuildChatPasteAttachmentMinCharactersModule or FIntBuildChatPasteAttachmentMaxUtf16CodeUnitsModule < GetUtf16LengthModule(Segment) then nil else { pastedText = Segment, cursorPosition = StartIndex }
	else
		return nil
	end
end