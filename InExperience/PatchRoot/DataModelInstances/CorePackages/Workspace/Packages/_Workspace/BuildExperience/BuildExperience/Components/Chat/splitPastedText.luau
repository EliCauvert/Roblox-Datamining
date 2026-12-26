-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local FIntBuildChatPasteAttachmentMinCharactersModule: number = require(BuildExperience.Flags.FIntBuildChatPasteAttachmentMinCharacters)
local FIntBuildChatPasteAttachmentMaxUtf16CodeUnitsModule = require(BuildExperience.Flags.FIntBuildChatPasteAttachmentMaxUtf16CodeUnits)
local FFlagBuildChatPasteDetectedTelemetryModule = require(BuildExperience.Flags.FFlagBuildChatPasteDetectedTelemetry)
local FIntBuildChatPasteDetectedMinCharactersModule: number = require(BuildExperience.Flags.FIntBuildChatPasteDetectedMinCharacters)
local GetPlatformModule = require(BuildExperience.utils.getPlatform)
local GetUtf16LengthModule = require(BuildExperience.utils.getUtf16Length)
local BuildChatPasteCursorUtf16Android = game:DefineFastFlag("BuildChatPasteCursorUtf16Android", false)
local BuildChatPasteCursorUtf16IOS = game:DefineFastFlag("BuildChatPasteCursorUtf16IOS", false)
local Smallest = if FFlagBuildChatPasteDetectedTelemetryModule then math.min(FIntBuildChatPasteDetectedMinCharactersModule, FIntBuildChatPasteAttachmentMinCharactersModule) else nil

local function getByteOffsetFromUtf16(p1, Total)
	local Total1 = 1
	
	for i, Value in utf8.codes(p1) do
		if Total1 == Total then
			return i
		end
		Total1 += if Value > 65535 then 2 else 1
	end
	return if Total1 == Total then #p1 + 1 else nil
end

local function countsCursorInUtf16() --[[ Line: 40 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: GetPlatformModule (copy), BuildChatPasteCursorUtf16Android (copy), BuildChatPasteCursorUtf16IOS (copy)
	local PlatformModule = GetPlatformModule()
	
	return PlatformModule == Enum.Platform.Android and BuildChatPasteCursorUtf16Android or PlatformModule == Enum.Platform.IOS and BuildChatPasteCursorUtf16IOS
end

local function getPasteAt(p2, Text: string, StartIndex: number)
	-- upvalues: FFlagBuildChatPasteDetectedTelemetryModule (copy), Smallest (copy), FIntBuildChatPasteAttachmentMinCharactersModule (copy), GetUtf16LengthModule (copy), FIntBuildChatPasteAttachmentMaxUtf16CodeUnitsModule (copy)
	local A = #Text - #p2
	
	if StartIndex < 1 or string.sub(Text, 1, StartIndex - 1) .. string.sub(Text, StartIndex + A) ~= p2 then
		return nil
	else
		local Segment = string.sub(Text, StartIndex, StartIndex + A - 1)
		local Length = utf8.len(Segment)
		
		return if Length == nil or not (if FFlagBuildChatPasteDetectedTelemetryModule then Smallest <= Length else FIntBuildChatPasteAttachmentMinCharactersModule <= Length and GetUtf16LengthModule(Segment) <= FIntBuildChatPasteAttachmentMaxUtf16CodeUnitsModule) then nil else { pastedText = Segment, cursorPosition = StartIndex }
	end
end

return function(p2, p3, Total: number)
	-- upvalues: FFlagBuildChatPasteDetectedTelemetryModule (copy), Smallest (copy), FIntBuildChatPasteAttachmentMinCharactersModule (copy), GetPlatformModule (copy), BuildChatPasteCursorUtf16Android (copy), BuildChatPasteCursorUtf16IOS (copy), getByteOffsetFromUtf16 (copy), getPasteAt (copy), countsCursorInUtf16 (copy)
	local A = #p3 - #p2
	
	if (if FFlagBuildChatPasteDetectedTelemetryModule then A < Smallest else A < FIntBuildChatPasteAttachmentMinCharactersModule) or Total < 1 then
		return nil
	end
	local CountsCursorInUtfResult = countsCursorInUtf16()
	local ByteOffsetFromUtf = if CountsCursorInUtfResult then getByteOffsetFromUtf16(p3, Total) else Total
	
	if ByteOffsetFromUtf == nil then
		return nil
	else
		local PasteAt = getPasteAt(p2, p3, ByteOffsetFromUtf - A)
		local PasteAt1 = getPasteAt(p2, p3, ByteOffsetFromUtf)
		
		return if PasteAt == nil or PasteAt1 == nil then PasteAt or PasteAt1 else nil
	end
end