-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local CommonMark = script:FindFirstAncestor("CommonMark")
local _ = require(CommonMark.parser.SourceLine)
local _ = require(CommonMark.node.SourceSpan)
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	return (setmetatable({ _lines = {} }, Module))
end

function Module.empty()
	-- upvalues: Module (copy)
	return Module.new()
end

function Module.of(p1)
	-- upvalues: Module (copy)
	local NewModule = Module.new()
	NewModule:addLine(p1)
	
	return NewModule
end

function Module.ofList(p1)
	-- upvalues: Module (copy)
	local NewModule = Module.new()
	table.move(p1, 1, #p1, 1, NewModule._lines)
	
	return NewModule
end

function Module:addLine(p1)
	table.insert(self._lines, p1)
end

function Module:getLines()
	return self._lines
end

function Module:isEmpty(): boolean
	return #self._lines == 0
end

function Module:getContent(): string
	local Buffer = table.create(#self._lines)
	
	for i, Line in ipairs(self._lines) do
		Buffer[i] = Line:getContent()
	end
	return table.concat(Buffer, "\n")
end

function Module.getSourceSpans(p1)
	local SourceSpans = {}
	
	for _, Line in ipairs(p1._lines) do
		local SourceSpan = Line:getSourceSpan()
		
		if SourceSpan ~= nil then
			table.insert(SourceSpans, SourceSpan)
		end
	end
	return SourceSpans
end

return Module