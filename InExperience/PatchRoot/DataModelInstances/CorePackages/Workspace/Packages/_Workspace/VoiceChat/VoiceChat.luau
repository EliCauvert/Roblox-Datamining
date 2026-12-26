-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local _ = require(script.Utils.GetIcon)

return {
	AgeVerificationOverlay = require(script.AgeVerificationOverlay),
	Constants = require(script.Constants),
	OptInStatus = require(script.OptInStatus),
	Flags = require(script.Flags),
	GetInformedOfBan = require(script.Requests.GetInformedOfBan),
	GetUserSettings = require(script.Requests.GetUserSettings),
	PostInformedOfBan = require(script.Requests.PostInformedOfBan),
	PostSeenAvatarVideoModal = require(script.Requests.PostSeenAvatarVideoModal),
	PostUserOptIn = require(script.Requests.PostUserOptIn),
	Utils = require(script.Utils),
	GlobalVoiceManager = require(script.GlobalVoiceManager),
	["jest.config"] = script["jest.config"]
}