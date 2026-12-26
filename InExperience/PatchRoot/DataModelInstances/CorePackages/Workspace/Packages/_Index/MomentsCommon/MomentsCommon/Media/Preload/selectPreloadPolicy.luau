-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local PreloadConstantsModule = require(MomentsCommon.Media.Preload.preloadConstants)
local PreloadFastIntsModule = require(MomentsCommon.Media.Preload.preloadFastInts)

return function(_)
	-- upvalues: PreloadFastIntsModule (copy), PreloadConstantsModule (copy)
	return {
		downloadWindow = PreloadFastIntsModule.getDownloadWindow(),
		decodeWindow = PreloadFastIntsModule.getDecodeWindow(),
		usePoster = PreloadConstantsModule.usePoster,
		decodeRetryDelayMs = PreloadFastIntsModule.getDecodeRetryDelayMs(),
		maxDecodeRetries = PreloadFastIntsModule.getMaxDecodeRetries()
	}
end