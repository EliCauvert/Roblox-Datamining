-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.6ms ]]

local CommonMark = script:FindFirstAncestor("CommonMark")
local _ = require(CommonMark.parser.block.BlockParserFactory)
local DefinitionsModule = require(CommonMark.internal.Definitions)
local _ = require(CommonMark.parser.delimiter.DelimiterProcessor)
local DocumentParserModule = require(CommonMark.internal.DocumentParser)
local _ = require(CommonMark.Extension)
local IncludeSourceSpansModule = require(CommonMark.parser.IncludeSourceSpans)
local _ = require(CommonMark.parser.beta.InlineContentParserFactory)
local _ = require(CommonMark.parser.InlineParser)
local _ = require(CommonMark.parser.InlineParserContext)
local InlineParserContextImplModule = require(CommonMark.internal.InlineParserContextImpl)
local _ = require(CommonMark.parser.InlineParserFactory)
local InlineParserImplModule = require(CommonMark.internal.InlineParserImpl)
local _ = require(CommonMark.parser.beta.LinkProcessor)
local _ = require(CommonMark.node.Node)
local _ = require(CommonMark.parser.PostProcessor)
local Module = {}
Module.__index = Module

function Module.new(p1)
	-- upvalues: DocumentParserModule (copy), Module (copy), InlineParserContextImplModule (copy), DefinitionsModule (copy)
	local Meta = setmetatable({
		_blockParserFactories = DocumentParserModule.calculateBlockParserFactories(p1._blockParserFactories, p1._enabledBlockTypes),
		_inlineParserFactory = p1:getInlineParserFactory(),
		_postProcessors = p1._postProcessors,
		_inlineContentParserFactories = p1._inlineContentParserFactories,
		_delimiterProcessors = p1._delimiterProcessors,
		_linkProcessors = p1._linkProcessors,
		_linkMarkers = p1._linkMarkers,
		_includeSourceSpans = p1._includeSourceSpans,
		_maxOpenBlockParsers = p1._maxOpenBlockParsers,
		_maxInlineNesting = p1._maxInlineNesting,
		_enabledInlineTypes = p1._enabledInlineTypes,
		_linkReferenceDefinitions = p1._linkReferenceDefinitions
	}, Module)
	Meta._inlineParserFactory:create((InlineParserContextImplModule.new(Meta._inlineContentParserFactories, Meta._delimiterProcessors, Meta._linkProcessors, Meta._linkMarkers, Meta._maxInlineNesting, DefinitionsModule.new(), Meta._enabledInlineTypes)))
	
	return Meta
end

local Module1 = {}
Module1.__index = Module1

function Module.builder()
	-- upvalues: Module1 (copy)
	return Module1.new()
end

function Module:parse(p1)
	return self:postProcess((self:createDocumentParser():parse(p1)))
end

function Module:parseReader(p1)
	return self:postProcess((self:createDocumentParser():parseReader(p1)))
end

function Module:createDocumentParser()
	-- upvalues: DocumentParserModule (copy)
	return DocumentParserModule.new(self._blockParserFactories, self._inlineParserFactory, self._inlineContentParserFactories, self._delimiterProcessors, self._linkProcessors, self._linkMarkers, self._includeSourceSpans, self._maxOpenBlockParsers, self._maxInlineNesting, self._enabledInlineTypes, self._linkReferenceDefinitions)
end

function Module.postProcess(p1, ParseReaderResult)
	for _, PostProcessor in ipairs(p1._postProcessors) do
		ParseReaderResult = PostProcessor:process(ParseReaderResult)
	end
	return ParseReaderResult
end

function Module1.new()
	-- upvalues: DocumentParserModule (copy), IncludeSourceSpansModule (copy), Module1 (copy)
	return (setmetatable({
		_enabledInlineTypes = nil,
		_linkReferenceDefinitions = true,
		_inlineParserFactory = nil,
		_maxOpenBlockParsers = 100,
		_maxInlineNesting = 100,
		_blockParserFactories = {},
		_inlineContentParserFactories = {},
		_delimiterProcessors = {},
		_linkProcessors = {},
		_postProcessors = {},
		_linkMarkers = {},
		_enabledBlockTypes = DocumentParserModule.getDefaultBlockParserTypes(),
		_includeSourceSpans = IncludeSourceSpansModule.NONE
	}, Module1))
end

function Module1.build(p2)
	-- upvalues: Module (copy)
	return Module.new(p2)
end

function Module1.extensions(p2, List)
	for _, Value in ipairs(List) do
		local ExtendParserFunction: (any) -> () = Value.extendParser
		
		if ExtendParserFunction ~= nil then
			ExtendParserFunction(p2)
		end
	end
	return p2
end

function Module1:enabledBlockTypes(_enabledBlockTypes)
	-- upvalues: DocumentParserModule (copy)
	DocumentParserModule.checkEnabledBlockTypes(_enabledBlockTypes)
	self._enabledBlockTypes = _enabledBlockTypes
	
	return self
end

function Module1:enabledInlineTypes(_enabledInlineTypes)
	-- upvalues: InlineParserImplModule (copy)
	if _enabledInlineTypes ~= nil then
		InlineParserImplModule.checkEnabledInlineTypes(_enabledInlineTypes)
	end
	self._enabledInlineTypes = _enabledInlineTypes
	
	return self
end

function Module1:linkReferenceDefinitions(_linkReferenceDefinitions)
	self._linkReferenceDefinitions = _linkReferenceDefinitions
	
	return self
end

function Module1:includeSourceSpans(_includeSourceSpans)
	self._includeSourceSpans = _includeSourceSpans
	
	return self
end

function Module1:maxOpenBlockParsers(_maxOpenBlockParsers: number)
	if _maxOpenBlockParsers < 0 then
		error("maxOpenBlockParsers must be >= 0")
	end
	self._maxOpenBlockParsers = _maxOpenBlockParsers
	
	return self
end

function Module1:maxInlineNesting(_maxInlineNesting: number)
	if _maxInlineNesting < 0 then
		error("maxInlineNesting must be >= 0")
	end
	self._maxInlineNesting = _maxInlineNesting
	
	return self
end

function Module1:customBlockParserFactory(p3)
	table.insert(self._blockParserFactories, p3)
	
	return self
end

function Module1:customInlineContentParserFactory(p3)
	table.insert(self._inlineContentParserFactories, p3)
	
	return self
end

function Module1:customDelimiterProcessor(p3)
	table.insert(self._delimiterProcessors, p3)
	
	return self
end

function Module1:linkProcessor(p3)
	table.insert(self._linkProcessors, p3)
	
	return self
end

function Module1:linkMarker(p3)
	self._linkMarkers[p3] = true
	
	return self
end

function Module1:postProcessor(p3)
	table.insert(self._postProcessors, p3)
	
	return self
end

function Module1:inlineParserFactory(_inlineParserFactory)
	self._inlineParserFactory = _inlineParserFactory
	
	return self
end

local Methods = {
	create = function(_, p3)
		-- upvalues: InlineParserImplModule (copy)
		return (InlineParserImplModule.new(p3))
	end
}

function Module1:getInlineParserFactory()
	-- upvalues: Methods (copy)
	local InlineParserFactory = self._inlineParserFactory
	
	return if InlineParserFactory == nil then Methods else InlineParserFactory
end

Module.Builder = Module1

return Module