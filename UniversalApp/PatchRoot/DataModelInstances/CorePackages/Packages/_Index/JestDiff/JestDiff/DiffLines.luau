local Parent = script.Parent
local Parent1 = Parent.Parent
local _ = require(Parent1.LuauPolyfill)
local DiffSequencesModule = require(Parent1.DiffSequences)
local CleanupSemanticModule = require(Parent.CleanupSemantic)
local DIFFDELETE = CleanupSemanticModule.DIFF_DELETE
local DIFFEQUAL = CleanupSemanticModule.DIFF_EQUAL
local DIFFINSERT = CleanupSemanticModule.DIFF_INSERT
local Diff = CleanupSemanticModule.Diff
local JoinAlignedDiffsExpandFunction = require(Parent.JoinAlignedDiffs).joinAlignedDiffsExpand
local JoinAlignedDiffsNoExpandFunction = require(Parent.JoinAlignedDiffs).joinAlignedDiffsNoExpand
local NormalizeDiffOptionsFunction = require(Parent.NormalizeDiffOptions).normalizeDiffOptions
local _ = require(Parent.types)
local Callback = nil

local function _(Entry): boolean
	return #Entry == 1 and #Entry[1] == 0
end

local function countChanges(List)
	-- upvalues: DIFFDELETE (copy), DIFFINSERT (copy)
	local Count = 0
	local Count1 = 0
	
	for _, value in ipairs(List) do
		local DIFFDELETE1 = value[1]
		
		if DIFFDELETE1 == DIFFDELETE then
			Count += 1
		elseif DIFFDELETE1 == DIFFINSERT then
			Count1 += 1
		end
	end
	return { a = Count, b = Count1 }
end

local function printAnnotation(p1, p2): string
	local AAnnotation = p1.aAnnotation
	local AColorFunction = p1.aColor
	local AIndicator = p1.aIndicator
	local BAnnotation = p1.bAnnotation
	local BColorFunction = p1.bColor
	local BIndicator = p1.bIndicator
	local IncludeChangeCounts = p1.includeChangeCounts
	
	if p1.omitAnnotationLines then
		return ""
	end
	local v1 = ""
	local v2 = ""
	
	if IncludeChangeCounts then
		local Text = tostring(p2.a)
		local Text1 = tostring(p2.b)
		local v3 = #BAnnotation - #AAnnotation
		local Repeated = string.rep(" ", (math.max(0, v3)))
		local Repeated1 = string.rep(" ", (math.max(0, -v3)))
		local v4 = #Text1 - #Text
		v1 = Repeated .. "  " .. AIndicator .. " " .. string.rep(" ", (math.max(0, v4))) .. Text
		v2 = Repeated1 .. "  " .. BIndicator .. " " .. string.rep(" ", (math.max(0, -v4))) .. Text1
	end
	return AColorFunction(AIndicator .. " " .. AAnnotation .. v1) .. "\n" .. BColorFunction(BIndicator .. " " .. BAnnotation .. v2) .. "\n\n"
end

local function printDiffLines(p1, p2): string
	-- upvalues: printAnnotation (copy), countChanges (copy), JoinAlignedDiffsExpandFunction (copy), JoinAlignedDiffsNoExpandFunction (copy)
	return if p2.expand then printAnnotation(p2, (countChanges(p1))) .. JoinAlignedDiffsExpandFunction(p1, p2) else printAnnotation(p2, (countChanges(p1))) .. JoinAlignedDiffsNoExpandFunction(p1, p2)
end

local function diffLinesUnified(Entry, Entry1, p1)
	-- upvalues: printDiffLines (copy), Callback (ref), NormalizeDiffOptionsFunction (copy)
	if #Entry == 1 and #Entry[1] == 0 then
		Entry = {}
	end
	if #Entry1 == 1 and #Entry1[1] == 0 then
		Entry1 = {}
	end
	return (printDiffLines(Callback(Entry, Entry1), NormalizeDiffOptionsFunction(p1)))
end

local function diffLinesUnified2(Entry, Entry1, Entry2, Entry3, p1)
	-- upvalues: diffLinesUnified (copy), Callback (ref), DIFFDELETE (copy), DIFFINSERT (copy), printDiffLines (copy), NormalizeDiffOptionsFunction (copy)
	if #Entry == 1 and #Entry[1] == 0 and (#Entry2 == 1 and #Entry2[1] == 0) then
		Entry = {}
		Entry2 = {}
	end
	if #Entry1 == 1 and #Entry1[1] == 0 and (#Entry3 == 1 and #Entry3[1] == 0) then
		Entry1 = {}
		Entry3 = {}
	end
	if #Entry ~= #Entry2 or #Entry1 ~= #Entry3 then
		return (diffLinesUnified(Entry, Entry1, p1))
	end
	local CallbackResult = Callback(Entry2, Entry3)
	local Count = 0
	local Count1 = 0
	
	for _, value in ipairs(CallbackResult) do
		local DIFFDELETE1 = value[1]
		
		if DIFFDELETE1 == DIFFDELETE then
			value[2] = Entry[Count + 1]
			Count += 1
		elseif DIFFDELETE1 == DIFFINSERT then
			value[2] = Entry1[Count1 + 1]
			Count1 += 1
		else
			value[2] = Entry1[Count1 + 1]
			Count += 1
			Count1 += 1
		end
	end
	return (printDiffLines(CallbackResult, NormalizeDiffOptionsFunction(p1)))
end

Callback = function(p2, p3)
	-- upvalues: Diff (copy), DIFFDELETE (copy), DIFFINSERT (copy), DIFFEQUAL (copy), DiffSequencesModule (copy)
	local CountP7 = #p2
	local CountP8 = #p3
	local List = {}
	local Count = 0
	local Count1 = 0
	DiffSequencesModule(CountP7, CountP8, function(p4: number, p5: number): boolean
		-- upvalues: p2 (copy), p3 (copy)
		return p2[p4 + 1] == p3[p5 + 1]
	end, function(p4: number, Count2, Count3)
		-- upvalues: Count (ref), List (copy), Diff (upval), DIFFDELETE (upval), p2 (copy), Count1 (ref), DIFFINSERT (upval), p3 (copy), DIFFEQUAL (upval)
		while Count ~= Count2 do
			table.insert(List, Diff.new(DIFFDELETE, p2[Count + 1]))
			Count += 1
		end
		while Count1 ~= Count3 do
			table.insert(List, Diff.new(DIFFINSERT, p3[Count1 + 1]))
			Count1 += 1
		end
		while p4 ~= 0 do
			table.insert(List, Diff.new(DIFFEQUAL, p3[Count1 + 1]))
			p4 -= 1
			Count += 1
			Count1 += 1
		end
	end)
	while Count ~= CountP7 do
		table.insert(List, Diff.new(DIFFDELETE, p2[Count + 1]))
		Count += 1
	end
	while Count1 ~= CountP8 do
		table.insert(List, Diff.new(DIFFINSERT, p3[Count1 + 1]))
		Count1 += 1
	end
	return List
end

return {
	printDiffLines = printDiffLines,
	diffLinesUnified = diffLinesUnified,
	diffLinesUnified2 = diffLinesUnified2,
	diffLinesRaw = Callback
}