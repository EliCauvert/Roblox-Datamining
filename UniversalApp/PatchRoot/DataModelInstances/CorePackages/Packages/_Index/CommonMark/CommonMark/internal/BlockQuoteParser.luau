-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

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
local ByteFunction = string.byte
local Meta = setmetatable({}, { __index = AbstractBlockParserModule })
Meta.__index = Meta

function Meta.new()
	-- upvalues: NodesModule (copy), Meta (copy)
	return (setmetatable({ _block = NodesModule.BlockQuote() }, Meta))
end

local function isMarker(p1, p2: number): boolean
	-- upvalues: ParsingModule (copy), ByteFunction (copy)
	local Content = p1:getLine():getContent()
	
	return p1:getIndent() < ParsingModule.CODE_BLOCK_INDENT and p2 < #Content and ByteFunction(Content, p2 + 1) == 62
end

function Meta:isContainer(): boolean
	return true
end

function Meta:canContain(_): boolean
	return true
end

function Meta:getBlock()
	return self._block
end

function Meta:tryContinue(p1)
	-- upvalues: ParsingModule (copy), ByteFunction (copy), CharactersModule (copy), BlockContinueModule (copy)
	local NextNonSpaceIndex: number = p1:getNextNonSpaceIndex()
	local Content = p1:getLine():getContent()
	
	if p1:getIndent() < ParsingModule.CODE_BLOCK_INDENT and (NextNonSpaceIndex < #Content and ByteFunction(Content, NextNonSpaceIndex + 1) == 62) then
		local NewColumn = p1:getColumn() + p1:getIndent() + 1
		
		if CharactersModule.isSpaceOrTab(p1:getLine():getContent(), NextNonSpaceIndex + 1) then
			NewColumn += 1
		end
		return BlockContinueModule.atColumn(NewColumn)
	else
		return BlockContinueModule.none()
	end
end

local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	return (setmetatable({}, Module))
end

function Module:tryStart(p1, _)
	-- upvalues: ParsingModule (copy), ByteFunction (copy), CharactersModule (copy), BlockStartModule (copy), Meta (copy)
	local NextNonSpaceIndex: number = p1:getNextNonSpaceIndex()
	local Content = p1:getLine():getContent()
	
	if p1:getIndent() < ParsingModule.CODE_BLOCK_INDENT and (NextNonSpaceIndex < #Content and ByteFunction(Content, NextNonSpaceIndex + 1) == 62) then
		local NewColumn = p1:getColumn() + p1:getIndent() + 1
		
		if CharactersModule.isSpaceOrTab(p1:getLine():getContent(), NextNonSpaceIndex + 1) then
			NewColumn += 1
		end
		return BlockStartModule.of(Meta.new()):atColumn(NewColumn)
	else
		return BlockStartModule.none()
	end
end

Meta.Factory = Module

return Meta