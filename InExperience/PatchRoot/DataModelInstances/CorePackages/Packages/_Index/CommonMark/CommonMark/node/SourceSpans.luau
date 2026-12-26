-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local SourceSpanModule = require(script:FindFirstAncestor("CommonMark").node.SourceSpan)
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	return (setmetatable({ _sourceSpans = nil }, Module))
end

function Module.empty()
	-- upvalues: Module (copy)
	return Module.new()
end

function Module.getSourceSpans(p1)
	return if p1._sourceSpans == nil then {} else p1._sourceSpans
end

function Module:addAllFrom(List)
	for _, Value in ipairs(List) do
		self:addAll(Value:getSourceSpans())
	end
end

function Module:addAll(Entry)
	-- upvalues: SourceSpanModule (copy)
	if #Entry == 0 then return end
	if self._sourceSpans == nil then
		self._sourceSpans = {}
	end
	local SourceSpans = self._sourceSpans
	
	if #SourceSpans == 0 then
		table.move(Entry, 1, #Entry, 1, SourceSpans)
		
		return
	end
	local A = #SourceSpans - 1
	local SourceSpan = SourceSpans[A + 1]
	local Entry1 = Entry[1]
	
	if SourceSpan:getInputIndex() + SourceSpan:getLength() == Entry1:getInputIndex() then
		SourceSpans[A + 1] = SourceSpanModule.of(SourceSpan:getLineIndex(), SourceSpan:getColumnIndex(), SourceSpan:getInputIndex(), SourceSpan:getLength() + Entry1:getLength())
		table.move(Entry, 2, #Entry, #SourceSpans + 1, SourceSpans)
	else
		table.move(Entry, 1, #Entry, #SourceSpans + 1, SourceSpans)
	end
end

return Module