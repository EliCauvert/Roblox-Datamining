-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local _ = require(script.Parent.types)
local T = {}

return {
	add = function(Key, p1)
		-- upvalues: T (ref)
		local Entry = T[Key]
		
		if Entry == nil then
			Entry = {}
			T[Key] = Entry
		end
		table.insert(Entry, p1)
	end,
	remove = function(Key, p1)
		-- upvalues: T (ref)
		local Entry = T[Key]
		
		if Entry == nil then return end
		for i, Value in Entry do
			if Value == p1 then
				table.remove(Entry, i)
				break
			end
		end
		if #Entry == 0 then
			T[Key] = nil
		end
	end,
	clear = function()
		-- upvalues: T (ref)
		T = {}
	end,
	snapshot = function()
		-- upvalues: T (ref)
		if next(T) == nil then
			return nil
		end
		local T1 = {}
		
		for i1, Value in T do
			local List = {}
			
			for i = #Value, 1, -1 do
				table.insert(List, Value[i])
			end
			T1[i1] = List
		end
		return T1
	end
}