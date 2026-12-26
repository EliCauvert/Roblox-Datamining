-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local CorePackages = game:GetService("CorePackages")
local Images = require(CorePackages.Packages.InGameMenuDependencies).UIBlox.App.ImageSet.Images
local FFlagCoreUiMigrateUIBloxToFoundation = require(CorePackages.Workspace.Packages.SharedFlags).FFlagCoreUiMigrateUIBloxToFoundation
local ConstantsModule = require(script.Parent.Parent.Resources.Constants)
local PagesByIndex = {
	{
		navigationDepth = 1,
		parentPage = nil,
		key = ConstantsModule.InitalPageKey,
		component = script.InitalPage
	},
	{
		navigationDepth = 1,
		parentPage = nil,
		key = ConstantsModule.MainPagePageKey,
		component = script.Parent.MainPage
	},
	{
		key = "Players",
		title = "CoreScripts.InGameMenu.PageTitle.Players",
		navigationDepth = 2,
		icon = if FFlagCoreUiMigrateUIBloxToFoundation then "icons/controls/players" else Images["icons/controls/players"],
		component = script.PlayersPage,
		parentPage = ConstantsModule.MainPagePageKey
	},
	{
		key = "InviteFriends",
		title = "CoreScripts.InGameMenu.PageTitle.InviteFriends",
		navigationDepth = 2,
		icon = if FFlagCoreUiMigrateUIBloxToFoundation then "icons/actions/friends/friendInvite" else Images["icons/actions/friends/friendInvite"],
		component = script.Parent.InviteFriendsPage,
		parentPage = ConstantsModule.MainPagePageKey
	},
	{
		key = "GameSettings",
		title = "CoreScripts.InGameMenu.PageTitle.GameSettings",
		navigationDepth = 2,
		icon = if FFlagCoreUiMigrateUIBloxToFoundation then "icons/common/settings" else Images["icons/common/settings"],
		component = script.Parent.GameSettingsPage.BasicPage,
		parentPage = ConstantsModule.MainPagePageKey
	},
	{
		key = "Report",
		title = "CoreScripts.InGameMenu.PageTitle.Report",
		navigationDepth = 2,
		icon = if FFlagCoreUiMigrateUIBloxToFoundation then "icons/actions/feedback" else Images["icons/actions/feedback"],
		component = script.Parent.ReportPage,
		parentPage = ConstantsModule.MainPagePageKey
	},
	{
		key = "Controls",
		title = "CoreScripts.InGameMenu.PageTitle.Controls",
		isModal = true,
		navigationDepth = 2,
		icon = if FFlagCoreUiMigrateUIBloxToFoundation then "icons/controls/controls" else Images["icons/controls/controls"],
		component = script.Parent.ControlsPage,
		parentPage = ConstantsModule.MainPagePageKey
	},
	{
		key = "AdvancedGameSettings",
		title = "CoreScripts.InGameMenu.PageTitle.GameSettings",
		isSecondaryPage = true,
		navigationDepth = 3,
		parentPage = "GameSettings",
		icon = Images["icons/menu/settings_large"],
		component = script.Parent.GameSettingsPage.AdvancedPage
	},
	{
		key = "VRGameSettings",
		title = "CoreScripts.InGameMenu.PageTitle.VRComfortSettings",
		isSecondaryPage = true,
		navigationDepth = 3,
		parentPage = "GameSettings",
		icon = Images["icons/menu/settings_large"],
		component = script.Parent.GameSettingsPage.VRComfortSettingsPage
	},
	{
		navigationDepth = 1,
		parentPage = nil,
		key = ConstantsModule.LeaveToAppPromptPageKey,
		component = script.Dialog.LeaveToAppPrompt
	},
	{
		navigationDepth = 1,
		parentPage = nil,
		key = ConstantsModule.LeaveGamePromptPageKey,
		component = script.Dialog.LeaveGamePrompt
	}
}
local PagesByKey = {}

for Index, Value in ipairs(PagesByIndex) do
	Value.index = Index
	assert(PagesByKey[Value.key] == nil, ("page key %s is duplicated"):format(Value.key))
	PagesByKey[Value.key] = Value
end
return { pagesByIndex = PagesByIndex, pagesByKey = PagesByKey }