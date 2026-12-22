return table.freeze({
	table.freeze({
		domain = "Notifications",
		load = function()
			return require(script.Parent.NotificationsTelemetry)
		end,
		events = table.freeze({
			nsOpenCTAShown = table.freeze({
				eventName = "nsOpenCTAShown",
				trigger = "timer",
				fields = table.freeze({
					count = "number",
					entryPoint = "string?",
					sendrVersion = "number",
					streamContext = "string"
				})
			}),
			nsOpenContent = table.freeze({
				eventName = "nsOpenContent",
				trigger = "tap",
				fields = table.freeze({
					countOfUnreadNotification = "number",
					entryPoint = "string?",
					sendrVersion = "number",
					streamContext = "string"
				})
			})
		})
	})
})