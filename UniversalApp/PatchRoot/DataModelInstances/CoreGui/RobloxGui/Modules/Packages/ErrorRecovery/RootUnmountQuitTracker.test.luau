local Parent = script:FindFirstAncestor("ErrorRecovery").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local v1 = require(Parent.Dev.EngineSignalsDev.createFakeEngineSignals)()
v1.engineFeatures.LuaAppRootUnmountRecordStorageKey = true
JestGlobalsModule.jest.mock(Parent.EngineSignals.engineMembers, function()
	-- upvalues: v1 (copy)
	return v1.module
end)
local AfterEach = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local ErrorRecoveryTelemetryModule = require(script.Parent.Generated.ErrorRecoveryTelemetry)
local GetErrorRecoveryModule = require(Parent.ErrorRecovery.getErrorRecovery)
local RootUnmountQuitTrackerModule = require(script.Parent.RootUnmountQuitTracker)
local Callback = FakeRuntimeHostsModule(AfterEach)

local function timingEvents(p1)
	-- upvalues: ErrorRecoveryTelemetryModule (copy)
	local List = {}
	
	for _, value in p1.recorded.telemetry do
		if value.config.eventName == ErrorRecoveryTelemetryModule.eventNames.luaAppRootUnmountQuitTiming then
			table.insert(List, value.data.customFields)
		end
	end
	return List
end

local function _(p2, p3)
	-- upvalues: Callback (copy)
	local CallbackResult = Callback()
	
	for i, storageValue in p2.storageValues do
		CallbackResult.storageValues[i] = storageValue
	end
	CallbackResult.setWallTimeMillis(p3)
	
	return CallbackResult
end

ItFunction("records the unmount, beats, stamps the hide, and reports it once on the next launch", function()
	-- upvalues: Callback (copy), RootUnmountQuitTrackerModule (copy), timingEvents (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	CallbackResult.setWallTimeMillis(1000)
	local RootUnmountQuitTrackerModuleResult = RootUnmountQuitTrackerModule(CallbackResult)
	RootUnmountQuitTrackerModuleResult.recordUnmount({ trigger = "boundary", restart = "claimed" })
	CallbackResult.setWallTimeMillis(2000)
	CallbackResult.advance(1)
	CallbackResult.setWallTimeMillis(2500)
	CallbackResult.emit("hide")
	RootUnmountQuitTrackerModuleResult.stop()
	local CallbackResult1 = Callback()
	
	for i, storageValue in CallbackResult.storageValues do
		CallbackResult1.storageValues[i] = storageValue
	end
	CallbackResult1.setWallTimeMillis(10000)
	local RootUnmountQuitTrackerModuleResult1 = RootUnmountQuitTrackerModule(CallbackResult1)
	RootUnmountQuitTrackerModuleResult1.reportPreviousUnmount()
	RootUnmountQuitTrackerModuleResult1.reportPreviousUnmount()
	local TimingEventsResult = timingEvents(CallbackResult1)
	ExpectFunction(#TimingEventsResult).toBe(1)
	ExpectFunction(TimingEventsResult[1]).toMatchObject({
		msUnmountToLastAlive = 1000,
		msUnmountToHidden = 1500,
		msUnmountToRelaunch = 9000,
		wasHidden = 1,
		heartbeatCapped = 0,
		isSameSession = 1,
		trigger = "boundary",
		restart = "claimed"
	})
	ExpectFunction(CallbackResult1.storageValues.LuaAppRootUnmountRecord).toBeNil()
end)
ItFunction("keeps the boundary's record over the root unmount that follows it", function()
	-- upvalues: Callback (copy), RootUnmountQuitTrackerModule (copy), ExpectFunction (copy), timingEvents (copy)
	local CallbackResult = Callback()
	CallbackResult.setWallTimeMillis(1000)
	local RootUnmountQuitTrackerModuleResult = RootUnmountQuitTrackerModule(CallbackResult)
	RootUnmountQuitTrackerModuleResult.recordUnmount({ trigger = "boundary", restart = "cooldown" })
	CallbackResult.setWallTimeMillis(1500)
	RootUnmountQuitTrackerModuleResult.recordUnmount({ trigger = "root_unmount" })
	RootUnmountQuitTrackerModuleResult.stop()
	local CallbackResult1 = Callback()
	
	for i, storageValue in CallbackResult.storageValues do
		CallbackResult1.storageValues[i] = storageValue
	end
	CallbackResult1.setWallTimeMillis(3000)
	RootUnmountQuitTrackerModule(CallbackResult1).reportPreviousUnmount()
	ExpectFunction(timingEvents(CallbackResult1)[1]).toMatchObject({
		trigger = "boundary",
		restart = "cooldown",
		msUnmountToRelaunch = 2000
	})
end)
ItFunction("reports the previous unmount at the root's first mount, and a launch that dies before mounting reports nothing", function()
	-- upvalues: Callback (copy), RootUnmountQuitTrackerModule (copy), GetErrorRecoveryModule (copy), ExpectFunction (copy), timingEvents (copy)
	local CallbackResult = Callback()
	CallbackResult.setWallTimeMillis(1000)
	local RootUnmountQuitTrackerModuleResult = RootUnmountQuitTrackerModule(CallbackResult)
	RootUnmountQuitTrackerModuleResult.recordUnmount({ trigger = "root_unmount" })
	RootUnmountQuitTrackerModuleResult.stop()
	local CallbackResult1 = Callback()
	
	for i, storageValue in CallbackResult.storageValues do
		CallbackResult1.storageValues[i] = storageValue
	end
	CallbackResult1.setWallTimeMillis(5000)
	GetErrorRecoveryModule().startupCaught("seeded bootstrap throw")
	CallbackResult1.advance(0)
	ExpectFunction(#timingEvents(CallbackResult1)).toBe(0)
	ExpectFunction(#CallbackResult1.takeReportedErrors()).toBe(1)
	local CallbackResult2 = Callback()
	
	for i1, storageValue1 in CallbackResult.storageValues do
		CallbackResult2.storageValues[i1] = storageValue1
	end
	CallbackResult2.setWallTimeMillis(5000)
	GetErrorRecoveryModule().rootMounted()
	GetErrorRecoveryModule().rootMounted()
	local TimingEventsResult = timingEvents(CallbackResult2)
	ExpectFunction(#TimingEventsResult).toBe(1)
	ExpectFunction(TimingEventsResult[1]).toMatchObject({ trigger = "root_unmount", msUnmountToRelaunch = 4000 })
end)
ItFunction("reports a record save the storage refuses to the host and does not throw into the unmount", function()
	-- upvalues: Callback (copy), RootUnmountQuitTrackerModule (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	CallbackResult.setWallTimeMillis(1000)
	CallbackResult.set.storageRefusal("quota full")
	local RootUnmountQuitTrackerModuleResult = RootUnmountQuitTrackerModule(CallbackResult)
	ExpectFunction(function()
		-- upvalues: RootUnmountQuitTrackerModuleResult (copy)
		RootUnmountQuitTrackerModuleResult.recordUnmount({ trigger = "root_unmount" })
	end).never.toThrow()
	RootUnmountQuitTrackerModuleResult.stop()
	local TakeReportedErrorsResult = CallbackResult.takeReportedErrors()
	ExpectFunction(#TakeReportedErrorsResult).toBe(1)
	ExpectFunction(TakeReportedErrorsResult[1]).toContain("quota full")
end)
ItFunction("sends a previous unmount only once its record is cleared, so a refused clear never repeats the event", function()
	-- upvalues: Callback (copy), RootUnmountQuitTrackerModule (copy), ExpectFunction (copy), timingEvents (copy)
	local CallbackResult = Callback()
	CallbackResult.setWallTimeMillis(1000)
	local RootUnmountQuitTrackerModuleResult = RootUnmountQuitTrackerModule(CallbackResult)
	RootUnmountQuitTrackerModuleResult.recordUnmount({ trigger = "root_unmount" })
	RootUnmountQuitTrackerModuleResult.stop()
	local CallbackResult1 = CallbackResult
	
	for i = 1, 2 do
		local CallbackResult2 = CallbackResult1
		local ScaledI = i * 5000
		CallbackResult1 = Callback()
		
		for i1, storageValue in CallbackResult2.storageValues do
			CallbackResult1.storageValues[i1] = storageValue
		end
		CallbackResult1.setWallTimeMillis(ScaledI)
		CallbackResult1.set.storageRefusal("quota full")
		local RootUnmountQuitTrackerModuleResult1 = RootUnmountQuitTrackerModule(CallbackResult1)
		ExpectFunction(function()
			-- upvalues: RootUnmountQuitTrackerModuleResult1 (copy)
			RootUnmountQuitTrackerModuleResult1.reportPreviousUnmount()
		end).never.toThrow()
		ExpectFunction(#timingEvents(CallbackResult1)).toBe(0)
		local TakeReportedErrorsResult = CallbackResult1.takeReportedErrors()
		ExpectFunction(#TakeReportedErrorsResult).toBeGreaterThan(0)
		ExpectFunction(TakeReportedErrorsResult[1]).toContain("quota full")
		RootUnmountQuitTrackerModuleResult1.stop()
	end
	local CallbackResult3 = Callback()
	
	for i2, storageValue1 in CallbackResult1.storageValues do
		CallbackResult3.storageValues[i2] = storageValue1
	end
	CallbackResult3.setWallTimeMillis(20000)
	local RootUnmountQuitTrackerModuleResult1 = RootUnmountQuitTrackerModule(CallbackResult3)
	RootUnmountQuitTrackerModuleResult1.reportPreviousUnmount()
	ExpectFunction(#timingEvents(CallbackResult3)).toBe(1)
	RootUnmountQuitTrackerModuleResult1.reportPreviousUnmount()
	ExpectFunction(#timingEvents(CallbackResult3)).toBe(1)
	RootUnmountQuitTrackerModuleResult1.stop()
end)
ItFunction("a storage that throws on read is reported, never thrown, in the heartbeat and the hide callback", function()
	-- upvalues: Callback (copy), RootUnmountQuitTrackerModule (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	CallbackResult.setWallTimeMillis(1000)
	local RootUnmountQuitTrackerModuleResult = RootUnmountQuitTrackerModule(CallbackResult)
	RootUnmountQuitTrackerModuleResult.recordUnmount({ trigger = "root_unmount" })
	CallbackResult.takeReportedErrors()
	CallbackResult.set.storageReadRefusal("storage gone")
	CallbackResult.setWallTimeMillis(2000)
	ExpectFunction(function()
		-- upvalues: CallbackResult (copy)
		CallbackResult.advance(1)
	end).never.toThrow()
	local TakeReportedErrorsResult = CallbackResult.takeReportedErrors()
	ExpectFunction(#TakeReportedErrorsResult).toBe(1)
	ExpectFunction(TakeReportedErrorsResult[1]).toContain("storage gone")
	ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(0)
	CallbackResult.advance(1)
	ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(1)
	ExpectFunction(function()
		-- upvalues: CallbackResult (copy)
		CallbackResult.emit("hide")
	end).never.toThrow()
	ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(1)
	RootUnmountQuitTrackerModuleResult.stop()
end)
ItFunction("sends the previous unmount once when the clear is accepted but a later read of the storage fails", function()
	-- upvalues: Callback (copy), RootUnmountQuitTrackerModule (copy), ExpectFunction (copy), timingEvents (copy)
	local CallbackResult = Callback()
	CallbackResult.setWallTimeMillis(1000)
	local RootUnmountQuitTrackerModuleResult = RootUnmountQuitTrackerModule(CallbackResult)
	RootUnmountQuitTrackerModuleResult.recordUnmount({ trigger = "root_unmount" })
	RootUnmountQuitTrackerModuleResult.stop()
	local CallbackResult1 = Callback()
	
	for i, storageValue in CallbackResult.storageValues do
		CallbackResult1.storageValues[i] = storageValue
	end
	CallbackResult1.setWallTimeMillis(5000)
	CallbackResult1.set.storageReadRefusal("storage gone", 1)
	local RootUnmountQuitTrackerModuleResult1 = RootUnmountQuitTrackerModule(CallbackResult1)
	RootUnmountQuitTrackerModuleResult1.reportPreviousUnmount()
	RootUnmountQuitTrackerModuleResult1.stop()
	ExpectFunction(#timingEvents(CallbackResult1)).toBe(1)
	CallbackResult1.set.storageReadRefusal(nil)
	ExpectFunction(CallbackResult1.storageValues.LuaAppRootUnmountRecord).toBeNil()
	local CallbackResult2 = Callback()
	
	for i1, storageValue1 in CallbackResult1.storageValues do
		CallbackResult2.storageValues[i1] = storageValue1
	end
	CallbackResult2.setWallTimeMillis(9000)
	local RootUnmountQuitTrackerModuleResult2 = RootUnmountQuitTrackerModule(CallbackResult2)
	RootUnmountQuitTrackerModuleResult2.reportPreviousUnmount()
	ExpectFunction(#timingEvents(CallbackResult2)).toBe(0)
	RootUnmountQuitTrackerModuleResult2.stop()
end)
ItFunction("sends the previous unmount when its clear is accepted, though an earlier save on the same record was refused", function()
	-- upvalues: Callback (copy), RootUnmountQuitTrackerModule (copy), ExpectFunction (copy), timingEvents (copy)
	local CallbackResult = Callback()
	CallbackResult.setWallTimeMillis(1000)
	local RootUnmountQuitTrackerModuleResult = RootUnmountQuitTrackerModule(CallbackResult)
	RootUnmountQuitTrackerModuleResult.recordUnmount({ trigger = "root_unmount" })
	RootUnmountQuitTrackerModuleResult.stop()
	local CallbackResult1 = Callback()
	
	for i, storageValue in CallbackResult.storageValues do
		CallbackResult1.storageValues[i] = storageValue
	end
	CallbackResult1.setWallTimeMillis(5000)
	CallbackResult1.set.storageRefusal("quota full", true)
	local RootUnmountQuitTrackerModuleResult1 = RootUnmountQuitTrackerModule(CallbackResult1)
	RootUnmountQuitTrackerModuleResult1.recordUnmount({ trigger = "root_unmount" })
	RootUnmountQuitTrackerModuleResult1.reportPreviousUnmount()
	RootUnmountQuitTrackerModuleResult1.stop()
	ExpectFunction(#timingEvents(CallbackResult1)).toBe(1)
	ExpectFunction(#CallbackResult1.takeReportedErrors()).toBe(1)
end)