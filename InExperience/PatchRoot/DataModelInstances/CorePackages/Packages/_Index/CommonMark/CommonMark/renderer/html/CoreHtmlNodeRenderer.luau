-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.7ms ]]

local CommonMark = script:FindFirstAncestor("CommonMark")
local AbstractVisitorModule = require(CommonMark.node.AbstractVisitor)
local _ = require(CommonMark.renderer.html.HtmlNodeRendererContext)
local _ = require(CommonMark.renderer.html.HtmlWriter)
local LinkedHashMapModule = require(CommonMark.internal.port.LinkedHashMap)
local _ = require(CommonMark.node.Nodes)
local FindFunction = string.find
local SubFunction = string.sub
local Meta = setmetatable({}, { __index = AbstractVisitorModule })
Meta.__index = Meta

function Meta.new()
	-- upvalues: Meta (copy)
	return (setmetatable({ _n = 0, _sb = {} }, Meta))
end

function Meta:getAltText(): string
	return table.concat(self._sb)
end

local function orNull(Literal) --[[ Line: 61 | Recovered 2 calls inlined by the compiler ]]
	return if Literal == nil then "null" else Literal
end

function Meta:visitText(p1)
	-- upvalues: orNull (copy)
	self._n += 1
	local Literal = p1.literal
	self._sb[self._n] = orNull(Literal)
end

function Meta:visitCode(p1)
	-- upvalues: orNull (copy)
	self._n += 1
	local Literal = p1.literal
	self._sb[self._n] = orNull(Literal)
end

function Meta:visitSoftLineBreak(_)
	self._n += 1
	self._sb[self._n] = "\n"
end

function Meta:visitHardLineBreak(_)
	self._n += 1
	self._sb[self._n] = "\n"
end

local Meta1 = setmetatable({}, { __index = AbstractVisitorModule })
Meta1.__index = Meta1

function Meta1.new(Context)
	-- upvalues: Meta1 (copy)
	return (setmetatable({ context = Context, _html = Context:getWriter() }, Meta1))
end

local Frozen = table.freeze({
	"Document", "Heading", "Paragraph", "BlockQuote", "BulletList",
	"FencedCodeBlock", "HtmlBlock", "ThematicBreak", "IndentedCodeBlock", "Link",
	"ListItem", "OrderedList", "Image", "Emphasis", "StrongEmphasis", "Text",
	"Code", "HtmlInline", "SoftLineBreak", "HardLineBreak"
})

function Meta1:getNodeTypes()
	-- upvalues: Frozen (copy)
	return Frozen
end

function Meta1.render(p1, p2)
	p2:accept(p1)
end

function Meta1:visitDocument(p1)
	self:visitChildren(p1)
end

function Meta1:visitHeading(p1)
	local Text: string = `h{p1.level}`
	self._html:line()
	self._html:tag(Text, self:getAttrs(p1, Text))
	self:visitChildren(p1)
	self._html:tag("/" .. Text)
	self._html:line()
end

function Meta1:visitParagraph(p1)
	local Parent = p1:getParent()
	local IsInTightList = self:isInTightList(p1) or self.context:shouldOmitSingleParagraphP() and (Parent ~= nil and (Parent.kind == "Document" and (p1:getPrevious() == nil and p1:getNext() == nil)))
	
	if not IsInTightList then
		self._html:line()
		self._html:tag("p", self:getAttrs(p1, "p"))
	end
	self:visitChildren(p1)
	
	if not IsInTightList then
		self._html:tag("/p")
		self._html:line()
	end
end

function Meta1:visitBlockQuote(p1)
	self._html:line()
	self._html:tag("blockquote", self:getAttrs(p1, "blockquote"))
	self._html:line()
	self:visitChildren(p1)
	self._html:line()
	self._html:tag("/blockquote")
	self._html:line()
end

function Meta1:visitBulletList(p1)
	self:renderListBlock(p1, "ul", self:getAttrs(p1, "ul"))
end

function Meta1:visitFencedCodeBlock(p1)
	-- upvalues: LinkedHashMapModule (copy), FindFunction (copy), SubFunction (copy)
	local Literal = p1.literal
	local NewLinkedHashMap = LinkedHashMapModule.new()
	local Info = p1.info
	
	if Info ~= nil and Info ~= "" then
		local A = (FindFunction(Info, " ", 1, true) or 0) - 1
		NewLinkedHashMap:put("class", "language-" .. (if A == -1 then Info else SubFunction(Info, 1, A)))
	end
	self:renderCodeBlock(Literal, p1, NewLinkedHashMap)
end

function Meta1:visitHtmlBlock(p1)
	self._html:line()
	
	if self.context:shouldEscapeHtml() then
		self._html:tag("p", self:getAttrs(p1, "p"))
		self._html:text(p1.literal)
		self._html:tag("/p")
	else
		self._html:raw(p1.literal)
	end
	self._html:line()
end

function Meta1:visitThematicBreak(p1)
	self._html:line()
	self._html:tag("hr", self:getAttrs(p1, "hr"), true)
	self._html:line()
end

function Meta1:visitIndentedCodeBlock(p1)
	-- upvalues: LinkedHashMapModule (copy)
	self:renderCodeBlock(p1.literal, p1, LinkedHashMapModule.of())
end

function Meta1:visitLink(p1)
	-- upvalues: LinkedHashMapModule (copy)
	local NewLinkedHashMap = LinkedHashMapModule.new()
	local Destination = p1.destination
	
	if self.context:shouldSanitizeUrls() then
		Destination = self.context:urlSanitizer():sanitizeLinkUrl(Destination)
		NewLinkedHashMap:put("rel", "nofollow")
	end
	NewLinkedHashMap:put("href", (self.context:encodeUrl(Destination)))
	
	if p1.title ~= nil then
		NewLinkedHashMap:put("title", p1.title)
	end
	self._html:tag("a", self:getAttrs(p1, "a", NewLinkedHashMap))
	self:visitChildren(p1)
	self._html:tag("/a")
end

function Meta1:visitListItem(p1)
	self._html:tag("li", self:getAttrs(p1, "li"))
	self:visitChildren(p1)
	self._html:tag("/li")
	self._html:line()
end

function Meta1:visitOrderedList(p1)
	-- upvalues: LinkedHashMapModule (copy)
	local MarkerStartNumber = if p1.markerStartNumber == nil then 1 else p1.markerStartNumber
	local NewLinkedHashMap = LinkedHashMapModule.new()
	
	if MarkerStartNumber ~= 1 then
		NewLinkedHashMap:put("start", (tostring(MarkerStartNumber)))
	end
	self:renderListBlock(p1, "ol", self:getAttrs(p1, "ol", NewLinkedHashMap))
end

function Meta1:visitImage(p1)
	-- upvalues: Meta (copy), LinkedHashMapModule (copy)
	local Destination = p1.destination
	local NewMeta = Meta.new()
	p1:accept(NewMeta)
	local AltText = NewMeta:getAltText()
	local NewLinkedHashMap = LinkedHashMapModule.new()
	
	if self.context:shouldSanitizeUrls() then
		Destination = self.context:urlSanitizer():sanitizeImageUrl(Destination)
	end
	NewLinkedHashMap:put("src", self.context:encodeUrl(Destination))
	NewLinkedHashMap:put("alt", AltText)
	
	if p1.title ~= nil then
		NewLinkedHashMap:put("title", p1.title)
	end
	self._html:tag("img", self:getAttrs(p1, "img", NewLinkedHashMap), true)
end

function Meta1:visitEmphasis(p1)
	self._html:tag("em", self:getAttrs(p1, "em"))
	self:visitChildren(p1)
	self._html:tag("/em")
end

function Meta1:visitStrongEmphasis(p1)
	self._html:tag("strong", self:getAttrs(p1, "strong"))
	self:visitChildren(p1)
	self._html:tag("/strong")
end

function Meta1:visitText(p1)
	self._html:text(p1.literal)
end

function Meta1:visitCode(p1)
	self._html:tag("code", self:getAttrs(p1, "code"))
	self._html:text(p1.literal)
	self._html:tag("/code")
end

function Meta1:visitHtmlInline(p1)
	if self.context:shouldEscapeHtml() then
		self._html:text(p1.literal)
	else
		self._html:raw(p1.literal)
	end
end

function Meta1:visitSoftLineBreak(_)
	self._html:raw(self.context:getSoftbreak())
end

function Meta1:visitHardLineBreak(p1)
	self._html:tag("br", self:getAttrs(p1, "br"), true)
	self._html:line()
end

function Meta1:visitChildren(p1)
	local FirstChild = p1:getFirstChild()
	while FirstChild ~= nil do
		local Next = FirstChild:getNext()
		self.context:render(FirstChild)
		FirstChild = Next
	end
end

function Meta1:renderCodeBlock(Literal, p2, NewResult)
	self._html:line()
	self._html:tag("pre", self:getAttrs(p2, "pre"))
	self._html:tag("code", self:getAttrs(p2, "code", NewResult))
	self._html:text(Literal)
	self._html:tag("/code")
	self._html:tag("/pre")
	self._html:line()
end

function Meta1:renderListBlock(p2, Text, OlAttrs)
	self._html:line()
	self._html:tag(Text, OlAttrs)
	self._html:line()
	self:visitChildren(p2)
	self._html:line()
	self._html:tag("/" .. Text)
	self._html:line()
end

function Meta1:isInTightList(p2)
	local Parent = p2:getParent()
	
	if Parent ~= nil then
		local Parent1 = Parent:getParent()
		
		if Parent1 ~= nil and (Parent1.kind == "BulletList" or Parent1.kind == "OrderedList") then
			return Parent1.tight
		end
	end
	return false
end

function Meta1:getAttrs(p2, p3, NewResult)
	-- upvalues: LinkedHashMapModule (copy)
	return self.context:extendAttributes(p2, p3, if NewResult == nil then LinkedHashMapModule.of() else NewResult)
end

return Meta1