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