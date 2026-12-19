local Parent = script:FindFirstAncestor("Home").Parent

return table.freeze({
	adapter = "sdui",
	name = "Home",
	route = "Home",
	testId = "--page-home",
	titleKey = "CommonUI.Features.Label.Home",
	data = {
		request = require(script.Parent.HomeRequests).definitions.GetHomePage
	},
	layout = { composition = "discovery", content = "scroll" },
	requestOptions = {
		requestFields = {
			contextual_features = { owned = true },
			session_id = { session = true }
		},
		session = {
			rotation = "perSend",
			getStore = function()
				-- upvalues: Parent (copy)
				return require(Parent.Games.Generated.StateStores.HomePageSessionStateStore).get()
			end
		}
	},
	sduiPage = {
		clientCapabilities = true,
		configKey = "Home",
		enableTemplateCache = true,
		responseType = "Protobuf",
		surfaceKey = "Home",
		proto = {
			package = "apppageplatform.home.home_page",
			request = "HomePageRequest",
			response = "HomePageResponse"
		}
	}
})