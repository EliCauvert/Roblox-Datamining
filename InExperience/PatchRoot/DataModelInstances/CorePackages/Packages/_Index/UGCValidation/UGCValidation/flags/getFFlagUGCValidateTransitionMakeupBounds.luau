-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

game:DefineFastFlag("UGCValidateTransitionMakeupBounds", false)

return function()
	return game:GetEngineFeature("EngineUGCValidationUseFIntsInUVMinMaxBounds") and game:GetFastFlag("UGCValidateTransitionMakeupBounds")
end