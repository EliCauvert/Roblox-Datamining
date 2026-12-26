-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return function()
	local Count = 0
	
	return function(): number
		-- upvalues: Count (ref)
		Count += 1
		
		return Count
	end
end