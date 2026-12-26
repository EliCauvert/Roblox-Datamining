-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local CommonMark = script:FindFirstAncestor("CommonMark")
local AbstractBlockParserModule = require(CommonMark.parser.block.AbstractBlockParser)
local BlockContinueModule = require(CommonMark.parser.block.BlockContinue)
local _ = require(CommonMark.node.Node)
local NodesModule = require(CommonMark.node.Nodes)
local _ = require(CommonMark.parser.block.ParserState)
local Meta = setmetatable({}, { __index = AbstractBlockParserModule })
Meta.__index = Meta

function Meta.new()
	-- upvalues: NodesModule (copy), Meta (copy)
	return (setmetatable({ _document = NodesModule.Document() }, Meta))
end

function Meta:isContainer(): boolean
	return true
end

function Meta:canContain(_): boolean
	return true
end

function Meta:getBlock()
	return self._document
end

function Meta:tryContinue(p1)
	-- upvalues: BlockContinueModule (copy)
	return BlockContinueModule.atIndex(p1:getIndex())
end

return Meta