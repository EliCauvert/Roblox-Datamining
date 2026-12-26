-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local LinkedHashMap = require(script:FindFirstAncestor("Markdown").Parent.CommonMark).Renderer.Html.LinkedHashMap
local Module = {}
Module.__index = Module

function Module.new(_context)
	-- upvalues: Module (copy)
	return (setmetatable({ _context = _context, _html = _context:getWriter() }, Module))
end

function Module:getNodeTypes()
	return { "Underline" }
end

function Module:render(p1)
	-- upvalues: LinkedHashMap (copy)
	self._html:tag("u", (self._context:extendAttributes(p1, "u", LinkedHashMap.of())))
	self:renderChildren(p1)
	self._html:tag("/u")
end

function Module:renderChildren(p1)
	local FirstChild = p1:getFirstChild()
	while FirstChild ~= nil do
		local Next = FirstChild:getNext()
		self._context:render(FirstChild)
		FirstChild = Next
	end
end

return Module