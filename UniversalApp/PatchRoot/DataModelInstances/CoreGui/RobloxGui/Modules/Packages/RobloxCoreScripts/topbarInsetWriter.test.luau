local Parent = script:FindFirstAncestor("RobloxCoreScripts").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local CreateRoseChromeViewModelModule = require(Parent.RoseChrome.createRoseChromeViewModel)
local SignalsModule = require(Parent.Signals)
local ShellErrorTelemetryModule = require(Parent.TelemetryFields.Generated.ShellErrorTelemetry)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeAllFunction: (any) -> () = JestGlobalsModule.beforeAll
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Flag = true
Jest.mock(script.Parent.hasInGameChromeSignalApi, function()
	-- upvalues: Flag (ref)
	return function()
		-- upvalues: Flag (upval)
		return Flag
	end
end)
local TopbarInsetWriterModule = require(script.Parent.topbarInsetWriter)
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
local GetServiceFunction = game.GetService
local List = {}
local Flag1 = false
local Flag2 = false
local Config = { left = 0, top = 0, right = 0, bottom = 0 }
local config = {
	GetGuiInset = function(_)
		-- upvalues: Config (ref)
		return Vector2.new(Config.left, Config.top), Vector2.new(Config.right, Config.bottom)
	end,
	SetGlobalGuiInset = function(_, Left, Top, Right, Bottom)
		-- upvalues: Flag2 (ref), Config (ref)
		if Flag2 then
			error("SetGlobalGuiInset failed")
		end
		Config = { left = Left, top = Top, right = Right, bottom = Bottom }
	end,
	SetTopbarInset = function(_, p1)
		-- upvalues: Flag1 (ref), List (ref)
		if Flag1 then
			error("SetTopbarInset failed")
		end
		table.insert(List, p1)
	end
}
BeforeAllFunction(function()
	-- upvalues: Jest (copy), config (copy), GetServiceFunction (copy)
	Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
		-- upvalues: config (upval), GetServiceFunction (upval)
		return if p1 == "GuiService" then config else GetServiceFunction(game, p1)
	end)
end)
AfterEachFunction(function()
	-- upvalues: Flag (ref), Config (ref), List (ref), Flag1 (ref), Flag2 (ref)
	Flag = true
	Config = { left = 0, top = 0, right = 0, bottom = 0 }
	List = {}
	Flag1 = false
	Flag2 = false
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)
DescribeFunction("topbarInsetWriter", function()
	-- upvalues: ItFunction (copy), Callback (copy), Config (ref), TopbarInsetWriterModule (copy), CreateRoseChromeViewModelModule (copy), CreateTestDisplayStoreModule (copy), ExpectFunction (copy), List (ref), SignalsModule (copy), Flag (ref), Flag1 (ref), Flag2 (ref), ShellErrorTelemetryModule (copy)
	ItFunction("sets the global gui inset as lua-apps' top bar script does, keeping the engine's other sides", function()
		-- upvalues: Callback (upval), Config (upval), TopbarInsetWriterModule (upval), CreateRoseChromeViewModelModule (upval), CreateTestDisplayStoreModule (upval), ExpectFunction (upval), List (upval)
		Callback()
		Config = { left = 3, top = 0, right = 5, bottom = 7 }
		local PbarInsetWriterModule: () -> () = TopbarInsetWriterModule(CreateRoseChromeViewModelModule(), CreateTestDisplayStoreModule({ viewport = Vector2.new(1280, 720) }))
		ExpectFunction(Config).toEqual({ left = 3, top = 58, right = 5, bottom = 7 })
		ExpectFunction(List[#List].Height).toBe(58)
		PbarInsetWriterModule()
	end)
	ItFunction("puts the global gui inset back as it found it when stopped", function()
		-- upvalues: Callback (upval), Config (upval), TopbarInsetWriterModule (upval), CreateRoseChromeViewModelModule (upval), CreateTestDisplayStoreModule (upval), ExpectFunction (upval)
		Callback()
		Config = { left = 3, top = 4, right = 5, bottom = 7 }
		local PbarInsetWriterModule: () -> () = TopbarInsetWriterModule(CreateRoseChromeViewModelModule(), CreateTestDisplayStoreModule({ viewport = Vector2.new(1280, 720) }))
		ExpectFunction(Config.top).toBe(58)
		PbarInsetWriterModule()
		ExpectFunction(Config).toEqual({ left = 3, top = 4, right = 5, bottom = 7 })
	end)
	ItFunction("sets the widest gap between the chrome's areas, as tall as the gui inset, and again on a change", function()
		-- upvalues: Callback (upval), CreateTestDisplayStoreModule (upval), CreateRoseChromeViewModelModule (upval), TopbarInsetWriterModule (upval), ExpectFunction (upval), List (upval)
		Callback()
		local TestDisplayStoreModule = CreateTestDisplayStoreModule({ viewport = Vector2.new(1280, 720) })
		local RoseChromeViewModelModule = CreateRoseChromeViewModelModule()
		local PbarInsetWriterModule: () -> () = TopbarInsetWriterModule(RoseChromeViewModelModule, TestDisplayStoreModule)
		ExpectFunction(List[#List]).toEqual(Rect.new(0, 0, 1280, 58))
		RoseChromeViewModelModule.reportKeepOutArea("Pill", Vector2.new(16, 8), Vector2.new(128, 40))
		RoseChromeViewModelModule.reportKeepOutArea("TopRight", Vector2.new(900, 8), Vector2.new(364, 40))
		ExpectFunction(List[#List]).toEqual(Rect.new(144, 0, 900, 58))
		RoseChromeViewModelModule.removeKeepOutArea("TopRight")
		ExpectFunction(List[#List]).toEqual(Rect.new(144, 0, 1280, 58))
		TestDisplayStoreModule.setViewportSize(Vector2.new(1000, 720))
		ExpectFunction(List[#List]).toEqual(Rect.new(144, 0, 1000, 58))
		PbarInsetWriterModule()
		ExpectFunction(List[#List]).toEqual(Rect.new(0, 0, 0, 0))
		local CountList = #List
		RoseChromeViewModelModule.removeKeepOutArea("Pill")
		ExpectFunction(#List).toBe(CountList)
	end)
	ItFunction("follows a UI scale change alone, the topbar inset as tall as the gui inset", function()
		-- upvalues: Callback (upval), SignalsModule (upval), CreateTestDisplayStoreModule (upval), TopbarInsetWriterModule (upval), CreateRoseChromeViewModelModule (upval), ExpectFunction (upval), List (upval), Config (upval)
		Callback()
		local Signal, Signal2 = SignalsModule.createSignal(1)
		local Copy = table.clone(CreateTestDisplayStoreModule({ viewport = Vector2.new(1280, 720) }))
		Copy.getUIScale = Signal
		local PbarInsetWriterModule: () -> () = TopbarInsetWriterModule(CreateRoseChromeViewModelModule(), Copy)
		ExpectFunction(List[#List].Height).toBe(58)
		Signal2(2)
		ExpectFunction(Config.top).toBe(116)
		ExpectFunction(List[#List].Height).toBe(116)
		PbarInsetWriterModule()
	end)
	ItFunction("never sets it where the engine lacks InGameChromeSignalAPI", function()
		-- upvalues: Callback (upval), Flag (upval), CreateRoseChromeViewModelModule (upval), TopbarInsetWriterModule (upval), CreateTestDisplayStoreModule (upval), ExpectFunction (upval), List (upval)
		Callback()
		Flag = false
		local RoseChromeViewModelModule = CreateRoseChromeViewModelModule()
		local PbarInsetWriterModule: () -> () = TopbarInsetWriterModule(RoseChromeViewModelModule, CreateTestDisplayStoreModule())
		RoseChromeViewModelModule.reportKeepOutArea("Pill", Vector2.new(16, 8), Vector2.new(128, 40))
		ExpectFunction(#List).toBe(0)
		PbarInsetWriterModule()
		ExpectFunction(#List).toBe(0)
	end)
	ItFunction("reports a throwing SetTopbarInset and keeps running", function()
		-- upvalues: Callback (upval), Flag1 (upval), CreateRoseChromeViewModelModule (upval), TopbarInsetWriterModule (upval), CreateTestDisplayStoreModule (upval), ExpectFunction (upval), List (upval)
		local CallbackResult = Callback()
		Flag1 = true
		local RoseChromeViewModelModule = CreateRoseChromeViewModelModule()
		local PbarInsetWriterModule: () -> () = TopbarInsetWriterModule(RoseChromeViewModelModule, CreateTestDisplayStoreModule())
		ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(1)
		Flag1 = false
		RoseChromeViewModelModule.reportKeepOutArea("Pill", Vector2.new(16, 8), Vector2.new(128, 40))
		ExpectFunction(#List).toBe(1)
		PbarInsetWriterModule()
	end)
	ItFunction("reports a throwing SetGlobalGuiInset and keeps running", function()
		-- upvalues: Callback (upval), Flag2 (upval), CreateRoseChromeViewModelModule (upval), ExpectFunction (upval), TopbarInsetWriterModule (upval), CreateTestDisplayStoreModule (upval), ShellErrorTelemetryModule (upval), List (upval)
		local CallbackResult = Callback()
		Flag2 = true
		local RoseChromeViewModelModule = CreateRoseChromeViewModelModule()
		local Callback1: () -> () = nil
		ExpectFunction(function()
			-- upvalues: Callback1 (ref), TopbarInsetWriterModule (upval), RoseChromeViewModelModule (copy), CreateTestDisplayStoreModule (upval)
			Callback1 = TopbarInsetWriterModule(RoseChromeViewModelModule, CreateTestDisplayStoreModule())
		end).never.toThrow()
		local TakeReportedErrorsResult = CallbackResult.takeReportedErrors()
		ExpectFunction(#TakeReportedErrorsResult).toBe(1)
		ExpectFunction(TakeReportedErrorsResult[1]).toContain("SetGlobalGuiInset failed")
		local ErrorKinds = {}
		
		for _, value in CallbackResult.recorded.telemetry do
			if value.config.eventName == ShellErrorTelemetryModule.eventNames.LuaAppShell_Error then
				local Data = value.data
				local CustomFields = if Data == nil then nil else Data.customFields
				
				if CustomFields ~= nil then
					table.insert(ErrorKinds, CustomFields.errorKind)
				end
			end
		end
		ExpectFunction(ErrorKinds).toEqual({ "setGlobalGuiInset" })
		RoseChromeViewModelModule.reportKeepOutArea("Pill", Vector2.new(16, 8), Vector2.new(128, 40))
		ExpectFunction(#List).toBeGreaterThan(0)
		
		if Callback1 ~= nil then
			Callback1()
		end
	end)
end)