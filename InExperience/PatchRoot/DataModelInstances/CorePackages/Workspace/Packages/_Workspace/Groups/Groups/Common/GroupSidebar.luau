-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Groups = script:FindFirstAncestor("Groups")
local ConstantsModule = require(Groups.Common.constants)
local _ = require(Groups.Stores.createGroupSidebarState)

return table.freeze({
	Context = require(Groups.Contexts.GroupSidebarContext),
	actions = require(Groups.Navigation.groupSidebarActions),
	destinations = require(Groups.Navigation.groupDestinations),
	useAnalytics = require(Groups.Hooks.useGroupSidebarAnalytics),
	useSection = require(Groups.Hooks.useGroupSidebarSection),
	listSize = ConstantsModule.SIDEBAR_LIST_SIZE,
	foldSearchText = require(Groups.Common.foldSearchText),
	getEntryIdentifier = require(Groups.Common.getSidebarEntryIdentifier),
	isValidGroupId = require(Groups.Common.getGroupSduiPageConfig).isValidGroupId
})