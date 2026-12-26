-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

return function(p1)
	local T = {}
	
	local function removeListener(p2, Value)
		-- upvalues: T (copy), p1 (copy)
		local Entry = T[p2]
		local List = if Entry then Entry[p1] else nil
		
		if List then
			table.remove(List, (table.find(List, Value)))
		end
	end
	
	return {
		addListener = function(Key, Value)
			-- upvalues: T (copy), p1 (copy)
			T[Key] = T[Key] or {}
			T[Key][p1] = T[Key][p1] or {}
			table.insert(T[Key][p1], Value)
			
			return {
				remove = function()
					-- upvalues: Key (copy), Value (copy), T (upval), p1 (upval)
					local Entry = T[Key]
					local List = if Entry then Entry[p1] else nil
					
					if List then
						table.remove(List, (table.find(List, Value)))
					end
				end
			}
		end,
		emit = function(p2, p3)
			-- upvalues: T (copy), p1 (copy)
			local Entry = T[p2] or {}
			local Copy = if Entry[p1] then table.clone(Entry[p1]) else nil
			
			if Copy then
				for _, Value in Copy do
					Value(p3)
				end
			end
		end
	}
end