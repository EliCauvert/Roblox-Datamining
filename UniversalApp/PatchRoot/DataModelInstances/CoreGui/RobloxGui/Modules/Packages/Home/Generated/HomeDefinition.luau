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
			session_id = { session = true },
			topic_ids = { owned = true }
		},
		session = {
			prefetchPage = "Home",
			rotation = "perSend",
			commit = { requestIdField = "request_id" },
			getStore = function()
				-- upvalues: Parent (copy)
				return require(Parent.Games.Generated.StateStores.HomePageSessionStateStore).get()
			end,
			mirrorToHost = {
				metadataKey = "omniSessionId",
				page = "Home",
				requestIdKey = "requestId"
			}
		}
	},
	responseOptions = {
		itemRefresh = { entries = "entry_map", merged = { "content_pools" } }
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