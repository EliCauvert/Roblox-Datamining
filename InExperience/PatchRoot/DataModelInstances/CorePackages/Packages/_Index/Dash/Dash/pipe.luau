-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function(Callback, ...)
	local Selected = select("#", ...)
	
	if Selected == 0 then
		return Callback
	else
		local List = { ... }
		
		return function(...)
			-- upvalues: Callback (copy), Selected (copy), List (copy)
			local List1 = { Callback(...) }
			
			for i = 1, Selected do
				List1 = { List[i](unpack(List1)) }
			end
			return unpack(List1)
		end
	end
end