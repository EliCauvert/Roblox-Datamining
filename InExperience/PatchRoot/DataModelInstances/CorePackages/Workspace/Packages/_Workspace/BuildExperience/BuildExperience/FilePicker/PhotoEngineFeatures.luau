-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return {
	isReadImageContentSupported = function()
		return game:GetEngineFeature("ReadImageContentAsyncEnabled")
	end,
	isLoadedFileContentSupported = function()
		return game:GetEngineFeature("LoadedFileCreateDataModelContentEnabled")
	end,
	isCompressionSupported = function()
		return game:GetEngineFeature("LoadedFileServiceEnabled") and game:GetEngineFeature("LoadedFileServiceCompressSizeLimit")
	end
}