-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

game:DefineFastFlag("EnableCreatorStorePurchasingCutover", false)

return function()
	return game:GetFastFlag("EnableCreatorStorePurchasingCutover") and game:GetEngineFeature("EnableCreatorStorePurchasing")
end