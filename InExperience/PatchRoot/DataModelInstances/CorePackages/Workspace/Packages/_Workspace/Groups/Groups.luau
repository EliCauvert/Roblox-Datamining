-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local v1 = script
local _ = require(v1.Analytics.EventNames)
local _ = require(v1.Common.Types)
local _ = require(v1.Common.getGroupSduiPageConfig)

return {
	GroupsInExperienceApp = require(v1.GroupsInExperienceApp),
	GroupsList = require(v1.Components.GroupsList),
	GroupsPage = require(v1.Components.GroupsPage),
	Common = require(v1.Common),
	Networking = require(v1.Networking),
	Contexts = require(v1.Contexts),
	Hooks = require(v1.Hooks),
	Navigation = require(v1.Navigation),
	CommunityListRouting = require(v1.CommunityListRouting),
	getCommunityLinkRouting = function()
		-- upvalues: v1 (copy)
		return require(v1.CommunityLinkRouting)
	end,
	getGroupSidebar = function()
		-- upvalues: v1 (copy)
		return require(v1.Common.GroupSidebar)
	end,
	getGroupHeader = function()
		-- upvalues: v1 (copy)
		return require(v1.Common.GroupHeader)
	end,
	getGroupMembers = function()
		-- upvalues: v1 (copy)
		return require(v1.Common.GroupMembers)
	end,
	["jest.config"] = script["jest.config"]
}