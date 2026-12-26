-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local CommonMarkModule = require(script:FindFirstAncestor("Markdown").Parent.CommonMark)
local _ = require(script.Parent.FormattingTag)
local LinkedHashMap = CommonMarkModule.Renderer.Html.LinkedHashMap
local Frozen = table.freeze({ b = "strong", i = "em", u = "u", s = "del" })
local Module = {}
Module.__index = Module

function Module.new(_context)
	-- upvalues: Module (copy)
	return (setmetatable({ _context = _context, _html = _context:getWriter() }, Module))
end

function Module:getNodeTypes()
	return { "FormattingTag", "FormattingTagText" }
end

function Module:render(p1)
	-- upvalues: Frozen (copy), LinkedHashMap (copy)
	if p1.kind == "FormattingTagText" then
		self._html:text(p1.literal)
	else
		local FrozenEntry = Frozen[p1.tagName]
		self._html:tag(FrozenEntry, (self._context:extendAttributes(p1, FrozenEntry, LinkedHashMap.of())))
		self:renderChildren(p1)
		self._html:tag("/" .. FrozenEntry)
	end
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