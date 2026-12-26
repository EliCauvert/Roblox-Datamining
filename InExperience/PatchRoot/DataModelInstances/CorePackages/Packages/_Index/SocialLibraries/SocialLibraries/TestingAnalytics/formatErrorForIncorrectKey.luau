-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(Callback)
	return function(p1, Text)
		-- upvalues: Callback (copy)
		local CallbackResult, CallbackResult2 = Callback(p1)
		
		if CallbackResult == false then
			return CallbackResult, CallbackResult2 .. ". Issue with: " .. Text
		else
			return CallbackResult
		end
	end
end