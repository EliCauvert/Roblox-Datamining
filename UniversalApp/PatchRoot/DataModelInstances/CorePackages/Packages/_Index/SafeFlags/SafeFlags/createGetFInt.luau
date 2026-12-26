-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

return function(Name, DefaultValue)
	local Success, Result = pcall(function()
		-- upvalues: Name (copy), DefaultValue (copy)
		game:DefineFastInt(Name, DefaultValue)
	end)
	
	return if Success or not Result:match("The current thread cannot call") then function()
		-- upvalues: Name (copy)
		return game:GetFastInt(Name)
	end else function()
		-- upvalues: DefaultValue (copy)
		return DefaultValue
	end
end