-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return {
	maybe = function(Callback)
		local _, Result, Result3 = xpcall(function()
			-- upvalues: Callback (copy)
			return Callback(), true
		end, function() end)
		
		return if Result3 then Result else nil
	end
}