local _ = script:FindFirstAncestor("MockBundledSduiPage").Parent

return table.freeze({
	adapter = "sdui",
	name = "MockBundledSduiPage",
	route = "MockBundledSduiPage",
	titleKey = "LuaAppsNext.MockBundledSduiPage.Title",
	data = {
		request = require(script.Parent.MockBundledSduiPageRequests).definitions.GetMockBundledSduiPage
	},
	layout = { composition = "discovery", content = "scroll" },
	sduiPage = {
		clientCapabilities = true,
		enableTemplateCache = true,
		responseType = "ProtobufJson",
		surfaceKey = "MockBundledSduiPage",
		proto = {
			package = "apppageplatform.home.home_page",
			request = "HomePageRequest",
			response = "HomePageResponse"
		}
	}
})