return function()
	return if game:GetEngineFeature("LoadedFileServiceEnabled") then game:GetService("LoadedFileService") else nil
end