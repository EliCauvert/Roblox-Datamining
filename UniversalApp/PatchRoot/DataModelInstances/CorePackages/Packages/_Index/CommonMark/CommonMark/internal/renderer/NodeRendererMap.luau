-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local CommonMark = script:FindFirstAncestor("CommonMark")
local _ = require(CommonMark.node.Node)
local _ = require(CommonMark.renderer.NodeRenderer)
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	return (setmetatable({ _nodeRenderers = {}, _renderers = {} }, Module))
end

function Module:add(p1)
	table.insert(self._nodeRenderers, p1)
	
	for _, NodeType in ipairs(p1:getNodeTypes()) do
		if self._renderers[NodeType] == nil then
			self._renderers[NodeType] = p1
		end
	end
end

function Module:render(p2)
	local Renderer = self._renderers[p2.kind]
	
	if Renderer ~= nil then
		Renderer:render(p2)
	end
end

function Module.beforeRoot(p2, p3)
	for _, NodeRenderer in ipairs(p2._nodeRenderers) do
		local BeforeRootFunction: (any, any) -> () = NodeRenderer.beforeRoot
		
		if BeforeRootFunction ~= nil then
			BeforeRootFunction(NodeRenderer, p3)
		end
	end
end

function Module.afterRoot(p4, p5)
	for _, NodeRenderer in ipairs(p4._nodeRenderers) do
		local AfterRootFunction: (any, any) -> () = NodeRenderer.afterRoot
		
		if AfterRootFunction ~= nil then
			AfterRootFunction(NodeRenderer, p5)
		end
	end
end

return Module