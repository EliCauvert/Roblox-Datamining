-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local _ = require(script.Parent.Registry)
local RendererNodesModule = require(script.Parent.RendererNodes)
local _ = require(script:FindFirstAncestor("Markdown").Types)
local Frozen = table.freeze({ QUOTE = true })

return {
	isDroppable = function(p1): boolean
		-- upvalues: Frozen (copy)
		return Frozen[p1] == true
	end,
	finish = function(List, List1, p1)
		-- upvalues: RendererNodesModule (copy)
		for i, Value in List do
			i.text = table.concat(Value)
		end
		if not p1.dropEmpty then return end
		local T = {}
		local T1 = {}
		
		for i1, Value1 in List1 do
			if #i1.children == 0 then
				T[i1] = true
				T1[Value1] = true
			end
		end
		for i3 in T1 do
			local Children = i3.children
			local Index = 0
			
			for i2 = 1, #Children do
				local Child = Children[i2]
				
				if not T[Child] then
					Index += 1
					Children[Index] = Child
					Child.index = Index
					Child.offset = RendererNodesModule.offsetAt(i3, Child, Index)
				end
			end
			for i4 = #Children, Index + 1, -1 do
				Children[i4] = nil
			end
		end
	end
}