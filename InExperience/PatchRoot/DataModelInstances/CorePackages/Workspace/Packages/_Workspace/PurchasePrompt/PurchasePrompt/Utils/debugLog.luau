-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local PPDebugLogging = game:DefineFastFlag("PPDebugLogging", false)

return function(Callback)
	-- upvalues: PPDebugLogging (copy)
	if PPDebugLogging and Callback then
		print("[PurchasePrompt]" .. Callback())
	end
end