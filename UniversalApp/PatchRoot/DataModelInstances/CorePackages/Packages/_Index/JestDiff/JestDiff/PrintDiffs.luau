local Parent = script.Parent
local Array = require(Parent.Parent.LuauPolyfill).Array
local CleanupSemanticModule = require(Parent.CleanupSemantic)
local DIFFEQUAL = CleanupSemanticModule.DIFF_EQUAL
local CleanupSemanticFunction = CleanupSemanticModule.cleanupSemantic
local DiffLinesModule = require(Parent.DiffLines)
local DiffLinesUnifiedFunction = DiffLinesModule.diffLinesUnified
local PrintDiffLinesFunction = DiffLinesModule.printDiffLines
local DiffStringsModule = require(Parent.DiffStrings)
local GetAlignedDiffsModule = require(Parent.GetAlignedDiffs)
local NormalizeDiffOptionsFunction = require(Parent.NormalizeDiffOptions).normalizeDiffOptions
local _ = require(Parent.types)
local Callback = nil

local function hasCommonDiff(p1, p2)
	-- upvalues: Array (copy), DIFFEQUAL (copy)
	if p2 then
		local CountP0 = #p1
		
		return Array.some(p1, function(Entry, Count): boolean
			-- upvalues: DIFFEQUAL (upval), CountP0 (copy)
			return Entry[1] == DIFFEQUAL and (Count ~= CountP0 or Entry[2] ~= "\n")
		end)
	else
		return Array.some(p1, function(Entry): boolean
			-- upvalues: DIFFEQUAL (upval)
			return Entry[1] == DIFFEQUAL
		end)
	end
end

local function diffStringsUnified(Text: string, Text1: string, p1)
	-- upvalues: Callback (ref), hasCommonDiff (copy), NormalizeDiffOptionsFunction (copy), GetAlignedDiffsModule (copy), PrintDiffLinesFunction (copy), DiffLinesUnifiedFunction (copy)
	if Text ~= Text1 and #Text ~= 0 and #Text1 ~= 0 then
		local v1: boolean = Text:find("\n") ~= nil or Text1:find("\n") ~= nil
		local CallbackResult = Callback(v1 and Text .. "\n" or Text, v1 and Text1 .. "\n" or Text1, true)
		
		if hasCommonDiff(CallbackResult, v1) then
			local NormalizeDiffOptionsResult = NormalizeDiffOptionsFunction(p1)
			
			return PrintDiffLinesFunction(GetAlignedDiffsModule(CallbackResult, NormalizeDiffOptionsResult.changeColor), NormalizeDiffOptionsResult)
		end
	end
	return DiffLinesUnifiedFunction(Text:split("\n"), Text1:split("\n"), p1)
end

Callback = function(p1, p2, p3)
	-- upvalues: DiffStringsModule (copy), CleanupSemanticFunction (copy)
	local DiffStringsModuleResult = DiffStringsModule(p1, p2)
	
	if p3 then
		CleanupSemanticFunction(DiffStringsModuleResult)
	end
	return DiffStringsModuleResult
end

return {
	diffStringsUnified = diffStringsUnified,
	diffStringsRaw = Callback
}