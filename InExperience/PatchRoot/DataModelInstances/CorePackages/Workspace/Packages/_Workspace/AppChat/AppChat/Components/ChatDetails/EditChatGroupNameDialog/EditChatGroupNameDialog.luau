-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local SocialLibrariesModule = require(AppChat.SocialLibraries)
local _ = require(AppChat.types)
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local TextInput = SocialLibrariesModule.Components.AlertViews.TextInput
local UsePositionOffsetForVirtualKeyboardModule = require(AppChat.Hooks.usePositionOffsetForVirtualKeyboard)
local Config = {
	titleText = "Placeholder",
	cancelText = "CancelText",
	confirmText = "ConfirmText",
	warningText = nil,
	inputText = nil,
	placeholderText = nil,
	soakAreaTransparency = 0.8,
	onActivated = nil,
	onModalClose = nil,
	soakAreaColor3 = Color3.fromRGB(25, 25, 25)
}

function EditChatGroupNameDialog(p1)
	-- upvalues: CryoModule (copy), Config (copy), UsePositionOffsetForVirtualKeyboardModule (copy), ReactModule (copy), TextInput (copy)
	return ReactModule.createElement(TextInput, CryoModule.Dictionary.join(CryoModule.Dictionary.join(Config, p1), {
		shouldAdjustForKeyboard = UsePositionOffsetForVirtualKeyboardModule({ isNearBottomOfScreen = false }) == nil
	}))
end

return EditChatGroupNameDialog