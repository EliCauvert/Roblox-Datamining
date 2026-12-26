-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

return {
	VideoBlockingTelemetryConfig = {
		eventName = "EdpVideoPreviewBlockingStatus",
		description = "Telemetry about whether or not the video is blocked by manufacturer/device/max memory",
		backends = { "Points", "EventIngest" },
		lastUpdated = { 26, 3, 25 },
		throttlingPercentage = game:DefineFastInt("VideoBlockingTelemetryThrottleHundredthsPercent", 10000)
	},
	isInPipeDenyList = function(Text: string, Text1: string): boolean
		if not Text or not Text1 or Text1 == "" then
			return false
		end
		for i in Text1:gmatch("([^|]+)") do
			if typeof(i) == "string" and string.lower(i) == string.lower(Text) then
				return true
			end
		end
		return false
	end
}