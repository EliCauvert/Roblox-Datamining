local _ = script:FindFirstAncestor("MockTemplateApiPage").Parent
local MockTemplateApiPageRequestsModule = require(script.Parent.MockTemplateApiPageRequests)

return table.freeze({
	adapter = "sdui",
	name = "MockTemplateApiPage",
	route = "MockTemplateApiPage",
	titleKey = "LuaAppsNext.MockTemplateApiPage.Title",
	data = {
		request = MockTemplateApiPageRequestsModule.definitions.GetSduiTemplates
	},
	layout = { composition = "discovery", content = "scroll" },
	sduiPage = {
		clientCapabilities = true,
		enableTemplateCache = true,
		responseType = "Protobuf",
		surfaceKey = "MockTemplateApiPage",
		dataRequest = table.freeze({
			name = "MockTemplateApiPageData",
			data = table.freeze({
				request = MockTemplateApiPageRequestsModule.definitions.GetSortsMetadata
			})
		}),
		proto = {
			package = "apppageplatform.templates.template_api_messages",
			request = "GetTemplatesRequest",
			response = "GetTemplatesResponse"
		},
		templates = { displayLocation = "DISPLAY_LOCATION_HOME_SORT_DETAIL" }
	}
})