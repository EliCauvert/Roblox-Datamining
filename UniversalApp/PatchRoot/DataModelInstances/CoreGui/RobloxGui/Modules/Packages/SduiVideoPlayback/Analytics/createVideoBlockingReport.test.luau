local SduiVideoPlayback = script:FindFirstAncestor("SduiVideoPlayback")
local Parent = SduiVideoPlayback.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local VideoPlaybackTelemetryModule = require(SduiVideoPlayback.Generated.VideoPlaybackTelemetry)
local CreateVideoBlockingReportModule = require(script.Parent.createVideoBlockingReport)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
ItFunction("sends the gate's findings with the page and the experience", function()
	-- upvalues: Callback (copy), CreateVideoBlockingReportModule (copy), ExpectFunction (copy), VideoPlaybackTelemetryModule (copy)
	local CallbackResult = Callback()
	CreateVideoBlockingReportModule("Home", "11")({
		isBlockedByManufacturer = false,
		isBlockedByDevice = nil,
		isBlockedByMaxMemory = nil,
		isBlockedByAvailableRam = true,
		availableRam = 512
	})
	local TelemetryEntry = CallbackResult.recorded.telemetry[1]
	ExpectFunction(TelemetryEntry.config.eventName).toBe(VideoPlaybackTelemetryModule.edpVideoPreviewBlockingStatusConfig().eventName)
	ExpectFunction(TelemetryEntry.data.customFields).toEqual({
		pageContext = "Home",
		universeId = "11",
		isBlockedByManufacturer = false,
		isBlockedByAvailableRam = true,
		availableRam = 512
	})
end)