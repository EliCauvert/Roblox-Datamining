-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

return function(...)
	local List = { ... }
	local CountList = #List
	
	if CountList == 0 then
		return function(p1)
			return p1
		end
	end
	local Item = List[1]
	
	for i = 2, CountList do
		local Callback1 = List[i]
		local Callback = Item
		
		Item = function(...)
			-- upvalues: Callback (copy), Callback1 (copy)
			return Callback(Callback1(...))
		end
		
	end
	return Item
end