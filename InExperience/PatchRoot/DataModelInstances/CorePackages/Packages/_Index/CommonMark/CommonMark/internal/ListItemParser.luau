-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local CommonMark = script:FindFirstAncestor("CommonMark")
local AbstractBlockParserModule = require(CommonMark.parser.block.AbstractBlockParser)
local BlockContinueModule = require(CommonMark.parser.block.BlockContinue)
local _ = require(CommonMark.node.Node)
local NodesModule = require(CommonMark.node.Nodes)
local _ = require(CommonMark.parser.block.ParserState)
local Meta = setmetatable({}, { __index = AbstractBlockParserModule })
Meta.__index = Meta

function Meta.new(MarkerIndent, ContentIndent)
	-- upvalues: NodesModule (copy), Meta (copy)
	local ListItemResult = NodesModule.ListItem()
	ListItemResult.markerIndent = MarkerIndent
	ListItemResult.contentIndent = ContentIndent
	
	return (setmetatable({
		_hadBlankLine = false,
		_block = ListItemResult,
		_contentIndent = ContentIndent
	}, Meta))
end

function Meta:isContainer(): boolean
	return true
end

function Meta:canContain(_): boolean
	if self._hadBlankLine then
		local Parent = self._block:getParent()
		
		if Parent ~= nil and (Parent.kind == "BulletList" or Parent.kind == "OrderedList") then
			Parent.tight = false
		end
	end
	return true
end

function Meta:getBlock()
	return self._block
end

function Meta:tryContinue(p1)
	-- upvalues: BlockContinueModule (copy)
	if not p1:isBlank() then
		local Indent = p1:getIndent()
		
		if self._contentIndent <= Indent then
			return BlockContinueModule.atColumn(p1:getColumn() + self._contentIndent)
		else
			return BlockContinueModule.none()
		end
	elseif self._block:getFirstChild() == nil then
		return BlockContinueModule.none()
	else
		local Block = p1:getActiveBlockParser():getBlock()
		self._hadBlankLine = Block.kind == "Paragraph" or Block.kind == "ListItem"
		
		return BlockContinueModule.atIndex(p1:getNextNonSpaceIndex())
	end
end

return Meta