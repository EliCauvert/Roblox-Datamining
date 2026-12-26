-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local SocialLibrariesModule = require(AppChat.SocialLibraries)
local _ = require(AppChat.types)
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local Warning = SocialLibrariesModule.Components.AlertViews.Warning
local Config = {
	titleText = "Placeholder title",
	bodyText = "Placeholder body",
	cancelText = "TempCancel",
	confirmText = "TempConfirm",
	failureTitleText = "FailureTitle",
	failureBodyText = "FailureBody",
	failureButtonText = "FailureButton",
	soakAreaTransparency = 0.8,
	displayFailed = false,
	onActivated = nil,
	onModalClose = nil,
	soakAreaColor3 = Color3.fromRGB(25, 25, 25),
	width = UDim.new(0.8, 0)
}

function LeaveGroupDialog(p1)
	-- upvalues: CryoModule (copy), Config (copy), ReactModule (copy), Warning (copy)
	return ReactModule.createElement(Warning, (CryoModule.Dictionary.join(Config, p1)))
end

return LeaveGroupDialog