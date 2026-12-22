local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local JestGlobalsModule = require(SduiSharedContent.Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local PlayButtonInputsModule = require(SduiSharedContent.playButtonInputs)

local function props(AppPage, p1)
	local config = {
		universeId = "7",
		placeId = "70",
		sduiContext = { appPage = AppPage },
		analyticsContext = {
			analyticsData = { eventContext = "Probe" },
			ancestorAnalyticsData = {}
		}
	}
	local P1 = p1 or {}
	for i, value in P1 do
		config[i] = value
	end
	return config
end

DescribeFunction("SDUI PlayButton inputs", function()
	-- upvalues: ItFunction (copy), PlayButtonInputsModule (copy), props (copy), ExpectFunction (copy)
	ItFunction("SHOULD fit its content and use the default delay when the node sets neither", function()
		-- upvalues: PlayButtonInputsModule (upval), props (upval), ExpectFunction (upval)
		local FromPropsResult = PlayButtonInputsModule.fromProps((props("Home")))
		ExpectFunction(FromPropsResult.fillBehavior).toBe("Fit")
		ExpectFunction(FromPropsResult.fetchDelaySec).toBe(PlayButtonInputsModule.defaultFetchDelaySec)
		ExpectFunction(FromPropsResult.enableEarlyAccessState).toBe(false)
		ExpectFunction(FromPropsResult.analytics and FromPropsResult.analytics.eventContext).toBe("Probe")
		ExpectFunction(FromPropsResult.analytics and (FromPropsResult.analytics.gamePlayIntent and FromPropsResult.analytics.gamePlayIntent.placeId)).toBe("70")
	end)
	ItFunction("SHOULD map the wire delay, leave a hover variant unfitted and show early access on game details", function()
		-- upvalues: props (upval), PlayButtonInputsModule (upval), ExpectFunction (upval)
		local FromPropsResult = PlayButtonInputsModule.fromProps(props("GameDetail", { fetchDelayInSeconds = 0.5 }), { variant = "compact", isPlayableWhenLoading = true })
		ExpectFunction(FromPropsResult.fillBehavior).toBeNil()
		ExpectFunction(FromPropsResult.variant).toBe("compact")
		ExpectFunction(FromPropsResult.fetchDelaySec).toBe(0.5)
		ExpectFunction(FromPropsResult.enableEarlyAccessState).toBe(true)
		ExpectFunction(FromPropsResult.isPlayableWhenLoading).toBe(true)
	end)
end)