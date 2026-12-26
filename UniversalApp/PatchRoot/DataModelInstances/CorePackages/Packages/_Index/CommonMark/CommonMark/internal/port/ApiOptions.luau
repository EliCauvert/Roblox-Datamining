-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local CommonMark = script:FindFirstAncestor("CommonMark")
local DocumentParserModule = require(CommonMark.internal.DocumentParser)
local _ = require(CommonMark.Extension)
local _ = require(CommonMark.parser.IncludeSourceSpans)
local ParserModule = require(CommonMark.parser.Parser)
local Module = {
	inCanonicalOrder = function(List)
		-- upvalues: DocumentParserModule (copy)
		local T = {}
		
		for _, Value in ipairs(List) do
			T[Value] = true
		end
		local List1 = {}
		
		for _, Value1 in ipairs(DocumentParserModule.getDefaultBlockParserTypes()) do
			if T[Value1] then
				table.insert(List1, Value1)
				T[Value1] = nil
			end
		end
		for _, Value2 in ipairs(List) do
			if T[Value2] then
				table.insert(List1, Value2)
				T[Value2] = nil
			end
		end
		return List1
	end
}

local function buildParser(p1)
	-- upvalues: ParserModule (copy), Module (copy)
	local Er = ParserModule.builder()
	
	if p1.extensions ~= nil then
		Er:extensions(p1.extensions)
	end
	if p1.enabledBlockTypes ~= nil then
		Er:enabledBlockTypes(Module.inCanonicalOrder(p1.enabledBlockTypes))
	end
	if p1.enabledInlineTypes ~= nil then
		Er:enabledInlineTypes(p1.enabledInlineTypes)
	end
	if p1.linkReferenceDefinitions ~= nil then
		Er:linkReferenceDefinitions(p1.linkReferenceDefinitions)
	end
	if p1.includeSourceSpans ~= nil then
		Er:includeSourceSpans(p1.includeSourceSpans)
	end
	if p1.maxOpenBlockParsers ~= nil then
		Er:maxOpenBlockParsers(p1.maxOpenBlockParsers)
	end
	if p1.maxInlineNesting ~= nil then
		Er:maxInlineNesting(p1.maxInlineNesting)
	end
	return Er:build()
end

local function buildHtmlRenderer(p1)
	-- upvalues: CommonMark (copy)
	local Er = require(CommonMark.renderer.html.HtmlRenderer).builder()
	
	if p1.extensions ~= nil then
		Er:extensions(p1.extensions)
	end
	if p1.softbreak ~= nil then
		Er:softbreak(p1.softbreak)
	end
	if p1.escapeHtml ~= nil then
		Er:escapeHtml(p1.escapeHtml)
	end
	if p1.sanitizeUrls ~= nil then
		Er:sanitizeUrls(p1.sanitizeUrls)
	end
	if p1.percentEncodeUrls ~= nil then
		Er:percentEncodeUrls(p1.percentEncodeUrls)
	end
	return Er:build()
end

local Frozen = table.freeze({ __mode = "k" })
local Frozen1 = table.freeze({})
local Meta = setmetatable({}, Frozen)
local Meta1 = setmetatable({}, Frozen)

function Module.getParser(p1)
	-- upvalues: Frozen1 (copy), Meta (copy), buildParser (copy)
	local Frozen = if p1 == nil then Frozen1 else p1
	local Entry = Meta[Frozen]
	
	if Entry == nil then
		Entry = buildParser(Frozen)
		Meta[Frozen] = Entry
	end
	return Entry
end

function Module.getHtmlRenderer(p1)
	-- upvalues: Frozen1 (copy), Meta1 (copy), buildHtmlRenderer (copy)
	local Frozen = if p1 == nil then Frozen1 else p1
	local Entry = Meta1[Frozen]
	
	if Entry == nil then
		Entry = buildHtmlRenderer(Frozen)
		Meta1[Frozen] = Entry
	end
	return Entry
end

return Module