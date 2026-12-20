local Parent = script.Parent
local Array = require(Parent.Parent.LuauPolyfill).Array
local CleanupSemanticModule = require(Parent.CleanupSemantic)
local DIFFDELETE = CleanupSemanticModule.DIFF_DELETE
local DIFFEQUAL = CleanupSemanticModule.DIFF_EQUAL
local DIFFINSERT = CleanupSemanticModule.DIFF_INSERT
local Diff = CleanupSemanticModule.Diff
local _ = require(Parent.types)

local function concatenateRelevantDiffs(Op, Line, Callback)
	-- upvalues: Array (copy), DIFFEQUAL (copy)
	return Array.reduce(Line, function(Text, Entry): string
		-- upvalues: DIFFEQUAL (upval), Op (copy), Callback (copy)
		return if Entry[1] == DIFFEQUAL then Text .. Entry[2] elseif Entry[1] == Op and #Entry[2] ~= 0 then Text .. Callback(Entry[2]) else Text .. ""
	end, "")
end

local Module = {}
Module.__index = Module

function Module.new(Op, ChangeColor)
	-- upvalues: Module (copy)
	local self = setmetatable({}, Module)
	self.op = Op
	self.line = {}
	self.lines = {}
	self.changeColor = ChangeColor
	
	return self
end

function Module:pushSubstring(p1)
	-- upvalues: Diff (copy)
	self:pushDiff(Diff.new(self.op, p1))
end

function Module:pushLine()
	-- upvalues: Diff (copy), concatenateRelevantDiffs (copy)
	table.insert(self.lines, if #self.line == 1 then if self.line[1][1] == self.op then self.line[1] else Diff.new(self.op, self.line[1][2]) else Diff.new(self.op, concatenateRelevantDiffs(self.op, self.line, self.changeColor)))
	self.line = {}
end

function Module:isLineEmpty(): boolean
	return #self.line == 0
end

function Module:pushDiff(NewResult)
	table.insert(self.line, NewResult)
end

function Module:align(Entry)
	local Entry1: string = Entry[2]
	
	if not Entry1:match("\n") then
		self:pushDiff(Entry)
		
		return
	end
	local v1 = Entry1:split("\n")
	local CountV13 = #v1
	
	for i, value in ipairs(v1) do
		if i < CountV13 then
			self:pushSubstring(value)
			self:pushLine()
		elseif #value ~= 0 then
			self:pushSubstring(value)
		end
	end
end

function Module:moveLinesTo(List)
	if not self:isLineEmpty() then
		self:pushLine()
	end
	for _, line in ipairs(self.lines) do
		table.insert(List, line)
	end
	self.lines = {}
end

local Module1 = {}
Module1.__index = Module1

function Module1.new(DeleteBuffer, InsertBuffer)
	-- upvalues: Module1 (copy)
	local config = {
		deleteBuffer = DeleteBuffer,
		insertBuffer = InsertBuffer,
		lines = {}
	}
	setmetatable(config, Module1)
	
	return config
end

function Module1:pushDiffCommonLine(NewResult)
	table.insert(self.lines, NewResult)
end

function Module1:pushDiffChangeLines(Entry)
	local v2 = #Entry[2] == 0
	
	if not v2 or self.deleteBuffer:isLineEmpty() then
		self.deleteBuffer:pushDiff(Entry)
	end
	if not v2 or self.insertBuffer:isLineEmpty() then
		self.insertBuffer:pushDiff(Entry)
	end
end

function Module1:flushChangeLines()
	self.deleteBuffer:moveLinesTo(self.lines)
	self.insertBuffer:moveLinesTo(self.lines)
end

function Module1:align(Entry)
	-- upvalues: Diff (copy)
	local Entry1 = Entry[1]
	local Entry2: string = Entry[2]
	
	if not Entry2:match("\n") then
		self:pushDiffChangeLines(Entry)
		
		return
	end
	local v2 = Entry2:split("\n")
	local CountV19 = #v2
	
	for i, value in ipairs(v2) do
		if i == 1 then
			local NewDiff = Diff.new(Entry1, value)
			
			if self.deleteBuffer:isLineEmpty() and self.insertBuffer:isLineEmpty() then
				self:flushChangeLines()
				self:pushDiffCommonLine(NewDiff)
			else
				self:pushDiffChangeLines(NewDiff)
				self:flushChangeLines()
			end
		elseif i < CountV19 then
			self:pushDiffCommonLine(Diff.new(Entry1, value))
		elseif #value ~= 0 then
			self:pushDiffChangeLines(Diff.new(Entry1, value))
		end
	end
end

function Module1:getLines()
	self:flushChangeLines()
	
	return self.lines
end

return function(List, ChangeColor)
	-- upvalues: Module (copy), DIFFDELETE (copy), DIFFINSERT (copy), Module1 (copy)
	local NewModule = Module.new(DIFFDELETE, ChangeColor)
	local NewModule1 = Module.new(DIFFINSERT, ChangeColor)
	local NewModule2 = Module1.new(NewModule, NewModule1)
	
	for _, value in ipairs(List) do
		local DIFFDELETE1 = value[1]
		
		if DIFFDELETE1 == DIFFDELETE then
			NewModule:align(value)
		elseif DIFFDELETE1 == DIFFINSERT then
			NewModule1:align(value)
		else
			NewModule2:align(value)
		end
	end
	return NewModule2:getLines()
end