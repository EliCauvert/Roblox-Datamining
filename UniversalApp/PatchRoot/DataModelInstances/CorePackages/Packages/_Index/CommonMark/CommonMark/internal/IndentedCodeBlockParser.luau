-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local CommonMark = script:FindFirstAncestor("CommonMark")
local AbstractBlockParserModule = require(CommonMark.parser.block.AbstractBlockParser)
local BlockContinueModule = require(CommonMark.parser.block.BlockContinue)
local _ = require(CommonMark.parser.block.BlockParserFactory)
local BlockStartModule = require(CommonMark.parser.block.BlockStart)
local CharactersModule = require(CommonMark.text.Characters)
local _ = require(CommonMark.parser.block.MatchedBlockParser)
local _ = require(CommonMark.node.Node)
local NodesModule = require(CommonMark.node.Nodes)
local _ = require(CommonMark.parser.block.ParserState)
local ParsingModule = require(CommonMark.internal.util.Parsing)
local _ = require(CommonMark.parser.SourceLine)
local Meta = setmetatable({}, { __index = AbstractBlockParserModule })
Meta.__index = Meta

function Meta.new()
	-- upvalues: NodesModule (copy), Meta (copy)
	return (setmetatable({ _block = NodesModule.IndentedCodeBlock(), _lines = {} }, Meta))
end

function Meta:getBlock()
	return self._block
end

function Meta:tryContinue(p1)
	-- upvalues: ParsingModule (copy), BlockContinueModule (copy)
	local Indent = p1:getIndent()
	
	if ParsingModule.CODE_BLOCK_INDENT <= Indent then
		return BlockContinueModule.atColumn(p1:getColumn() + ParsingModule.CODE_BLOCK_INDENT)
	elseif p1:isBlank() then
		return BlockContinueModule.atIndex(p1:getNextNonSpaceIndex())
	else
		return BlockContinueModule.none()
	end
end

function Meta:addLine(p1)
	table.insert(self._lines, p1:getContent())
end

function Meta:closeBlock()
	-- upvalues: CharactersModule (copy)
	local Lines = self._lines
	local A = #Lines - 1
	while A >= 0 and CharactersModule.isBlank(Lines[A + 1]) do
		A -= 1
	end
	local List = {}
	local B = 0
	
	for i = 0, A do
		local C = B + 1
		List[C] = Lines[i + 1]
		B = C + 1
		List[B] = "\n"
	end
	self._block.literal = table.concat(List)
end

local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	return (setmetatable({}, Module))
end

function Module:tryStart(p1, _)
	-- upvalues: ParsingModule (copy), BlockStartModule (copy), Meta (copy)
	local Indent = p1:getIndent()
	
	if ParsingModule.CODE_BLOCK_INDENT <= Indent and not p1:isBlank() and p1:getActiveBlockParser():getBlock().kind ~= "Paragraph" then
		return BlockStartModule.of(Meta.new()):atColumn(p1:getColumn() + ParsingModule.CODE_BLOCK_INDENT)
	else
		return BlockStartModule.none()
	end
end

Meta.Factory = Module

return Meta