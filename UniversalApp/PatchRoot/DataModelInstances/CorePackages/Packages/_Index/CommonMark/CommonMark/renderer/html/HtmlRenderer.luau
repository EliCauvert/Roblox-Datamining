-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.6ms ]]

local CommonMark = script:FindFirstAncestor("CommonMark")
local _ = require(CommonMark.renderer.html.AttributeProvider)
local _ = require(CommonMark.renderer.html.AttributeProviderContext)
local _ = require(CommonMark.renderer.html.AttributeProviderFactory)
local CoreHtmlNodeRendererModule = require(CommonMark.renderer.html.CoreHtmlNodeRenderer)
local DefaultUrlSanitizerModule = require(CommonMark.renderer.html.DefaultUrlSanitizer)
local EscapingModule = require(CommonMark.internal.util.Escaping)
local _ = require(CommonMark.Extension)
local _ = require(CommonMark.renderer.html.HtmlNodeRendererContext)
local _ = require(CommonMark.renderer.html.HtmlNodeRendererFactory)
local HtmlWriterModule = require(CommonMark.renderer.html.HtmlWriter)
local LinkedHashMapModule = require(CommonMark.internal.port.LinkedHashMap)
local _ = require(CommonMark.node.Node)
local _ = require(CommonMark.renderer.NodeRenderer)
local NodeRendererMapModule = require(CommonMark.internal.renderer.NodeRendererMap)
local _ = require(CommonMark.renderer.html.UrlSanitizer)
local Module = {}
Module.__index = Module
local Module1 = {}
Module1.__index = Module1

function Module1.new(_renderer, _htmlWriter)
	-- upvalues: NodeRendererMapModule (copy), Module1 (copy)
	local Meta = setmetatable({
		_renderer = _renderer,
		_htmlWriter = _htmlWriter,
		_attributeProviders = {},
		_nodeRendererMap = NodeRendererMapModule.new()
	}, Module1)
	
	for _, AttributeProviderFactory in ipairs(_renderer._attributeProviderFactories) do
		table.insert(Meta._attributeProviders, AttributeProviderFactory:create(Meta))
	end
	for _, NodeRendererFactory in ipairs(_renderer._nodeRendererFactories) do
		Meta._nodeRendererMap:add((NodeRendererFactory:create(Meta)))
	end
	return Meta
end

function Module1:shouldEscapeHtml()
	return self._renderer._escapeHtml
end

function Module1:shouldOmitSingleParagraphP()
	return self._renderer._omitSingleParagraphP
end

function Module1:shouldSanitizeUrls()
	return self._renderer._sanitizeUrls
end

function Module1:urlSanitizer()
	return self._renderer._urlSanitizer
end

function Module1:encodeUrl(p1)
	-- upvalues: EscapingModule (copy)
	if self._renderer._percentEncodeUrls then
		return EscapingModule.percentEncodeUrl(p1)
	else
		return p1
	end
end

function Module1:extendAttributes(p1, p2, p3)
	-- upvalues: LinkedHashMapModule (copy)
	local Map = LinkedHashMapModule.newMap(p3)
	self:setCustomAttributes(p1, p2, Map)
	
	return Map
end

function Module1:getWriter()
	return self._htmlWriter
end

function Module1:getSoftbreak()
	return self._renderer._softbreak
end

function Module1:render(p1)
	self._nodeRendererMap:render(p1)
end

function Module1:beforeRoot(p1)
	self._nodeRendererMap:beforeRoot(p1)
end

function Module1:afterRoot(p1)
	self._nodeRendererMap:afterRoot(p1)
end

function Module1.setCustomAttributes(p1, p2, p3, p4)
	for _, AttributeProvider in ipairs(p1._attributeProviders) do
		AttributeProvider:setAttributes(p2, p3, p4)
	end
end

local Methods = {
	create = function(_, p5)
		-- upvalues: CoreHtmlNodeRendererModule (copy)
		return (CoreHtmlNodeRendererModule.new(p5))
	end
}

function Module.new(p5)
	-- upvalues: Methods (copy), Module (copy)
	local Copy = table.clone(p5._nodeRendererFactories)
	table.insert(Copy, Methods)
	
	return (setmetatable({
		_softbreak = p5._softbreak,
		_escapeHtml = p5._escapeHtml,
		_percentEncodeUrls = p5._percentEncodeUrls,
		_omitSingleParagraphP = p5._omitSingleParagraphP,
		_sanitizeUrls = p5._sanitizeUrls,
		_urlSanitizer = p5._urlSanitizer,
		_attributeProviderFactories = table.clone(p5._attributeProviderFactories),
		_nodeRendererFactories = Copy
	}, Module))
end

local Module2 = {}
Module2.__index = Module2

function Module.builder()
	-- upvalues: Module2 (copy)
	return Module2.new()
end

function Module.renderAppendable(Renderer, p5, p6)
	-- upvalues: Module1 (copy), HtmlWriterModule (copy)
	local NewModule = Module1.new(Renderer, HtmlWriterModule.new(p6))
	NewModule:beforeRoot(p5)
	NewModule:render(p5)
	NewModule:afterRoot(p5)
end

function Module:render(p5): string
	local List = {}
	self:renderAppendable(p5, List)
	
	return table.concat(List)
end

function Module2.new()
	-- upvalues: DefaultUrlSanitizerModule (copy), Module2 (copy)
	return (setmetatable({
		_softbreak = "\n",
		_escapeHtml = false,
		_sanitizeUrls = false,
		_percentEncodeUrls = false,
		_omitSingleParagraphP = false,
		_urlSanitizer = DefaultUrlSanitizerModule.new(),
		_attributeProviderFactories = {},
		_nodeRendererFactories = {}
	}, Module2))
end

function Module2.build(p5)
	-- upvalues: Module (copy)
	return Module.new(p5)
end

function Module2:softbreak(_softbreak)
	self._softbreak = _softbreak
	
	return self
end

function Module2:escapeHtml(_escapeHtml)
	self._escapeHtml = _escapeHtml
	
	return self
end

function Module2:sanitizeUrls(_sanitizeUrls)
	self._sanitizeUrls = _sanitizeUrls
	
	return self
end

function Module2:urlSanitizer(_urlSanitizer)
	self._urlSanitizer = _urlSanitizer
	
	return self
end

function Module2:percentEncodeUrls(_percentEncodeUrls)
	self._percentEncodeUrls = _percentEncodeUrls
	
	return self
end

function Module2:omitSingleParagraphP(_omitSingleParagraphP)
	self._omitSingleParagraphP = _omitSingleParagraphP
	
	return self
end

function Module2:attributeProviderFactory(p5)
	table.insert(self._attributeProviderFactories, p5)
	
	return self
end

function Module2:nodeRendererFactory(p5)
	table.insert(self._nodeRendererFactories, p5)
	
	return self
end

function Module2.extensions(p5, List)
	for _, Value in ipairs(List) do
		local ExtendHtmlRendererFunction: (any) -> () = Value.extendHtmlRenderer
		
		if ExtendHtmlRendererFunction ~= nil then
			ExtendHtmlRendererFunction(p5)
		end
	end
	return p5
end

Module.Builder = Module2

return Module