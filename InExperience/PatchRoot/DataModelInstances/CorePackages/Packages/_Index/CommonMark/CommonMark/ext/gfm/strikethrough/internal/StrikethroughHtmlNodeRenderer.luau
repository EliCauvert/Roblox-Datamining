-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local CommonMark = script:FindFirstAncestor("CommonMark")
local _ = require(CommonMark.renderer.html.HtmlNodeRendererContext)
local _ = require(CommonMark.renderer.html.HtmlWriter)
local LinkedHashMapModule = require(CommonMark.internal.port.LinkedHashMap)
local _ = require(CommonMark.node.Node)
local Meta = setmetatable({}, {
	__index = require(CommonMark.ext.gfm.strikethrough.internal.StrikethroughNodeRenderer)
})
Meta.__index = Meta

function Meta.new(_context)
	-- upvalues: Meta (copy)
	return (setmetatable({ _context = _context, _html = _context:getWriter() }, Meta))
end

function Meta:render(p1)
	-- upvalues: LinkedHashMapModule (copy)
	self._html:tag("del", (self._context:extendAttributes(p1, "del", LinkedHashMapModule.of())))
	self:renderChildren(p1)
	self._html:tag("/del")
end

function Meta:renderChildren(p1)
	local FirstChild = p1:getFirstChild()
	while FirstChild ~= nil do
		local Next = FirstChild:getNext()
		self._context:render(FirstChild)
		FirstChild = Next
	end
end

return Meta