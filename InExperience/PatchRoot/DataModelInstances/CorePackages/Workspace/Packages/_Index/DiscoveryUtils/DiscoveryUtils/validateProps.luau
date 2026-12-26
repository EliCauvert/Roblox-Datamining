-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(Callback, p1)
	if _G.__DEV__ or _G.__DISABLE_ALL_WARNINGS_EXCEPT_PROP_VALIDATION__ then
		local CallbackResult, CallbackResult2 = Callback(p1)
		
		if not CallbackResult then
			error(`prop validation failed: {CallbackResult2}`)
		end
	end
end