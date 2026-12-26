-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local CommonMark = script:FindFirstAncestor("CommonMark")
local AbstractBlockParserModule = require(CommonMark.parser.block.AbstractBlockParser)
local BlockContinueModule = require(CommonMark.parser.block.BlockContinue)
local DefinitionMapModule = require(CommonMark.node.DefinitionMap)
local _ = require(CommonMark.parser.InlineParser)
local LinkReferenceDefinitionParserModule = require(CommonMark.internal.LinkReferenceDefinitionParser)
local _ = require(CommonMark.node.Node)
local NodesModule = require(CommonMark.node.Nodes)
local _ = require(CommonMark.parser.block.ParserState)
local _ = require(CommonMark.parser.SourceLine)
local _ = require(CommonMark.parser.SourceLines)
local _ = require(CommonMark.node.SourceSpan)
local Meta = setmetatable({}, { __index = AbstractBlockParserModule })
Meta.__index = Meta

function Meta.new(p1)
	-- upvalues: NodesModule (copy), LinkReferenceDefinitionParserModule (copy), Meta (copy)
	return (setmetatable({
		_block = NodesModule.Paragraph(),
		_linkReferenceDefinitionParser = LinkReferenceDefinitionParserModule.new(p1)
	}, Meta))
end

function Meta:canHaveLazyContinuationLines(): boolean
	return true
end

function Meta:getBlock()
	return self._block
end

function Meta:tryContinue(p1)
	-- upvalues: BlockContinueModule (copy)
	if p1:isBlank() then
		return BlockContinueModule.none()
	else
		return BlockContinueModule.atIndex(p1:getIndex())
	end
end

function Meta:addLine(p1)
	self._linkReferenceDefinitionParser:parse(p1)
end

function Meta:addSourceSpan(p1)
	self._linkReferenceDefinitionParser:addSourceSpan(p1)
end

function Meta.getDefinitions(p1)
	-- upvalues: DefinitionMapModule (copy)
	local LinkReferenceDefinition = DefinitionMapModule.new("LinkReferenceDefinition")
	
	for _, Definition in ipairs(p1._linkReferenceDefinitionParser:getDefinitions()) do
		LinkReferenceDefinition:putIfAbsent(Definition.label, Definition)
	end
	return table.freeze({ LinkReferenceDefinition })
end

function Meta:closeBlock()
	for _, Definition in ipairs(self._linkReferenceDefinitionParser:getDefinitions()) do
		self._block:insertBefore(Definition)
	end
	if self._linkReferenceDefinitionParser:getParagraphLines():isEmpty() then
		self._block:unlink()
	else
		self._block:setSourceSpans(self._linkReferenceDefinitionParser:getParagraphSourceSpans())
	end
end

function Meta:parseInlines(p2)
	local ParagraphLines = self._linkReferenceDefinitionParser:getParagraphLines()
	
	if not ParagraphLines:isEmpty() then
		p2:parse(ParagraphLines, self._block)
	end
end

function Meta:getParagraphLines()
	return self._linkReferenceDefinitionParser:getParagraphLines()
end

function Meta:removeLines(p2)
	return self._linkReferenceDefinitionParser:removeLines(p2)
end

return Meta