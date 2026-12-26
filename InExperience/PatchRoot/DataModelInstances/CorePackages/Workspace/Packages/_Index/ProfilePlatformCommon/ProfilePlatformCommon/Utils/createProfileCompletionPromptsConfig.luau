-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("ProfilePlatformCommon").Parent
local PromptsEntryPoint = require(Parent.ServerTriggeredModals).PromptsEntryPoint
local SduiLoadTimer = require(Parent.SduiSharedUtilities).SduiLoadTimer
local AppPage = require(Parent.RobloxAppEnums).AppPage
local FFlagSduiAllowNoConfigsBuilt = require(Parent.SharedFlags).FFlagSduiAllowNoConfigsBuilt
local ProfileCompletionReplaceOnFetch = game:DefineFastFlag("ProfileCompletionReplaceOnFetch", false)

return function()
	-- upvalues: SduiLoadTimer (copy), PromptsEntryPoint (copy), AppPage (copy), ProfileCompletionReplaceOnFetch (copy), FFlagSduiAllowNoConfigsBuilt (copy)
	return {
		configKey = "ProfileCompletion",
		clearOnEmptyResponse = true,
		entryPoint = PromptsEntryPoint.SelfUserProfileOpen,
		surfaceKey = AppPage.ProfilePlatform,
		replaceOnFetch = if ProfileCompletionReplaceOnFetch then true else nil,
		allowNoConfigsBuilt = if FFlagSduiAllowNoConfigsBuilt then true else nil,
		loadTimer = SduiLoadTimer.createLoadTimer("ProfileCompletion")
	}
end