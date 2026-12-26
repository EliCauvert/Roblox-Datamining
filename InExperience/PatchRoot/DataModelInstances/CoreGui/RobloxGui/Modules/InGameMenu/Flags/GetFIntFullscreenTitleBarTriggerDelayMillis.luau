-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

game:DefineFastInt("FullscreenTitleBarTriggerDelayMillis", 0)

return function()
	local FullscreenTitleBarTriggerDelayMillisFastInt = game:GetFastInt("FullscreenTitleBarTriggerDelayMillis")
	
	if FullscreenTitleBarTriggerDelayMillisFastInt < 0 then
		FullscreenTitleBarTriggerDelayMillisFastInt = 0
	end
	return FullscreenTitleBarTriggerDelayMillisFastInt
end