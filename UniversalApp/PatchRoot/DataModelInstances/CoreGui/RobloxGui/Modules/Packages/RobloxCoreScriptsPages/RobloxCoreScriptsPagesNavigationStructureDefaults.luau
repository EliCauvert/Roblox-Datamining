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
			containers = {},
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