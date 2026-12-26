-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local _ = require(script:FindFirstAncestor("RecycledInlineLayout").Types)
local T = {}

return {
	register = function(p1)
		-- upvalues: T (copy)
		local Pool = p1.pool
		local Entry = T[Pool]
		
		if Entry == nil then
			Entry = { atomic = false, view = p1.view, specs = {}, names = {} }
			T[Pool] = Entry
		end
		assert(Entry.view == p1.view, `{p1.name}: Leaves in one pool must share a view`)
		
		for i, Prop in p1.props do
			local Spec = Entry.specs[i]
			assert(Spec == nil or Spec.delivery == Prop.delivery, `{p1.name}.{i}: Leaves in one pool must deliver a prop the same way`)
			Entry.specs[i] = Spec or Prop
		end
		table.insert(Entry.names, p1.name)
		table.sort(Entry.names)
		Entry.atomic = Entry.atomic or p1.split == nil
	end,
	get = function(p2)
		-- upvalues: T (copy)
		return T[p2]
	end
}