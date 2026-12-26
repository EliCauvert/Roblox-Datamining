-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local FFlagBuildChatCompressPhotosModule = require(script:FindFirstAncestor("BuildExperience").Flags.FFlagBuildChatCompressPhotos)
local PhotoEngineFeaturesModule = require(script.Parent.PhotoEngineFeatures)

return function()
	-- upvalues: PhotoEngineFeaturesModule (copy), FFlagBuildChatCompressPhotosModule (copy)
	return if PhotoEngineFeaturesModule.isReadImageContentSupported() then if FFlagBuildChatCompressPhotosModule and PhotoEngineFeaturesModule.isCompressionSupported() then "Compressed" elseif PhotoEngineFeaturesModule.isLoadedFileContentSupported() then "Uncompressed" else nil else nil
end