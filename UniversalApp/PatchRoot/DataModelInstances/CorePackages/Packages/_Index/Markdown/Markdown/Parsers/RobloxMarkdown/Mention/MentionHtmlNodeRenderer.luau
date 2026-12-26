-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local CommonMarkModule = require(script:FindFirstAncestor("Markdown").Parent.CommonMark)
local _ = require(script.Parent.Mention)
local LinkedHashMap = CommonMarkModule.Renderer.Html.LinkedHashMap
local Module = {}
Module.__index = Module

function Module.new(_context)
	-- upvalues: Module (copy)
	return (setmetatable({ _context = _context, _html = _context:getWriter() }, Module))
end

function Module:getNodeTypes()
	return { "Mention" }
end

function Module:render(p1)
	-- upvalues: LinkedHashMap (copy)
	local NewLinkedHashMap = LinkedHashMap.new()
	NewLinkedHashMap:put("id", p1.id)
	
	if p1.name ~= nil then
		NewLinkedHashMap:put("name", p1.name)
	end
	self._html:tag("mention", self._context:extendAttributes(p1, "mention", NewLinkedHashMap))
	self._html:tag("/mention")
end

return Module