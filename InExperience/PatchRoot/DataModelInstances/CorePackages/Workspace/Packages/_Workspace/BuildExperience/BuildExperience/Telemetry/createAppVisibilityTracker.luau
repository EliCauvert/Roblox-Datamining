-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(AppLifecycleObserverService)
	local Flag = false
	AppLifecycleObserverService.OnHide:Connect(function()
		-- upvalues: Flag (ref)
		Flag = true
	end)
	AppLifecycleObserverService.OnUnhide:Connect(function()
		-- upvalues: Flag (ref)
		Flag = false
	end)
	
	return function()
		-- upvalues: Flag (ref)
		return Flag
	end
end