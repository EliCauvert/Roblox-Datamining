-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local IXPServiceWrapper = require(script:FindFirstAncestor("ExpChat").Parent.IxpServiceWrapper).IXPServiceWrapper
local ExpChatFocusNavigationIxpLayer = game:DefineFastString("ExpChatFocusNavigationIxpLayer", "ExperienceChat.FocusNavigation")

return {
	isTabNavEnabled = game:DefineFastFlag("ExpChatFocusNavigation", false),
	isExposureLoggingEnabled = game:DefineFastFlag("ExpChatFocusNavigationIxpEnabled", false),
	isBackupExposureLoggingEnabled = game:DefineFastFlag("ExpChatFocusNavigationBackupIxpEnabled", false),
	logExposure = function()
		-- upvalues: IXPServiceWrapper (copy), ExpChatFocusNavigationIxpLayer (copy)
		IXPServiceWrapper:LogFlagLinkedUserLayerExposure(ExpChatFocusNavigationIxpLayer)
	end
}