-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local List = {}

return {
	register = function(Value)
		-- upvalues: List (copy)
		table.insert(List, Value)
		
		return function()
			-- upvalues: List (upval), Value (copy)
			local FoundIndex: number? = table.find(List, Value)
			
			if FoundIndex then
				table.remove(List, FoundIndex)
			end
		end
	end,
	consume = function(): boolean
		-- upvalues: List (copy)
		local Item: () -> () = List[#List]
		
		if Item then
			Item()
			
			return true
		else
			return false
		end
	end
}