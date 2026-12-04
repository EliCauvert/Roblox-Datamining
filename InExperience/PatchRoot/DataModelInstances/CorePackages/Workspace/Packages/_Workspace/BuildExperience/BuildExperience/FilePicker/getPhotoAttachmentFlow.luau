local FFlagBuildChatCompressPhotosModule = require(script:FindFirstAncestor("BuildExperience").Flags.FFlagBuildChatCompressPhotos)
local PhotoEngineFeaturesModule = require(script.Parent.PhotoEngineFeatures)

return function()
	-- upvalues: PhotoEngineFeaturesModule (copy), FFlagBuildChatCompressPhotosModule (copy)
	return if PhotoEngineFeaturesModule.isReadImageContentSupported() then if FFlagBuildChatCompressPhotosModule and PhotoEngineFeaturesModule.isCompressionSupported() then "Compressed" elseif PhotoEngineFeaturesModule.isLoadedFileContentSupported() then "Uncompressed" else nil else nil
end