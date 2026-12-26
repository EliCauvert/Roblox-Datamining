-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.4ms ]]

local InlineRichText = script:FindFirstAncestor("InlineRichText")
local Parent = InlineRichText.Parent
local _ = require(InlineRichText.Types)
local NewResult = require(InlineRichText.Logger):new(script.Name)
local CryoModule = require(Parent.Cryo)
local NodeConfigModule = require(InlineRichText.NodeConfig)
local NodeStackModule = require(InlineRichText.Parser.NodeStack)
local NodeTypeModule = require(InlineRichText.Enums.NodeType)
local TokenNameModule = require(InlineRichText.Enums.TokenName)
local Methods = {
	[TokenNameModule.Text] = function(p1, p2, _)
		-- upvalues: NodeTypeModule (copy), NewResult (copy)
		local PeekResult = p1:peek()
		
		if not PeekResult or PeekResult.type ~= NodeTypeModule.Plaintext then
			local _, PushDefaultResult2 = p1:pushDefault(NodeTypeModule.Plaintext)
			
			if not PushDefaultResult2 then
				NewResult:error("Failed to push default plaintext node to add text to")
				
				return nil
			end
		end
		local PeekResult1 = p1:peek()
		PeekResult1.text = `{PeekResult1.text}{p2.text}`
	end,
	[TokenNameModule.Break] = function(p1, _, _)
		-- upvalues: NodeTypeModule (copy), NewResult (copy), CryoModule (copy), NodeConfigModule (copy)
		local Break, Break2 = p1:push({
			name = "BREAK",
			text = "",
			type = NodeTypeModule.InlineCustom,
			children = {},
			attributes = {}
		})
		local _, Break2_1 = p1:findAndClose("BREAK")
		
		if not Break2 or not Break2_1 then
			NewResult:error("Failed to push break node")
			
			return nil
		end
		for _, Value in CryoModule.List.reverse(Break) do
			local PeekResult = p1:peek()
			local ByNode = PeekResult and NodeConfigModule.getByNode(PeekResult)
			
			if not ByNode then break end
			if ByNode.children[Value.type] then
				local _, PushResult2 = p1:push(Value)
				
				if not PushResult2 then
					NewResult:error(`Failed to re-open node {Value.name} after break`)
					
					return nil
				end
			end
		end
	end,
	[TokenNameModule.Open] = function(p2, p3, p4)
		-- upvalues: NewResult (copy)
		local TagAlias = p4.TagAliases[p3.text] or p3.text
		local TagConfiguration = p4.TagConfigurations[TagAlias]
		
		if not TagConfiguration then
			NewResult:error(`No configuration open tag name {TagAlias}`)
			
			return nil
		end
		local OverrideName = TagConfiguration.OverrideName or TagAlias
		local _, PushResult2 = p2:push({
			text = "",
			type = TagConfiguration.NodeType,
			name = OverrideName,
			children = {},
			attributes = p3.attributes
		})
		
		if PushResult2 then return end
		NewResult:error(`Failed to push open tag {OverrideName}`)
		
		return nil
	end,
	[TokenNameModule.Close] = function(p2, p3, p4)
		-- upvalues: NewResult (copy)
		local TagAlias = p4.TagAliases[p3.text] or p3.text
		local TagConfiguration = p4.TagConfigurations[TagAlias]
		
		if not TagConfiguration then
			NewResult:error(`No configuration close tag name {TagAlias}`)
			
			return nil
		end
		local OverrideName = TagConfiguration.OverrideName or TagAlias
		local _, AndClose2 = p2:findAndClose(OverrideName)
		
		if AndClose2 then return end
		NewResult:error(`Failed to find and close tag {OverrideName}`)
		
		return nil
	end
}

return function(List, p2)
	-- upvalues: NodeStackModule (copy), Methods (copy), NewResult (copy)
	local NewNodeStack = NodeStackModule.new()
	
	for _, Value in List do
		local Method: (any, any, any) -> () = Methods[Value.name]
		
		if Method then
			Method(NewNodeStack, Value, p2)
		else
			NewResult:error(`No processor for token name {Value.name}`)
		end
	end
	return NewNodeStack:buildRoot()
end