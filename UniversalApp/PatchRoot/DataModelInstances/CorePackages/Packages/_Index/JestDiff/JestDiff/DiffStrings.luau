local Parent = script.Parent
local Parent1 = Parent.Parent
local _ = require(Parent1.LuauPolyfill)
local DiffSequencesModule = require(Parent1.DiffSequences)
local CleanupSemanticModule = require(Parent.CleanupSemantic)
local DIFFDELETE = CleanupSemanticModule.DIFF_DELETE
local DIFFEQUAL = CleanupSemanticModule.DIFF_EQUAL
local DIFFINSERT = CleanupSemanticModule.DIFF_INSERT
local Diff = CleanupSemanticModule.Diff

return function(Text: string, Text1: string)
	-- upvalues: Diff (copy), DIFFDELETE (copy), DIFFINSERT (copy), DIFFEQUAL (copy), DiffSequencesModule (copy)
	local Count = 0
	local Count1 = 0
	local List = {}
	DiffSequencesModule(#Text, #Text1, function(p1: number, p2: number): boolean
		-- upvalues: Text (copy), Text1 (copy)
		return Text:sub(p1 + 1, p1 + 1) == Text1:sub(p2 + 1, p2 + 1)
	end, function(p1: number, Count2: number, Count3: number)
		-- upvalues: Count (ref), List (copy), Diff (upval), DIFFDELETE (upval), Text (copy), Count1 (ref), DIFFINSERT (upval), Text1 (copy), DIFFEQUAL (upval)
		if Count ~= Count2 then
			table.insert(List, Diff.new(DIFFDELETE, Text:sub(Count + 1, Count2)))
		end
		if Count1 ~= Count3 then
			table.insert(List, Diff.new(DIFFINSERT, Text1:sub(Count1 + 1, Count3)))
		end
		Count = Count2 + p1
		Count1 = Count3 + p1
		table.insert(List, Diff.new(DIFFEQUAL, Text1:sub(Count3 + 1, Count1)))
	end)
	
	if Count ~= #Text then
		table.insert(List, Diff.new(DIFFDELETE, Text:sub(Count + 1)))
	end
	if Count1 ~= #Text1 then
		table.insert(List, Diff.new(DIFFINSERT, Text1:sub(Count1 + 1)))
	end
	return List
end