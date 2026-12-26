-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

game:DefineFastFlag("ApplyResolutionScale", false)

return function()
	return game:GetFastFlag("ApplyResolutionScale") and game:GetEngineFeature("CanvasGroupCustomResolutionScale")
end