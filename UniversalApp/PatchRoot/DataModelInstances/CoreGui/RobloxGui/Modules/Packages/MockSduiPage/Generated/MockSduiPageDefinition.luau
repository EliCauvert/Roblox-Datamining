local _ = script:FindFirstAncestor("MockSduiPage").Parent

return table.freeze({
	adapter = "sdui",
	name = "MockSduiPage",
	route = "MockSduiPage",
	titleKey = "LuaAppsNext.MockSduiPage.Title",
	data = {
		request = require(script.Parent.MockSduiPageRequests).definitions.GetMockSduiPage
	},
	layout = { composition = "discovery", content = "scroll" },
	sduiPage = {
		clientCapabilities = true,
		enableTemplateCache = true,
		responseType = "ProtobufJson",
		surfaceKey = "MockSduiPage",
		proto = {
			package = "apppageplatform.home.home_page",
			request = "HomePageRequest",
			response = "HomePageResponse"
		}
	}
})