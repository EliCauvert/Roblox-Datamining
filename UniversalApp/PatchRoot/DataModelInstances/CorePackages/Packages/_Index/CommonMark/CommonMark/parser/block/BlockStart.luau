-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local _ = require(script:FindFirstAncestor("CommonMark").parser.block.BlockParser)
local Module = {}
Module.__index = Module

function Module.none()
	return nil
end

function Module.of(...)
	-- upvalues: Module (copy)
	return (setmetatable({
		_newIndex = -1,
		_newColumn = -1,
		_replaceActiveBlockParser = false,
		_replaceParagraphLines = 0,
		_blockParsers = { ... }
	}, Module))
end

function Module.getBlockParsers(p1)
	return p1._blockParsers
end

function Module.getNewIndex(p1)
	return p1._newIndex
end

function Module.getNewColumn(p1)
	return p1._newColumn
end

function Module.isReplaceActiveBlockParser(p1)
	return p1._replaceActiveBlockParser
end

function Module.getReplaceParagraphLines(p1)
	return p1._replaceParagraphLines
end

function Module.atIndex(p1, _newIndex)
	p1._newIndex = _newIndex
	
	return p1
end

function Module.atColumn(p1, _newColumn)
	p1._newColumn = _newColumn
	
	return p1
end

function Module.replaceActiveBlockParser(p1)
	p1._replaceActiveBlockParser = true
	
	return p1
end

function Module.replaceParagraphLines(p1, _replaceParagraphLines: number)
	if not (_replaceParagraphLines >= 1) then
		error("Lines must be >= 1")
	end
	p1._replaceParagraphLines = _replaceParagraphLines
	
	return p1
end

return Module