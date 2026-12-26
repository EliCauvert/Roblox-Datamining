-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local ParseUserAvatarConfigurationsV4Module = require(script.Shared.parseUserAvatarConfigurationsV4)

return {
	["jest.config"] = script["jest.config"],
	["jest.main.config"] = script["jest.main.config"],
	["jest.mockDataModel.config"] = script["jest.mockDataModel.config"],
	EditProfileImage = require(script.Components.EditProfileImage.EditProfileImage),
	EditProfileImageScreen = require(script.Components.EditProfileImage.EditProfileImageScreen),
	EditProfileImageAnalytics = require(script.Analytics.EditProfileImageAnalytics),
	ProfileFramePreviewThumbnail = require(script.Components.ProfileFrameThumbnail.ProfileFrameThumbnail),
	closeProfilePictureEditor = require(script.Utils.closeProfilePictureEditor),
	showEditProfileImageToast = require(script.Utils.showEditProfileImageToast),
	Enums = require(script.Common.Enums),
	TextKeys = require(script.Common.TextKeys),
	Constants = require(script.Constants),
	useUserAvatarConfigurations = require(script.Hooks.useUserAvatarConfigurations),
	useProfileFrames = require(script.Hooks.useProfileFrames),
	useProfileFramesGating = require(script.Hooks.useProfileFramesGating),
	saveEditProfileImage = require(script.Utils.saveEditProfileImage),
	parseCloseupCameraConfig = require(script.Shared.parseCloseupCameraConfig),
	parseProfileFrameAssetId = require(script.Shared.parseProfileFrameAssetId),
	parseUserAvatarConfigurationsV4 = ParseUserAvatarConfigurationsV4Module.parseUserAvatarConfigurationsV4,
	parseProfileFrameAssetIdFromV4 = ParseUserAvatarConfigurationsV4Module.parseProfileFrameAssetIdFromV4,
	savePPEConfig = require(script.Shared.savePPEConfig),
	getEmoteRecommendations = require(script.Shared.getEmoteRecommendations),
	applyCloseupPreviewPose = require(script.Shared.applyCloseupPreviewPose),
	computeCutoutFieldOfViewDeg = require(script.Shared.computeCutoutFieldOfViewDeg),
	computeFocusAngleAboveCenterRad = require(script.Shared.computeFocusAngleAboveCenterRad),
	frameCloseupPreviewCamera = require(script.Shared.frameCloseupPreviewCamera)
}