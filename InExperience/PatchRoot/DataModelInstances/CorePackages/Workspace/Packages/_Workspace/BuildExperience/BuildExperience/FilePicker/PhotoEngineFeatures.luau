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