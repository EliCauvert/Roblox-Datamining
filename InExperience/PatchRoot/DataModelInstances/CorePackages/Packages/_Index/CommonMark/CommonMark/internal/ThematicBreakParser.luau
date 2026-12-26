-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local CommonMark = script:FindFirstAncestor("CommonMark")
local AbstractBlockParserModule = require(CommonMark.parser.block.AbstractBlockParser)
local BlockContinueModule = require(CommonMark.parser.block.BlockContinue)
local _ = require(CommonMark.parser.block.BlockParserFactory)
local BlockStartModule = require(CommonMark.parser.block.BlockStart)
local _ = require(CommonMark.parser.block.MatchedBlockParser)
local NodesModule = require(CommonMark.node.Nodes)
local _ = require(CommonMark.parser.block.ParserState)
local ByteFunction = string.byte
local SubFunction = string.sub
local Meta = setmetatable({}, { __index = AbstractBlockParserModule })
Meta.__index = Meta

function Meta.new(Literal)
	-- upvalues: NodesModule (copy), Meta (copy)
	local ThematicBreakResult = NodesModule.ThematicBreak()
	ThematicBreakResult.literal = Literal
	
	return (setmetatable({ _block = ThematicBreakResult }, Meta))
end

function Meta:getBlock()
	return self._block
end

function Meta:tryContinue(_)
	-- upvalues: BlockContinueModule (copy)
	return BlockContinueModule.none()
end

local function isThematicBreak(Content, NextNonSpaceIndex): boolean
	-- upvalues: ByteFunction (copy)
	local Count = 0
	local Count1 = 0
	local Count2 = 0
	
	for i = NextNonSpaceIndex, #Content - 1 do
		local ByteResult = ByteFunction(Content, i + 1)
		
		if ByteResult == 45 then
			Count += 1
		elseif ByteResult == 95 then
			Count1 += 1
		elseif ByteResult == 42 then
			Count2 += 1
		elseif ByteResult ~= 32 and ByteResult ~= 9 then
			return false
		end
	end
	return Count >= 3 and Count1 == 0 and Count2 == 0 or (Count1 >= 3 and Count == 0 and Count2 == 0 or Count2 >= 3 and Count == 0 and Count1 == 0)
end

local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	return (setmetatable({}, Module))
end

function Module:tryStart(p1, _)
	-- upvalues: BlockStartModule (copy), isThematicBreak (copy), SubFunction (copy), Meta (copy)
	if p1:getIndent() >= 4 then
		return BlockStartModule.none()
	end
	local NextNonSpaceIndex = p1:getNextNonSpaceIndex()
	local Content = p1:getLine():getContent()
	
	if isThematicBreak(Content, NextNonSpaceIndex) then
		return BlockStartModule.of(Meta.new((SubFunction(Content, p1:getIndex() + 1, #Content)))):atIndex(#Content)
	else
		return BlockStartModule.none()
	end
end

Meta.Factory = Module

return Meta