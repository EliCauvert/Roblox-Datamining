-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return {
	getStringParam = function(p1, p2, p3)
		local v1 = p1[p2]
		
		return if typeof(v1) == "string" then v1 else p3
	end,
	getBooleanParam = function(p1, p2, p3)
		local v1 = p1[p2]
		
		return if typeof(v1) == "boolean" then v1 else p3
	end,
	getCallbackParam = function(p1, p2, p3)
		local Callback = p1[p2]
		
		return if typeof(Callback) == "function" then function()
			-- upvalues: Callback (copy)
			Callback()
		end else p3
	end
}