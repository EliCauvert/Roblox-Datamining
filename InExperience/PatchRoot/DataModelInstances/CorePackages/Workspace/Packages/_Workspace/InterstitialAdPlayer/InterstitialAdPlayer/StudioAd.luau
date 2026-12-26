-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local _ = require(script.Parent.types)

return {
	createStudioAd = function(SkipAfterSeconds)
		return {
			video = "StudioPrerollAdPlaceholder",
			creativeAssetId = "StudioPrerollAd",
			advertiserName = "Roblox Studio",
			skipAfterSeconds = SkipAfterSeconds,
			trackingData = {
				encryptedAdTrackingData = "StudioPrerollAd",
				encryptionMetadata = "StudioPrerollAd"
			}
		}
	end
}