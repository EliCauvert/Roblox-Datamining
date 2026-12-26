-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local CommonMark = script:FindFirstAncestor("CommonMark")
local _ = require(CommonMark.internal.Definitions)
local _ = require(CommonMark.parser.delimiter.DelimiterProcessor)
local _ = require(CommonMark.parser.beta.InlineContentParserFactory)
local _ = require(CommonMark.parser.InlineParserContext)
local _ = require(CommonMark.parser.beta.LinkProcessor)
local _ = require(CommonMark.node.LinkReferenceDefinition)
local Module = {}
Module.__index = Module

function Module.new(_inlineContentParserFactories, _delimiterProcessors, _linkProcessors, _linkMarkers, _maxInlineNesting, _definitions, _enabledInlineTypes)
	-- upvalues: Module (copy)
	return (setmetatable({
		_inlineContentParserFactories = _inlineContentParserFactories,
		_delimiterProcessors = _delimiterProcessors,
		_linkProcessors = _linkProcessors,
		_linkMarkers = _linkMarkers,
		_maxInlineNesting = _maxInlineNesting,
		_definitions = _definitions,
		_enabledInlineTypes = _enabledInlineTypes
	}, Module))
end

function Module:getCustomInlineContentParserFactories()
	return self._inlineContentParserFactories
end

function Module:getCustomDelimiterProcessors()
	return self._delimiterProcessors
end

function Module:getCustomLinkProcessors()
	return self._linkProcessors
end

function Module:getCustomLinkMarkers()
	return self._linkMarkers
end

function Module:getMaxInlineNesting()
	return self._maxInlineNesting
end

function Module:getEnabledInlineTypes()
	return self._enabledInlineTypes
end

function Module:getLinkReferenceDefinition(p1)
	return self._definitions:getDefinition("LinkReferenceDefinition", p1)
end

function Module:getDefinition(p1, p2)
	return self._definitions:getDefinition(p1, p2)
end

return Module