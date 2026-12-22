local _ = script.Parent.Parent

return table.freeze({
	AvatarExperienceRoot = {
		level2a = "AvatarExperienceRoot",
		name = "AvatarExperienceRoot"
	},
	Build = { level2a = "Build", name = "Build" },
	Chat = { level2a = "Chat", name = "Chat" },
	DebugSettings = { name = "DebugSettings" },
	ExperienceDetail = {
		detail = "universeId",
		level2b = "ExperienceDetail",
		name = "ExperienceDetail"
	},
	GameFilterMenuPeekView = { name = "GameFilterMenuPeekView" },
	Games = { level2a = "Games", name = "Games" },
	GamesList = {
		detail = "sortId",
		level2b = "GamesList",
		name = "GamesList",
		byParameter = {
			parameter = "pageContext",
			identities = {
				Deeplink = {
					level2b = "DeeplinkGamesList",
					name = "DeeplinkGamesList"
				}
			}
		}
	},
	Home = { level2a = "Home", name = "Home" },
	Landing = { level2a = "Landing", name = "Landing" },
	Moments = { level2a = "Moments", name = "Moments" },
	SearchGamesPage = {
		detail = "searchUuid",
		level2b = "SearchPage",
		name = "SearchPage"
	},
	SearchPage = {
		detail = "searchUuid",
		level2b = "SearchPage",
		name = "SearchPage"
	},
	SearchPeoplePage = {
		detail = "searchUuid",
		level2b = "SearchPage",
		name = "SearchPage"
	},
	Startup = { level2a = "Startup", name = "Startup" }
})