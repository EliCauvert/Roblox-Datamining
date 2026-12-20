return table.freeze({
	name = "MockSduiPage",
	route = "MockSduiPage",
	adapter = "sdui",
	data = {
		request = {
			name = "GetMockSduiPage",
			method = "POST",
			base = "apis",
			path = "/mock-sdui-page/v1/page",
			bodyField = "message",
			encoding = "protobuf",
			responseEncoding = "json"
		}
	},
	sduiPage = {
		surfaceKey = "MockSduiPage",
		enableTemplateCache = true,
		proto = {
			package = "apppageplatform.home.home_page",
			response = "HomePageResponse",
			request = "HomePageRequest"
		}
	}
})