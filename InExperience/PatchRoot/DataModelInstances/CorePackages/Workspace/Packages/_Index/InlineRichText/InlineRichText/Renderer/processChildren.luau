-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local InlineRichText = script:FindFirstAncestor("InlineRichText")
local Parent = InlineRichText.Parent
local NewResult = require(InlineRichText.Logger):new(script.Name)
local CryoModule = require(Parent.Cryo)
local _ = require(InlineRichText.Types)
local NodeTypeModule = require(InlineRichText.Enums.NodeType)
local NodeRenderers = script.Parent.NodeRenderers
local PlaintextRendererModule = require(NodeRenderers.PlaintextRenderer)
local EngineTagRendererModule = require(NodeRenderers.EngineTagRenderer)
local InlineCustomRendererModule = require(NodeRenderers.InlineCustomRenderer)
local NodeConfigModule = require(InlineRichText.NodeConfig)
local Map = {
	[NodeTypeModule.Plaintext] = PlaintextRendererModule,
	[NodeTypeModule.EngineTag] = EngineTagRendererModule,
	[NodeTypeModule.InlineCustom] = InlineCustomRendererModule
}

return function(p1, p2)
	-- upvalues: NodeConfigModule (copy), NewResult (copy), CryoModule (copy), Map (copy)
	local List = {}
	local ByNode = NodeConfigModule.getByNode(p1)
	
	if not ByNode then
		NewResult:warning(`Node {p1.name}: No config found for node type {p1.type}`)
		
		return List
	end
	for _, Value in CryoModule.List.map(p1.children, function(p3)
		-- upvalues: NodeConfigModule (upval), NewResult (upval), ByNode (copy), p1 (copy), Map (upval), p2 (copy), CryoModule (upval)
		local ByNode1 = NodeConfigModule.getByNode(p3)
		
		if not ByNode1 then
			NewResult:warning(`Node {p3.name}: No config found for node {p3.name} type {p3.type}`)
			
			return {}
		end
		if not ByNode.children[p3.type] then
			NewResult:warning(`Node {p3.name}: Node type {p3.type} is not a valid child of node {p1.name} type {p1.type}`)
			
			return {}
		end
		local Callback = Map[p3.type]
		
		if not Callback then
			NewResult:warning(`Node {p3.name}: No renderer found for type {p3.type}`)
			
			return {}
		end
		local CallbackResult = Callback(p3, p2)
		
		if typeof(CallbackResult) ~= "table" then
			CallbackResult = { CallbackResult }
		end
		if CryoModule.List.foldLeft(CallbackResult, function(p4, p5)
			-- upvalues: ByNode1 (copy)
			return p4 and ByNode1.validateRenderResult(p5)
		end, true) then
			return CallbackResult
		else
			NewResult:warning(`Node {p3.name}: Rendered result is not valid for type {p3.type}`)
			
			return {}
		end
	end) do
		for _, Value1 in Value do
			table.insert(List, Value1)
		end
	end
	return List
end