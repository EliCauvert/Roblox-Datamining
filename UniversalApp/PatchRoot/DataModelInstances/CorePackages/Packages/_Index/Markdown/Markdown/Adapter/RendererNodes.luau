-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Markdown = script:FindFirstAncestor("Markdown")
local DefaultParserOptionsModule = require(Markdown.Parsers.DefaultParserOptions)
local NodeTypeModule = require(Markdown.Enums.NodeType)
local _ = require(Markdown.Types)
local NodeConfiguration = DefaultParserOptionsModule.nodeConfiguration
local Frozen = table.freeze({
	[NodeTypeModule.InlineSpan] = true,
	[NodeTypeModule.InlineLeaf] = true
})
local Frozen1 = table.freeze({
	[NodeTypeModule.Root] = true,
	[NodeTypeModule.Block] = true
})
local Module = {
	create = function(Name)
		-- upvalues: NodeConfiguration (copy)
		local NodeSetting = NodeConfiguration[Name]
		
		if NodeSetting == nil then
			error(`{Name} isn't a renderer node`)
		end
		return {
			offset = 0,
			name = Name,
			type = NodeSetting.type,
			children = {}
		}
	end,
	offsetAt = function(p1, CreateResult, Index): number
		-- upvalues: Frozen (copy), NodeTypeModule (copy)
		return if Frozen[CreateResult.type] or p1.type == NodeTypeModule.Root and Index == 1 then 0 else 1
	end
}

function Module.append(p1, Name, Attributes)
	-- upvalues: Module (copy)
	local NewModule = Module.create(Name)
	NewModule.attributes = Attributes
	local Children = p1.children
	local Index = #Children + 1
	Children[Index] = NewModule
	NewModule.index = Index
	NewModule.offset = Module.offsetAt(p1, NewModule, Index)
	
	return NewModule
end

function Module.appendText(p1, Text)
	-- upvalues: Module (copy)
	local Text1 = Module.append(p1, "TEXT")
	Text1.text = Text
	
	return Text1
end

function Module.isInline(p1): boolean
	-- upvalues: Frozen (copy)
	return Frozen[p1.type] == true
end

function Module.holdsBlocks(p1): boolean
	-- upvalues: Frozen1 (copy)
	return Frozen1[p1.type] == true
end

return Module