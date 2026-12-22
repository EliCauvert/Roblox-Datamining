local _ = script.Parent.Parent

return table.freeze({
	create = function(_)
		return {
			initial = "ExperienceSurface",
			version = 1,
			bar = {
				{
					icon = "Compass",
					id = "experienceSurface",
					labelKey = "LuaAppsNext.ExperienceSurface.NavLabel",
					route = "ExperienceSurface"
				}
			},
			containers = {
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
				Startup = { contextual = true }
			}
		}
	end
})