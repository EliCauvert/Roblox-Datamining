local Parent = script:FindFirstAncestor("GamePlayButton").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEach = JestGlobalsModule.afterEach
local BeforeAllFunction: (any) -> () = JestGlobalsModule.beforeAll
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local v1 = require(Parent.Dev.EngineSignalsDev.createFakeEngineSignals)()
v1.engineFeatures.CanPerformBinaryUpdateEnabled = true
Jest.mock(Parent.EngineSignals.engineMembers, function()
	-- upvalues: v1 (copy)
	return v1.module
end)
local HandleUpdateCheckModule = require(script.Parent.handleUpdateCheck)
local Callback = FakeRuntimeHostsModule(AfterEach)
local Available = nil
local Flag = true
local GetServiceFunction = game.GetService
BeforeAllFunction(function()
	-- upvalues: Jest (copy), Flag (ref), Available (ref), GetServiceFunction (copy)
	Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
		-- upvalues: Flag (upval), Available (upval), GetServiceFunction (upval)
		return if p1 == "AppUpdateService" then {
			CanPerformBinaryUpdate = function()
				-- upvalues: Flag (upval)
				return Flag
			end,
			CheckForUpdate = function(_, Callback: (any) -> ())
				-- upvalues: Available (upval)
				if Available == nil then
					error("failed")
				end
				Callback(Available)
			end
		} else GetServiceFunction(game, p1)
	end)
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)

local function run()
	-- upvalues: HandleUpdateCheckModule (copy)
	return HandleUpdateCheckModule.run({}, {}, nil)
end

local function _(p1, Method): number
	local Count = 0
	
	for _, call in p1.calls do
		if call.method == Method then
			Count += 1
		end
	end
	return Count
end

DescribeFunction("handleUpdateCheck", function()
	-- upvalues: ItFunction (copy), Callback (copy), Flag (ref), Available (ref), ExpectFunction (copy), HandleUpdateCheckModule (copy), run (copy)
	ItFunction("SHOULD stop with the placeholder when an update is available, and continue otherwise", function()
		-- upvalues: Callback (upval), Flag (upval), Available (upval), ExpectFunction (upval), HandleUpdateCheckModule (upval), run (upval)
		local CallbackResult = Callback()
		Flag = true
		Available = Enum.AppUpdateStatus.Available
		ExpectFunction(HandleUpdateCheckModule.run({}, {}, nil):expect()).toBe("stop")
		local Count = 0
		
		for _, call in CallbackResult.calls do
			if call.method == "showDialog" then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(1)
		Available = Enum.AppUpdateStatus.NotAvailable
		ExpectFunction(HandleUpdateCheckModule.run({}, {}, nil):expect()).toBe("continue")
		Flag = false
		Available = Enum.AppUpdateStatus.Available
		ExpectFunction(run()).toBe("continue")
	end)
	ItFunction("SHOULD show the networking error Snackbar and stop when the check fails", function()
		-- upvalues: Callback (upval), Flag (upval), Available (upval), ExpectFunction (upval), HandleUpdateCheckModule (upval)
		local CallbackResult = Callback()
		Flag = true
		Available = nil
		ExpectFunction(HandleUpdateCheckModule.run({}, {}, nil):expect()).toBe("stop")
		local Count = 0
		
		for _, call in CallbackResult.calls do
			if call.method == "showSnackbar" then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(1)
	end)
end)