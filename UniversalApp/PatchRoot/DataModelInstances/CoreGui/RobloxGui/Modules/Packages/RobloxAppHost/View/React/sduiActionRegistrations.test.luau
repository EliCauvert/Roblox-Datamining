local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)

local function skipsDefaultActionReport(FFlagSduiActionsUpdateFiresOwnTelemetry)
	-- upvalues: DefaultHostFlagsModule (copy), Callback (copy), Parent (copy)
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult.FFlagSduiActionsUpdateFiresOwnTelemetry = FFlagSduiActionsUpdateFiresOwnTelemetry
	Callback({ flags = DefaultHostFlagsModuleResult })
	require(Parent.AppSdui.Generated.SduiTypeRegistrations)()
	local v1 = require(Parent.SduiBuilder.getSduiActionHandlerRegistry)()
	local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
	
	return {
		OpenGameDetails = v1.get(SduiActionTypeModule.OpenGameDetails).skipDefaultActionReport,
		OpenSeeAll = v1.get(SduiActionTypeModule.OpenSeeAll).skipDefaultActionReport
	}
end

DescribeFunction("SDUI action registrations", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), skipsDefaultActionReport (copy)
	ItFunction("SHOULD skip the default action report of OpenGameDetails and OpenSeeAll with the flag on", function()
		-- upvalues: ExpectFunction (upval), skipsDefaultActionReport (upval)
		ExpectFunction((skipsDefaultActionReport(true))).toEqual({ OpenGameDetails = true, OpenSeeAll = true })
	end)
	ItFunction("SHOULD not skip it with the flag off", function()
		-- upvalues: ExpectFunction (upval), skipsDefaultActionReport (upval)
		ExpectFunction((skipsDefaultActionReport(false))).toEqual({ OpenGameDetails = false, OpenSeeAll = false })
	end)
end)