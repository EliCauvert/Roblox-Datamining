local Sessionization = script:FindFirstAncestor("Sessionization")
local RuntimeHostModule = require(Sessionization.Parent.Host.RuntimeHost)
local v1 = require(Sessionization.createSessionWriters)({
	{
		identifier = "GameSearchAutocomplete",
		parent = "level1",
		writer = "SearchAutocomplete",
		endsWithoutRoute = { "SearchPage" }
	},
	{
		behaviour = "set only when omniSearchUuid changes; metadata on every confirm, tab change and back",
		identifier = "OmniSearch",
		parent = "level1",
		writer = "SearchResults",
		endsWithoutRoute = { "SearchPage" },
		metadata = {
			"omniSearchUuid",
			"searchKeyword",
			"searchType",
			"searchTabUuid",
			"searchSourceEvent"
		}
	},
	{
		behaviour = "also removed by game details' close and back; warns when the session and the open pages disagree",
		exclusiveGroup = "_gamePlaySession",
		identifier = "gameDetailSource",
		parent = "level1",
		writer = "DiscoveryAnalytics",
		endsWithoutRoute = { "GameDetail", "ExperienceDetail" }
	},
	{
		deleteOnGameLeave = true,
		exclusiveGroup = "_gamePlaySession",
		identifier = "gamePlayFromHoverTile",
		parent = "level1",
		writer = "GamePlayButton"
	},
	{
		deleteOnGameLeave = true,
		exclusiveGroup = "_gamePlaySession",
		identifier = "gamePlayFromFriendsList",
		parent = "level1",
		writer = "DiscoveryAnalytics"
	},
	{
		behaviour = "also from an SDUI play intent whose template names gamePlaySessionType",
		deleteOnGameLeave = true,
		exclusiveGroup = "_gamePlaySession",
		identifier = "gamePlayFromHoldToPlay",
		parent = "level1",
		writer = "GamePlayButton"
	},
	{
		deleteOnGameLeave = true,
		exclusiveGroup = "_gamePlaySession",
		identifier = "gamePlayFromInstantPlay",
		parent = "level1",
		writer = "GamePlayButton"
	},
	{
		deleteOnGameLeave = true,
		exclusiveGroup = "_gamePlaySession",
		identifier = "gamePlayFromChat",
		parent = "level1",
		writer = "AppChat"
	},
	{
		deleteOnGameLeave = true,
		exclusiveGroup = "_gamePlaySession",
		identifier = "gamePlayFromJoinYourFriends",
		parent = "level1",
		writer = "JoinFriends"
	},
	{
		deleteOnGameLeave = true,
		exclusiveGroup = "_gamePlaySession",
		identifier = "gamePlayFromEventDetails",
		parent = "level1",
		writer = "EventDetails"
	},
	{
		behaviour = "on each committed, rotated fetch while Home is the routed page (and on screen under FFlagEnableOnScreenAPIIntegration); never removed",
		identifier = "homePageSessionInfo",
		parent = "level1",
		writer = "Home",
		metadata = { "requestId", "omniSessionId" }
	},
	{
		behaviour = "Charts: when its session id changes and is not empty; never removed",
		identifier = "discoverPageSessionInfo",
		parent = "level1",
		writer = "SduiPage",
		metadata = { "discoverSessionId" }
	},
	{
		behaviour = "set on overlay focus and refresh; removed on cancel and on an autocomplete confirm",
		identifier = "searchLandingPageSessionInfo",
		parent = "level1",
		writer = "SearchLanding",
		metadata = { "searchLandingPageSessionId" }
	},
	{
		behaviour = "tag = the last input method; set on the first focused object, removed on pointer, touch or keyboard input",
		dynamicTag = true,
		identifier = "focusNavigation",
		parent = "level1",
		writer = "AppTelemetry"
	},
	{
		behaviour = "set while a toast shows; removed when dismissed or ignored",
		identifier = "toastNotification",
		parent = "level1",
		writer = "ToastNotifications"
	},
	{
		behaviour = "after a notification's join succeeds",
		deleteOnGameLeave = true,
		identifier = "streamNotification",
		parent = "level1",
		writer = "NotificationStream"
	},
	{
		behaviour = "the lobby's location picks this or squadLobbyPageInExpSessionInfo; arbitrary metadata",
		identifier = "squadLobbyPageUASessionInfo",
		parent = "level1",
		writer = "Squads",
		metadata = { "experiencePickerUuid" }
	},
	{
		identifier = "squadLobbyPageInExpSessionInfo",
		parent = "level1",
		writer = "Squads",
		metadata = { "experiencePickerUuid" }
	},
	{
		behaviour = "identifier from FString AppChatSessionName (default ChatPage); refcounted; InGameSessionId only when the level2a tag starts with ingame",
		identifier = "ChatPage",
		parent = "level2a",
		writer = "AppChat",
		metadata = { "InGameSessionId" }
	},
	{
		behaviour = "a new GUID on mount and refresh; pymkSessionId later; removed on unmount",
		identifier = "AddFriendsPage",
		parent = "level2a",
		writer = "AddFriends",
		metadata = { "addFriendsSessionId", "pymkSessionId" }
	},
	{
		behaviour = "on page mount; on cleanup the previous profile's id is restored when there was one",
		identifier = "ProfilePlatformPage",
		parent = "level2a",
		writer = "ProfilePlatform",
		metadata = { "profileSessionId" }
	},
	{
		behaviour = "write when absent: the owner calls set() only when exists() is false, as lua-apps' setSession returns early for an existing session; a new request id comes on first mount, on a route change into another avatar group, or after an external removal, never per render",
		identifier = "AvatarExperienceMarketplaceHomepageSession",
		parent = "level2a",
		writer = "AvatarExperience",
		metadata = { "avatarCatalogRequestId" }
	},
	{
		identifier = "AvatarExperienceSearchSession",
		parent = "level2a",
		writer = "AvatarExperience",
		metadata = { "avatarSearchRequestId" }
	},
	{
		identifier = "AvatarExperienceCustomizeSession",
		parent = "level2a",
		writer = "AvatarExperience",
		metadata = { "avatarCustomizeRequestId" }
	},
	{
		behaviour = "while the drawer shows and level2b exists",
		identifier = "flyout",
		parent = "level2b",
		tag = "Flyout",
		writer = "FlyoutSidePanel"
	},
	{
		behaviour = "on an experience join from Moments; nothing when level2a is absent",
		identifier = "level2a",
		metadataOnly = true,
		parent = "level1",
		writer = "Moments",
		metadata = { "playIntentId" }
	},
	{
		behaviour = "derived: a support page above a content page leaves level2 and takes this level3 session (IXP FFlagEnableSplitPaneSessionL3); known can't-match while hosted: lua-apps decides the pages that leave level2 from its own router, which does not know our pages, so hosted lua-apps writes this; standalone derives it",
		dynamicTag = true,
		identifier = "splitSubPane",
		parent = "level2b",
		writer = "Sessionization"
	}
}, function()
	-- upvalues: RuntimeHostModule (copy)
	return RuntimeHostModule.getRuntimeHost().session
end)

local function _(Tbl, Metadata)
	local Copy = table.clone(Tbl)
	Copy.metadata = Metadata
	
	return table.freeze(Copy)
end

local FreezeFunction = table.freeze
local Copy = table.clone(v1.OmniSearch)
Copy.metadata = {
	omniSearchUuid = {
		get = function()
			-- upvalues: v1 (copy)
			return v1.OmniSearch.getMetadata("omniSearchUuid")
		end,
		set = function(p1)
			-- upvalues: v1 (copy)
			v1.OmniSearch.setMetadata("omniSearchUuid", p1)
		end
	},
	searchKeyword = {
		get = function()
			-- upvalues: v1 (copy)
			return v1.OmniSearch.getMetadata("searchKeyword")
		end,
		set = function(p1)
			-- upvalues: v1 (copy)
			v1.OmniSearch.setMetadata("searchKeyword", p1)
		end
	},
	searchType = {
		get = function()
			-- upvalues: v1 (copy)
			return v1.OmniSearch.getMetadata("searchType")
		end,
		set = function(p1)
			-- upvalues: v1 (copy)
			v1.OmniSearch.setMetadata("searchType", p1)
		end
	},
	searchTabUuid = {
		get = function()
			-- upvalues: v1 (copy)
			return v1.OmniSearch.getMetadata("searchTabUuid")
		end,
		set = function(p1)
			-- upvalues: v1 (copy)
			v1.OmniSearch.setMetadata("searchTabUuid", p1)
		end
	},
	searchSourceEvent = {
		get = function()
			-- upvalues: v1 (copy)
			return v1.OmniSearch.getMetadata("searchSourceEvent")
		end,
		set = function(p1)
			-- upvalues: v1 (copy)
			v1.OmniSearch.setMetadata("searchSourceEvent", p1)
		end
	}
}
local Copy1 = table.clone(v1.homePageSessionInfo)
Copy1.metadata = {
	requestId = {
		get = function()
			-- upvalues: v1 (copy)
			return v1.homePageSessionInfo.getMetadata("requestId")
		end,
		set = function(p1)
			-- upvalues: v1 (copy)
			v1.homePageSessionInfo.setMetadata("requestId", p1)
		end
	},
	omniSessionId = {
		get = function()
			-- upvalues: v1 (copy)
			return v1.homePageSessionInfo.getMetadata("omniSessionId")
		end,
		set = function(p1)
			-- upvalues: v1 (copy)
			v1.homePageSessionInfo.setMetadata("omniSessionId", p1)
		end
	}
}
local Copy2 = table.clone(v1.discoverPageSessionInfo)
Copy2.metadata = {
	discoverSessionId = {
		get = function()
			-- upvalues: v1 (copy)
			return v1.discoverPageSessionInfo.getMetadata("discoverSessionId")
		end,
		set = function(p1)
			-- upvalues: v1 (copy)
			v1.discoverPageSessionInfo.setMetadata("discoverSessionId", p1)
		end
	}
}
local Copy3 = table.clone(v1.searchLandingPageSessionInfo)
Copy3.metadata = {
	searchLandingPageSessionId = {
		get = function()
			-- upvalues: v1 (copy)
			return v1.searchLandingPageSessionInfo.getMetadata("searchLandingPageSessionId")
		end,
		set = function(p1)
			-- upvalues: v1 (copy)
			v1.searchLandingPageSessionInfo.setMetadata("searchLandingPageSessionId", p1)
		end
	}
}
local Copy4 = table.clone(v1.squadLobbyPageUASessionInfo)
Copy4.metadata = {
	experiencePickerUuid = {
		get = function()
			-- upvalues: v1 (copy)
			return v1.squadLobbyPageUASessionInfo.getMetadata("experiencePickerUuid")
		end,
		set = function(p1)
			-- upvalues: v1 (copy)
			v1.squadLobbyPageUASessionInfo.setMetadata("experiencePickerUuid", p1)
		end
	}
}
local Copy5 = table.clone(v1.squadLobbyPageInExpSessionInfo)
Copy5.metadata = {
	experiencePickerUuid = {
		get = function()
			-- upvalues: v1 (copy)
			return v1.squadLobbyPageInExpSessionInfo.getMetadata("experiencePickerUuid")
		end,
		set = function(p1)
			-- upvalues: v1 (copy)
			v1.squadLobbyPageInExpSessionInfo.setMetadata("experiencePickerUuid", p1)
		end
	}
}
local Copy6 = table.clone(v1.ChatPage)
Copy6.metadata = {
	InGameSessionId = {
		get = function()
			-- upvalues: v1 (copy)
			return v1.ChatPage.getMetadata("InGameSessionId")
		end,
		set = function(p1)
			-- upvalues: v1 (copy)
			v1.ChatPage.setMetadata("InGameSessionId", p1)
		end
	}
}
local Copy7 = table.clone(v1.AddFriendsPage)
Copy7.metadata = {
	addFriendsSessionId = {
		get = function()
			-- upvalues: v1 (copy)
			return v1.AddFriendsPage.getMetadata("addFriendsSessionId")
		end,
		set = function(p1)
			-- upvalues: v1 (copy)
			v1.AddFriendsPage.setMetadata("addFriendsSessionId", p1)
		end
	},
	pymkSessionId = {
		get = function()
			-- upvalues: v1 (copy)
			return v1.AddFriendsPage.getMetadata("pymkSessionId")
		end,
		set = function(p1)
			-- upvalues: v1 (copy)
			v1.AddFriendsPage.setMetadata("pymkSessionId", p1)
		end
	}
}
local Copy8 = table.clone(v1.ProfilePlatformPage)
Copy8.metadata = {
	profileSessionId = {
		get = function()
			-- upvalues: v1 (copy)
			return v1.ProfilePlatformPage.getMetadata("profileSessionId")
		end,
		set = function(p1)
			-- upvalues: v1 (copy)
			v1.ProfilePlatformPage.setMetadata("profileSessionId", p1)
		end
	}
}
local Copy9 = table.clone(v1.AvatarExperienceMarketplaceHomepageSession)
Copy9.metadata = {
	avatarCatalogRequestId = {
		get = function()
			-- upvalues: v1 (copy)
			return v1.AvatarExperienceMarketplaceHomepageSession.getMetadata("avatarCatalogRequestId")
		end,
		set = function(p1)
			-- upvalues: v1 (copy)
			v1.AvatarExperienceMarketplaceHomepageSession.setMetadata("avatarCatalogRequestId", p1)
		end
	}
}
local Copy10 = table.clone(v1.AvatarExperienceSearchSession)
Copy10.metadata = {
	avatarSearchRequestId = {
		get = function()
			-- upvalues: v1 (copy)
			return v1.AvatarExperienceSearchSession.getMetadata("avatarSearchRequestId")
		end,
		set = function(p1)
			-- upvalues: v1 (copy)
			v1.AvatarExperienceSearchSession.setMetadata("avatarSearchRequestId", p1)
		end
	}
}
local Copy11 = table.clone(v1.AvatarExperienceCustomizeSession)
Copy11.metadata = {
	avatarCustomizeRequestId = {
		get = function()
			-- upvalues: v1 (copy)
			return v1.AvatarExperienceCustomizeSession.getMetadata("avatarCustomizeRequestId")
		end,
		set = function(p1)
			-- upvalues: v1 (copy)
			v1.AvatarExperienceCustomizeSession.setMetadata("avatarCustomizeRequestId", p1)
		end
	}
}
local Copy12 = table.clone(v1.level2a)
Copy12.metadata = {
	playIntentId = {
		get = function()
			-- upvalues: v1 (copy)
			return v1.level2a.getMetadata("playIntentId")
		end,
		set = function(p1)
			-- upvalues: v1 (copy)
			v1.level2a.setMetadata("playIntentId", p1)
		end
	}
}

return FreezeFunction({
	GameSearchAutocomplete = v1.GameSearchAutocomplete,
	OmniSearch = table.freeze(Copy),
	gameDetailSource = v1.gameDetailSource,
	gamePlayFromHoverTile = v1.gamePlayFromHoverTile,
	gamePlayFromFriendsList = v1.gamePlayFromFriendsList,
	gamePlayFromHoldToPlay = v1.gamePlayFromHoldToPlay,
	gamePlayFromInstantPlay = v1.gamePlayFromInstantPlay,
	gamePlayFromChat = v1.gamePlayFromChat,
	gamePlayFromJoinYourFriends = v1.gamePlayFromJoinYourFriends,
	gamePlayFromEventDetails = v1.gamePlayFromEventDetails,
	homePageSessionInfo = table.freeze(Copy1),
	discoverPageSessionInfo = table.freeze(Copy2),
	searchLandingPageSessionInfo = table.freeze(Copy3),
	focusNavigation = v1.focusNavigation,
	toastNotification = v1.toastNotification,
	streamNotification = v1.streamNotification,
	squadLobbyPageUASessionInfo = table.freeze(Copy4),
	squadLobbyPageInExpSessionInfo = table.freeze(Copy5),
	ChatPage = table.freeze(Copy6),
	AddFriendsPage = table.freeze(Copy7),
	ProfilePlatformPage = table.freeze(Copy8),
	AvatarExperienceMarketplaceHomepageSession = table.freeze(Copy9),
	AvatarExperienceSearchSession = table.freeze(Copy10),
	AvatarExperienceCustomizeSession = table.freeze(Copy11),
	flyout = v1.flyout,
	level2a = table.freeze(Copy12),
	splitSubPane = v1.splitSubPane
})