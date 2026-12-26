-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local SocialExperimentsModule = require(script:FindFirstAncestor("ExpChat").Parent.SocialExperiments)
local EnableInExpChatRewriteEngineFeature = game:GetEngineFeature("EnableInExpChatRewrite")
local InExpChatRewriteDeviceNameBlackList = game:DefineFastString("InExpChatRewriteDeviceNameBlackList", "")
local InExpChatRewriteOsVersionBlackList = game:DefineFastString("InExpChatRewriteOsVersionBlackList", "")
local EnableDeviceGateForInExpChatRewrite = game:DefineFastFlag("EnableDeviceGateForInExpChatRewrite", false)

return if EnableInExpChatRewriteEngineFeature and EnableDeviceGateForInExpChatRewrite then not SocialExperimentsModule.GetIsDeviceGated({
	enabled = EnableDeviceGateForInExpChatRewrite,
	featureName = SocialExperimentsModule.DeviceGateFeature.InExpChatRewrite,
	deviceNameBlackListString = InExpChatRewriteDeviceNameBlackList,
	osVersionBlackListString = InExpChatRewriteOsVersionBlackList
}) else EnableInExpChatRewriteEngineFeature