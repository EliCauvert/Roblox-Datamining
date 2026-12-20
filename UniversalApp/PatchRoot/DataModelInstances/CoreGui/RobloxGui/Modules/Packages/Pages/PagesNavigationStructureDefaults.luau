local _ = script.Parent.Parent

return table.freeze({
	create = function(p1)
		return if p1.HomeDebugSubtab() then {
			initial = "HomeContainer",
			version = 1,
			bar = {
				{
					icon = "House",
					id = "home",
					labelKey = "CommonUI.Features.Label.Home",
					route = "HomeContainer"
				},
				{
					icon = "Moments",
					id = "moments",
					labelKey = "CommonUI.Features.Label.Moments",
					route = "Moments"
				},
				{
					icon = "CirclePerson",
					id = "avatar",
					labelKey = "CommonUI.Features.Label.Me",
					route = "AvatarExperienceRoot"
				},
				{
					icon = "Nebula",
					id = "build",
					labelKey = "CommonUI.Features.NavBar.Build",
					route = "Build"
				},
				{
					icon = "SpeechBubbleAlignCenter",
					id = "chat",
					labelKey = "CommonUI.Features.Label.Chat",
					route = "Chat"
				},
				{
					icon = "CirclePerson",
					id = "avatarLast",
					labelKey = "CommonUI.Features.Label.Me",
					route = "AvatarExperienceRoot"
				},
				{
					icon = "CirclePerson",
					id = "avatarApart",
					labelKey = "CommonUI.Features.Label.Me",
					route = "AvatarExperienceRoot",
					secondary = true
				}
			},
			containers = {
				HomeContainer = {
					initial = "Home",
					subtabs = {
						{
							id = "home",
							labelKey = "CommonUI.Features.Label.ForYou",
							route = "Home"
						},
						{
							id = "charts",
							labelKey = "CommonUI.Features.Label.Charts",
							route = "Games"
						},
						{
							id = "debug",
							labelKey = "LuaAppsNext.DebugSettings.Title",
							route = "DebugSettings"
						}
					}
				},
				SearchResultsContainer = {
					initial = "SearchPage",
					subtabs = {
						{
							id = "top",
							labelKey = "Search.GlobalSearch.TopResultsLabel",
							route = "SearchPage"
						},
						{
							id = "games",
							labelKey = "CommonUI.Features.Label.Games",
							route = "SearchGamesPage"
						},
						{
							id = "people",
							labelKey = "CommonUI.Features.Label.Players",
							route = "SearchPeoplePage"
						}
					}
				}
			},
			routes = {
				Games = { region = "content" },
				GamesList = { region = "content" },
				Home = { region = "content" },
				Landing = { contextual = true },
				Startup = { contextual = true }
			}
		} else {
			initial = "HomeContainer",
			version = 1,
			bar = {
				{
					icon = "House",
					id = "home",
					labelKey = "CommonUI.Features.Label.Home",
					route = "HomeContainer"
				},
				{
					icon = "Moments",
					id = "moments",
					labelKey = "CommonUI.Features.Label.Moments",
					route = "Moments"
				},
				{
					icon = "CirclePerson",
					id = "avatar",
					labelKey = "CommonUI.Features.Label.Me",
					route = "AvatarExperienceRoot"
				},
				{
					icon = "Nebula",
					id = "build",
					labelKey = "CommonUI.Features.NavBar.Build",
					route = "Build"
				},
				{
					icon = "SpeechBubbleAlignCenter",
					id = "chat",
					labelKey = "CommonUI.Features.Label.Chat",
					route = "Chat"
				},
				{
					icon = "CirclePerson",
					id = "avatarLast",
					labelKey = "CommonUI.Features.Label.Me",
					route = "AvatarExperienceRoot"
				},
				{
					icon = "CirclePerson",
					id = "avatarApart",
					labelKey = "CommonUI.Features.Label.Me",
					route = "AvatarExperienceRoot",
					secondary = true
				}
			},
			containers = {
				HomeContainer = {
					initial = "Home",
					subtabs = {
						{
							id = "home",
							labelKey = "CommonUI.Features.Label.ForYou",
							route = "Home"
						},
						{
							id = "charts",
							labelKey = "CommonUI.Features.Label.Charts",
							route = "Games"
						}
					}
				},
				SearchResultsContainer = {
					initial = "SearchPage",
					subtabs = {
						{
							id = "top",
							labelKey = "Search.GlobalSearch.TopResultsLabel",
							route = "SearchPage"
						},
						{
							id = "games",
							labelKey = "CommonUI.Features.Label.Games",
							route = "SearchGamesPage"
						},
						{
							id = "people",
							labelKey = "CommonUI.Features.Label.Players",
							route = "SearchPeoplePage"
						}
					}
				}
			},
			routes = {
				Games = { region = "content" },
				GamesList = { region = "content" },
				Home = { region = "content" },
				Landing = { contextual = true },
				Startup = { contextual = true }
			}
		}
	end
})