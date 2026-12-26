-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

game:DefineFastFlag("EnableMomentTextGeneration3", false)

return function()
	return game:GetFastFlag("EnableMomentTextGeneration3") and game:GetEngineFeature("CaptureServiceGenerateMomentText")
end