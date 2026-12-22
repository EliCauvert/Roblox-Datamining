local _ = script:FindFirstAncestor("MockSduiSheet").Parent

return table.freeze({
	adapter = "sdui",
	name = "MockSduiSheet",
	route = "MockSduiSheet",
	titleKey = "LuaAppsNext.MockSduiSheet.Title",
	data = {
		request = require(script.Parent.MockSduiSheetRequests).definitions.GetMockSduiPage
	},
	layout = { composition = "none", content = "scroll" },
	sduiPage = {
		clientCapabilities = true,
		enableTemplateCache = true,
		responseType = "ProtobufJson",
		surfaceKey = "MockSduiSheet",
		proto = {
			package = "apppageplatform.home.home_page",
			request = "HomePageRequest",
			response = "HomePageResponse"
		}
	}
})