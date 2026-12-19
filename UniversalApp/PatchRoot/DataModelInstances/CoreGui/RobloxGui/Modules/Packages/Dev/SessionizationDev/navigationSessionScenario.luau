local _ = script:FindFirstAncestor("SessionizationDev").Parent.Parent
local list = {
	{
		name = "cold start: mount, then the first route (Startup)",
		run = function() end,
		expected = {
			"RemoveSession(GameSearchAutocomplete)", "RemoveSession(OmniSearch)",
			"RemoveSession(gameDetailSource)",
			"RemoveSessionsWithMetadataKey(_deleteOnGameLeave)",
			"SetSession(level1, level2a, Startup)",
			"SetSession(level2a, level2b, StartupPage)",
			"RemoveSession(GameSearchAutocomplete)", "RemoveSession(OmniSearch)",
			"RemoveSession(gameDetailSource)",
			"RemoveSessionsWithMetadataKey(_deleteOnGameLeave)",
			"ReplaceSession(level2b, StartupPage)"
		}
	},
	{
		name = "startup ends on Home",
		run = function(p1)
			p1.resetTo("HomeContainer")
		end,
		expected = {
			"RemoveSession(GameSearchAutocomplete)", "RemoveSession(OmniSearch)",
			"RemoveSession(gameDetailSource)",
			"RemoveSessionsWithMetadataKey(_deleteOnGameLeave)",
			"ReplaceSession(level2a, Home)", "ReplaceSession(level2b, HomePage)"
		}
	},
	{
		name = "Home's page session: a committed fetch sets it with its request id (no omni id)",
		run = function(_, p1)
			p1.homePageSessionInfo.set({ requestId = "request-1" })
		end,
		expected = {
			"SetSession(level1, homePageSessionInfo, homePageSessionInfo)",
			"SetMetadata(homePageSessionInfo, requestId, request-1)"
		}
	},
	{
		name = "push the sort detail",
		run = function(p1)
			p1.navigate("HomeSortDetail", { sortId = "top" })
		end,
		expected = {
			"RemoveSession(GameSearchAutocomplete)",
			"RemoveSession(OmniSearch)",
			"RemoveSession(gameDetailSource)",
			"RemoveSessionsWithMetadataKey(_deleteOnGameLeave)",
			"ReplaceSession(level2b, GamesList)"
		}
	},
	{
		name = "sort change in the dropdown (replace): same name, new detail",
		run = function(p1)
			p1.replace("HomeSortDetail", { sortId = "new" })
		end,
		expected = { "ReplaceSession(level2b, GamesList)" }
	},
	{
		name = "open a dialog lua-apps draws as an overlay",
		run = function(p1)
			p1.navigate("CheckboxFeedbackFormModal")
		end,
		expected = {}
	},
	{
		name = "dismiss it",
		run = function(p1)
			p1.dismiss()
		end,
		expected = {}
	},
	{
		name = "open a sheet that is a lua-apps route with no tag: a new top page",
		run = function(p1)
			p1.navigate("GameFilterMenuPeekView")
		end,
		expected = {
			"RemoveSession(GameSearchAutocomplete)",
			"RemoveSession(OmniSearch)",
			"RemoveSession(gameDetailSource)"
		}
	},
	{
		name = "dismiss it: the sort detail is the top page again",
		run = function(p1)
			p1.dismiss()
		end,
		expected = {
			"RemoveSession(GameSearchAutocomplete)",
			"RemoveSession(OmniSearch)",
			"RemoveSession(gameDetailSource)"
		}
	},
	{
		name = "pop back to Home",
		run = function(p1)
			p1.goBack()
		end,
		expected = {
			"RemoveSession(GameSearchAutocomplete)",
			"RemoveSession(OmniSearch)",
			"RemoveSession(gameDetailSource)",
			"RemoveSessionsWithMetadataKey(_deleteOnGameLeave)",
			"ReplaceSession(level2b, HomePage)"
		}
	},
	{
		name = "focus moves by gamepad: the focus session with the input method as its tag",
		run = function(_, p1)
			p1.focusNavigation.set(nil, "Gamepad")
		end,
		expected = { "SetSession(level1, focusNavigation, Gamepad)" }
	},
	{
		name = "subtab switch to Games",
		run = function(p1)
			p1.navigate("Games")
		end,
		expected = {
			"RemoveSession(GameSearchAutocomplete)", "RemoveSession(OmniSearch)",
			"RemoveSession(gameDetailSource)",
			"RemoveSessionsWithMetadataKey(_deleteOnGameLeave)",
			"ReplaceSession(level2a, Games)", "ReplaceSession(level2b, GamesPage)"
		}
	},
	{
		name = "tile press: the game-details source, then experience details",
		run = function(p1, p2)
			p2.gameDetailSource.set()
			p1.navigate("ExperienceDetail", { universeId = 1 })
		end,
		expected = {
			"RemoveSessionsWithMetadataKey(_gamePlaySession)",
			"SetSession(level1, gameDetailSource, gameDetailSource)",
			"SetMetadata(gameDetailSource, _gamePlaySession, True)",
			"RemoveSession(GameSearchAutocomplete)", "RemoveSession(OmniSearch)",
			"RemoveSessionsWithMetadataKey(_deleteOnGameLeave)",
			"ReplaceSession(level2b, ExperienceDetail)"
		}
	},
	{
		name = "play from a hover tile: ends the other game-play sessions, marked to end on game leave",
		run = function(_, p1)
			p1.gamePlayFromHoverTile.set()
		end,
		expected = {
			"RemoveSessionsWithMetadataKey(_gamePlaySession)",
			"SetSession(level1, gamePlayFromHoverTile, gamePlayFromHoverTile)",
			"SetMetadata(gamePlayFromHoverTile, _gamePlaySession, True)",
			"SetMetadata(gamePlayFromHoverTile, _deleteOnGameLeave, True)"
		}
	},
	{
		name = "the play intent goes on level2a as metadata",
		run = function(_, p1)
			p1.level2a.set({ playIntentId = "intent-1" })
		end,
		expected = { "SetMetadata(level2a, playIntentId, intent-1)" }
	},
	{
		name = "the same page for another experience: same name, new detail",
		run = function(p1)
			p1.navigate("ExperienceDetail", { universeId = 2 })
		end,
		expected = { "ReplaceSession(level2b, ExperienceDetail)" }
	},
	{
		name = "push a page with no row: projected under its name, no tag, reported",
		run = function(p1)
			p1.navigate("Unported")
		end,
		expected = {
			"RemoveSession(GameSearchAutocomplete)",
			"RemoveSession(OmniSearch)"
		}
	},
	{
		name = "tab switch to Chat: the game-leave sweep ends the hover-tile session",
		run = function(p1)
			p1.navigate("Chat")
		end,
		expected = {
			"RemoveSession(GameSearchAutocomplete)", "RemoveSession(OmniSearch)",
			"RemoveSession(gameDetailSource)",
			"RemoveSessionsWithMetadataKey(_deleteOnGameLeave)",
			"ReplaceSession(level2a, Chat)", "ReplaceSession(level2b, ChatPage)"
		}
	},
	{
		name = "tab switch back: the stack is restored (NAV-009), so the restored page's session",
		run = function(p1)
			p1.navigate("HomeContainer")
		end,
		expected = {
			"RemoveSession(GameSearchAutocomplete)",
			"RemoveSession(OmniSearch)",
			"RemoveSessionsWithMetadataKey(_deleteOnGameLeave)",
			"ReplaceSession(level2a, Games)",
			"ReplaceSession(level2b, ExperienceDetail)"
		}
	},
	{
		name = "game join and leave, app background and foreground: no navigation, no call",
		run = function() end,
		expected = {}
	},
	{
		name = "logout: the startup flow resets to Landing",
		run = function(p1)
			p1.resetTo("Landing")
		end,
		expected = {
			"RemoveSession(GameSearchAutocomplete)", "RemoveSession(OmniSearch)",
			"RemoveSession(gameDetailSource)",
			"RemoveSessionsWithMetadataKey(_deleteOnGameLeave)",
			"ReplaceSession(level2a, Landing)", "ReplaceSession(level2b, LandingPage)"
		}
	}
}

local function _(p1)
	return {
		"RemoveSessionsWithMetadataKey(_gamePlaySession)",
		`SetSession(level1, {p1}, {p1})`,
		`SetMetadata({p1}, _gamePlaySession, True)`,
		`SetMetadata({p1}, _deleteOnGameLeave, True)`
	}
end

return table.freeze({
	ROUTES = {
		Startup = { name = "Startup", level2a = "Startup" },
		Landing = { name = "Landing", level2a = "Landing" },
		Home = { name = "Home", level2a = "Home" },
		Games = { name = "Games", level2a = "Games" },
		Chat = { name = "Chat", level2a = "Chat" },
		HomeSortDetail = {
			name = "GamesList",
			level2b = "GamesList",
			detail = "sortId",
			byParameter = {
				parameter = "pageContext",
				identities = {
					Deeplink = {
						name = "DeeplinkGamesList",
						level2b = "DeeplinkGamesList"
					}
				}
			}
		},
		ExperienceDetail = {
			name = "ExperienceDetail",
			level2b = "ExperienceDetail",
			detail = "universeId"
		},
		GameFilterMenuPeekView = { name = "GameFilterMenuPeekView" }
	},
	SESSION_TYPES = require(script.Parent.Generated.LuaAppsSessionTypes),
	STEPS = list,
	CATALOGUE_STEPS = {
		{
			name = "search focus sets the autocomplete node; a cancel or confirm removes it",
			run = function(_, p1)
				p1.GameSearchAutocomplete.set()
				p1.GameSearchAutocomplete.remove()
			end,
			expected = {
				"SetSession(level1, GameSearchAutocomplete, GameSearchAutocomplete)",
				"RemoveSession(GameSearchAutocomplete)"
			}
		},
		{
			name = "search results: the node with its metadata in declared order (unset keys skipped), then one later value",
			run = function(_, p1)
				p1.OmniSearch.set({
					searchKeyword = "cars",
					omniSearchUuid = "uuid-1",
					searchType = "games",
					searchTabUuid = "tab-1"
				})
				p1.OmniSearch.setMetadata("searchKeyword", "bikes")
			end,
			expected = {
				"SetSession(level1, OmniSearch, OmniSearch)",
				"SetMetadata(OmniSearch, omniSearchUuid, uuid-1)",
				"SetMetadata(OmniSearch, searchKeyword, cars)",
				"SetMetadata(OmniSearch, searchType, games)",
				"SetMetadata(OmniSearch, searchTabUuid, tab-1)",
				"SetMetadata(OmniSearch, searchKeyword, bikes)"
			}
		},
		{
			name = "game details close or back removes the game-details source",
			run = function(_, p1)
				p1.gameDetailSource.set()
				p1.gameDetailSource.remove()
			end,
			expected = {
				"RemoveSessionsWithMetadataKey(_gamePlaySession)",
				"SetSession(level1, gameDetailSource, gameDetailSource)",
				"SetMetadata(gameDetailSource, _gamePlaySession, True)",
				"RemoveSession(gameDetailSource)"
			}
		},
		{
			name = "play from the friends list",
			run = function(_, p1)
				p1.gamePlayFromFriendsList.set()
			end,
			expected = {
				"RemoveSessionsWithMetadataKey(_gamePlaySession)",
				"SetSession(level1, gamePlayFromFriendsList, gamePlayFromFriendsList)",
				"SetMetadata(gamePlayFromFriendsList, _gamePlaySession, True)",
				"SetMetadata(gamePlayFromFriendsList, _deleteOnGameLeave, True)"
			}
		},
		{
			name = "play by hold to play",
			run = function(_, p1)
				p1.gamePlayFromHoldToPlay.set()
			end,
			expected = {
				"RemoveSessionsWithMetadataKey(_gamePlaySession)",
				"SetSession(level1, gamePlayFromHoldToPlay, gamePlayFromHoldToPlay)",
				"SetMetadata(gamePlayFromHoldToPlay, _gamePlaySession, True)",
				"SetMetadata(gamePlayFromHoldToPlay, _deleteOnGameLeave, True)"
			}
		},
		{
			name = "play by instant play",
			run = function(_, p1)
				p1.gamePlayFromInstantPlay.set()
			end,
			expected = {
				"RemoveSessionsWithMetadataKey(_gamePlaySession)",
				"SetSession(level1, gamePlayFromInstantPlay, gamePlayFromInstantPlay)",
				"SetMetadata(gamePlayFromInstantPlay, _gamePlaySession, True)",
				"SetMetadata(gamePlayFromInstantPlay, _deleteOnGameLeave, True)"
			}
		},
		{
			name = "play from chat",
			run = function(_, p1)
				p1.gamePlayFromChat.set()
			end,
			expected = {
				"RemoveSessionsWithMetadataKey(_gamePlaySession)",
				"SetSession(level1, gamePlayFromChat, gamePlayFromChat)",
				"SetMetadata(gamePlayFromChat, _gamePlaySession, True)",
				"SetMetadata(gamePlayFromChat, _deleteOnGameLeave, True)"
			}
		},
		{
			name = "play from join your friends",
			run = function(_, p1)
				p1.gamePlayFromJoinYourFriends.set()
			end,
			expected = {
				"RemoveSessionsWithMetadataKey(_gamePlaySession)",
				"SetSession(level1, gamePlayFromJoinYourFriends, gamePlayFromJoinYourFriends)",
				"SetMetadata(gamePlayFromJoinYourFriends, _gamePlaySession, True)",
				"SetMetadata(gamePlayFromJoinYourFriends, _deleteOnGameLeave, True)"
			}
		},
		{
			name = "play from event details",
			run = function(_, p1)
				p1.gamePlayFromEventDetails.set()
			end,
			expected = {
				"RemoveSessionsWithMetadataKey(_gamePlaySession)",
				"SetSession(level1, gamePlayFromEventDetails, gamePlayFromEventDetails)",
				"SetMetadata(gamePlayFromEventDetails, _gamePlaySession, True)",
				"SetMetadata(gamePlayFromEventDetails, _deleteOnGameLeave, True)"
			}
		},
		{
			name = "Charts' page session with its session id",
			run = function(_, p1)
				p1.discoverPageSessionInfo.set({ discoverSessionId = "discover-1" })
			end,
			expected = {
				"SetSession(level1, discoverPageSessionInfo, discoverPageSessionInfo)",
				"SetMetadata(discoverPageSessionInfo, discoverSessionId, discover-1)"
			}
		},
		{
			name = "search overlay focus sets the landing page session; a cancel removes it",
			run = function(_, p1)
				p1.searchLandingPageSessionInfo.set({ searchLandingPageSessionId = "landing-1" })
				p1.searchLandingPageSessionInfo.remove()
			end,
			expected = {
				"SetSession(level1, searchLandingPageSessionInfo, searchLandingPageSessionInfo)",
				"SetMetadata(searchLandingPageSessionInfo, searchLandingPageSessionId, landing-1)",
				"RemoveSession(searchLandingPageSessionInfo)"
			}
		},
		{
			name = "a toast shows, then is dismissed",
			run = function(_, p1)
				p1.toastNotification.set()
				p1.toastNotification.remove()
			end,
			expected = {
				"SetSession(level1, toastNotification, toastNotification)",
				"RemoveSession(toastNotification)"
			}
		},
		{
			name = "a join from a notification succeeds: marked to end on game leave",
			run = function(_, p1)
				p1.streamNotification.set()
			end,
			expected = {
				"SetSession(level1, streamNotification, streamNotification)",
				"SetMetadata(streamNotification, _deleteOnGameLeave, True)"
			}
		},
		{
			name = "squad lobby (user-agent location) with the experience picker id",
			run = function(_, p1)
				p1.squadLobbyPageUASessionInfo.set({ experiencePickerUuid = "pick-1" })
			end,
			expected = {
				"SetSession(level1, squadLobbyPageUASessionInfo, squadLobbyPageUASessionInfo)",
				"SetMetadata(squadLobbyPageUASessionInfo, experiencePickerUuid, pick-1)"
			}
		},
		{
			name = "squad lobby (in-experience location)",
			run = function(_, p1)
				p1.squadLobbyPageInExpSessionInfo.set({ experiencePickerUuid = "pick-2" })
			end,
			expected = {
				"SetSession(level1, squadLobbyPageInExpSessionInfo, squadLobbyPageInExpSessionInfo)",
				"SetMetadata(squadLobbyPageInExpSessionInfo, experiencePickerUuid, pick-2)"
			}
		},
		{
			name = "chat page session under level2a, with the in-game id; removed on unmount",
			run = function(_, p1)
				p1.ChatPage.set({ InGameSessionId = "ingame-1" })
				p1.ChatPage.remove()
			end,
			expected = {
				"SetSession(level2a, ChatPage, ChatPage)",
				"SetMetadata(ChatPage, InGameSessionId, ingame-1)",
				"RemoveSession(ChatPage)"
			}
		},
		{
			name = "add friends: a new id on mount, the later id as metadata, removed on unmount",
			run = function(_, p1)
				p1.AddFriendsPage.set({ addFriendsSessionId = "add-1" })
				p1.AddFriendsPage.setMetadata("pymkSessionId", "pymk-1")
				p1.AddFriendsPage.remove()
			end,
			expected = {
				"SetSession(level2a, AddFriendsPage, AddFriendsPage)",
				"SetMetadata(AddFriendsPage, addFriendsSessionId, add-1)",
				"SetMetadata(AddFriendsPage, pymkSessionId, pymk-1)",
				"RemoveSession(AddFriendsPage)"
			}
		},
		{
			name = "profile page mount sets the profile session id",
			run = function(_, p1)
				p1.ProfilePlatformPage.set({ profileSessionId = "profile-1" })
			end,
			expected = {
				"SetSession(level2a, ProfilePlatformPage, ProfilePlatformPage)",
				"SetMetadata(ProfilePlatformPage, profileSessionId, profile-1)"
			}
		},
		{
			name = "avatar sessions write when absent: the first render writes, the next one does not, a removal writes again",
			run = function(_, p1)
				local function _(p2, p3, p4)
					if not p2.exists() then
						p2.set({ [p3] = p4 })
					end
				end
				
				local AvatarExperienceMarketplaceHomepageSession = p1.AvatarExperienceMarketplaceHomepageSession
				
				if not AvatarExperienceMarketplaceHomepageSession.exists() then
					AvatarExperienceMarketplaceHomepageSession.set({ avatarCatalogRequestId = "catalog-1" })
				end
				local AvatarExperienceMarketplaceHomepageSession1 = p1.AvatarExperienceMarketplaceHomepageSession
				
				if not AvatarExperienceMarketplaceHomepageSession1.exists() then
					AvatarExperienceMarketplaceHomepageSession1.set({ avatarCatalogRequestId = "catalog-2" })
				end
				local AvatarExperienceSearchSession = p1.AvatarExperienceSearchSession
				
				if not AvatarExperienceSearchSession.exists() then
					AvatarExperienceSearchSession.set({ avatarSearchRequestId = "search-1" })
				end
				local AvatarExperienceCustomizeSession = p1.AvatarExperienceCustomizeSession
				
				if not AvatarExperienceCustomizeSession.exists() then
					AvatarExperienceCustomizeSession.set({ avatarCustomizeRequestId = "customize-1" })
				end
				p1.AvatarExperienceSearchSession.remove()
				local AvatarExperienceSearchSession1 = p1.AvatarExperienceSearchSession
				
				if not AvatarExperienceSearchSession1.exists() then
					AvatarExperienceSearchSession1.set({ avatarSearchRequestId = "search-2" })
				end
			end,
			expected = {
				"SetSession(level2a, AvatarExperienceMarketplaceHomepageSession, AvatarExperienceMarketplaceHomepageSession)",
				"SetMetadata(AvatarExperienceMarketplaceHomepageSession, avatarCatalogRequestId, catalog-1)",
				"SetSession(level2a, AvatarExperienceSearchSession, AvatarExperienceSearchSession)",
				"SetMetadata(AvatarExperienceSearchSession, avatarSearchRequestId, search-1)",
				"SetSession(level2a, AvatarExperienceCustomizeSession, AvatarExperienceCustomizeSession)",
				"SetMetadata(AvatarExperienceCustomizeSession, avatarCustomizeRequestId, customize-1)",
				"RemoveSession(AvatarExperienceSearchSession)",
				"SetSession(level2a, AvatarExperienceSearchSession, AvatarExperienceSearchSession)",
				"SetMetadata(AvatarExperienceSearchSession, avatarSearchRequestId, search-2)"
			}
		},
		{
			name = "the flyout drawer shows under level2b with its tag, then is removed",
			run = function(_, p1)
				p1.flyout.set()
				p1.flyout.remove()
			end,
			expected = {
				"SetSession(level2b, flyout, Flyout)",
				"RemoveSession(flyout)"
			}
		},
		{
			name = "split-pane level 3 (standalone only): a support page above a content page takes this session",
			run = function(_, p1)
				p1.splitSubPane.set(nil, "ProfilePlatform")
				p1.splitSubPane.remove()
			end,
			expected = {
				"SetSession(level2b, splitSubPane, ProfilePlatform)",
				"RemoveSession(splitSubPane)"
			}
		}
	},
	DEEP_LINK_STEPS = {
		list[1],
		{
			name = "deep link at launch to a sort",
			run = function(p1)
				p1.resetStack({
					{ name = "HomeContainer" },
					{
						name = "HomeSortDetail",
						routeParameters = { sortId = "top", pageContext = "Deeplink" }
					}
				})
			end,
			expected = {
				"RemoveSession(GameSearchAutocomplete)", "RemoveSession(OmniSearch)",
				"RemoveSession(gameDetailSource)",
				"RemoveSessionsWithMetadataKey(_deleteOnGameLeave)",
				"ReplaceSession(level2a, Home)", "ReplaceSession(level2b, DeeplinkGamesList)"
			}
		}
	}
})