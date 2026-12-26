-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.8ms ]]

local function trimWhitespace(Text: string): string --[[ Line: 13 | Recovered 1 call inlined by the compiler ]]
	return (Text:gsub("^%s*(.-)%s*$", "%1"))
end

return function(p1)
	-- upvalues: trimWhitespace (copy)
	local IsLoading = p1.ttsState == "loading"
	local IsError = p1.ttsState == "error"
	local TrimWhitespaceResult = trimWhitespace(p1.text)
	local Length: number = utf8.len(TrimWhitespaceResult) or 0
	local IsNotTrimWhitespaceResultMatch = TrimWhitespaceResult ~= p1.lastGeneratedText
	local NoIsNotTrimWhitespaceResultMatch: boolean = IsError and (p1.errorReason == "moderated" and not IsNotTrimWhitespaceResultMatch)
	local NoIsNotTrimWhitespaceResultMatch1: boolean = IsError and (p1.errorReason == "tooManyDigits" and not IsNotTrimWhitespaceResultMatch)
	local Length1: number = utf8.len(p1.text) or 0
	local IsMaxCharsBelow = p1.maxChars < Length1
	local HasGenerated = p1.hasGenerated or p1.lastSavedText ~= ""
	local IsNotTrimWhitespaceResultMatch1: boolean = Length == 0 and (HasGenerated and IsNotTrimWhitespaceResultMatch)
	local HasW = TrimWhitespaceResult:match("%w") ~= nil
	local HasW1: boolean = Length > 0 and (not IsMaxCharsBelow and HasW)
	local NoNoIsNotTrimWhitespaceResultMatch1: boolean = IsError and (not NoIsNotTrimWhitespaceResultMatch and not NoIsNotTrimWhitespaceResultMatch1)
	local NoIsLoading: boolean = if IsNotTrimWhitespaceResultMatch1 then if IsNotTrimWhitespaceResultMatch then not IsLoading else NoNoIsNotTrimWhitespaceResultMatch1 and not IsLoading else HasW1 and (if IsNotTrimWhitespaceResultMatch then not IsLoading else NoNoIsNotTrimWhitespaceResultMatch1 and not IsLoading)
	local IsNotLastGeneratedTextMatch = p1.lastGeneratedText ~= p1.lastSavedText
	local Enabled: boolean = p1.hasGenerated and (p1.startTime or 0) ~= (p1.lastSavedStartTime or 0)
	local Enabled1: boolean = p1.hasGenerated and (p1.voiceId or 0) ~= (p1.lastSavedVoiceId or 0)
	
	return {
		isGenerating = IsLoading,
		isError = IsError,
		charCount = Length1,
		isOverLimit = IsMaxCharsBelow,
		canGenerate = NoIsLoading,
		isModerated = NoIsNotTrimWhitespaceResultMatch,
		isTooManyDigits = NoIsNotTrimWhitespaceResultMatch1,
		showSave = (p1.hasGenerated or p1.hasCleared) and (if IsNotLastGeneratedTextMatch or Enabled then not IsNotTrimWhitespaceResultMatch and (not IsLoading and not IsError) else Enabled1 and (not IsNotTrimWhitespaceResultMatch and (not IsLoading and not IsError)))
	}
end