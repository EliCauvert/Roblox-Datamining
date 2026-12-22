local Parent = script:FindFirstAncestor("Adaptivity").Parent
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ParityCostsModule = require(Parent.Dev.PageRuntimeDev.Generated.ParityCosts)
local SignalsModule = require(Parent.Signals)
local AssertWithinCostModule = require(Parent.Dev.PageRuntimeDev.assertWithinCost)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeAllFunction: (any) -> () = JestGlobalsModule.beforeAll
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local CreateUIScaleOptionsModule = require(script.Parent.createUIScaleOptions)
local GetServiceFunction = game.GetService
local t = {}
BeforeAllFunction(function()
	-- upvalues: Jest (copy), t (ref), GetServiceFunction (copy)
	Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
		-- upvalues: t (upval), GetServiceFunction (upval)
		local Entry = t[p1]
		
		return if Entry == nil then GetServiceFunction(game, p1) else Entry
	end)
end)
AfterEachFunction(function()
	-- upvalues: t (ref)
	t = {}
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)

local function snapshot(SavedHundredths, SelectedIndex)
	return {
		autoHundredths = 100,
		defaultIndex = 2,
		values = { 75, 100, 125 },
		enabled = { true, true, true },
		savedHundredths = SavedHundredths,
		selectedIndex = SelectedIndex
	}
end

local function fakeEngine()
	-- upvalues: snapshot (copy), t (ref)
	local BindableEvent = Instance.new("BindableEvent")
	local BindableEvent1 = Instance.new("BindableEvent")
	local BindableEvent2 = Instance.new("BindableEvent")
	local Written = {}
	local Connects = { count = 0 }
	
	local function _(p1)
		-- upvalues: Connects (copy)
		return {
			Connect = function(_, Callback)
				-- upvalues: Connects (upval), p1 (copy)
				Connects.count += 1
				
				return p1.Event:Connect(Callback)
			end
		}
	end
	
	local config = {
		connects = Connects,
		current = snapshot(0, 2),
		written = Written,
		settingsChanged = BindableEvent,
		cameraChanged = BindableEvent1,
		viewportChanged = BindableEvent2
	}
	local Workspace = {
		CurrentCamera = {
			GetPropertyChangedSignal = function()
				-- upvalues: BindableEvent2 (copy), Connects (copy)
				return {
					Connect = function(_, Callback)
						-- upvalues: Connects (upval), BindableEvent2 (copy)
						Connects.count += 1
						
						return BindableEvent2.Event:Connect(Callback)
					end
				}
			end
		},
		GetPropertyChangedSignal = function()
			-- upvalues: BindableEvent1 (copy), Connects (copy)
			return {
				Connect = function(_, Callback)
					-- upvalues: Connects (upval), BindableEvent1 (copy)
					Connects.count += 1
					
					return BindableEvent1.Event:Connect(Callback)
				end
			}
		end
	}
	t = {
		GuiService = {
			GetUIScaleOptions = function()
				-- upvalues: config (copy)
				return config.current
			end,
			SetUIScaleMultiplier = function(_, p1)
				-- upvalues: Written (copy)
				table.insert(Written, p1)
			end
		},
		Workspace = Workspace
	}
	
	return config, {
		GetPropertyChangedSignal = function()
			-- upvalues: BindableEvent (copy), Connects (copy)
			return {
				Connect = function(_, Callback)
					-- upvalues: Connects (upval), BindableEvent (copy)
					Connects.count += 1
					
					return BindableEvent.Event:Connect(Callback)
				end
			}
		end
	}, Workspace
end

local function _(p1)
	local Options = p1.getOptions(false)
	
	return if Options == nil then nil else Options.selectedIndex
end

DescribeFunction("createUIScaleOptions", function()
	-- upvalues: ItFunction (copy), fakeEngine (copy), CreateUIScaleOptionsModule (copy), ExpectFunction (copy), SignalsModule (copy), snapshot (copy), DeliverSignalsModule (copy)
	ItFunction("reads the options when built and re-reads them on each trigger while connected", function()
		-- upvalues: fakeEngine (upval), CreateUIScaleOptionsModule (upval), ExpectFunction (upval), SignalsModule (upval), snapshot (upval), DeliverSignalsModule (upval)
		local FakeEngineResult, FakeEngineResult2, FakeEngineResult3 = fakeEngine()
		local UIScaleOptionsModule = CreateUIScaleOptionsModule(FakeEngineResult2)
		local Options = UIScaleOptionsModule.getOptions(false)
		ExpectFunction(if Options == nil then nil else Options.selectedIndex).toBe(2)
		local Count = 0
		local Effect: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: UIScaleOptionsModule (copy), Count (ref)
			UIScaleOptionsModule.getOptions(p1)
			Count += 1
		end)
		local ConnectResult: () -> () = UIScaleOptionsModule.connect()
		ExpectFunction(Count).toBe(1)
		FakeEngineResult.current = snapshot(125, 3)
		FakeEngineResult.settingsChanged:Fire()
		DeliverSignalsModule()
		local Options1 = UIScaleOptionsModule.getOptions(false)
		ExpectFunction(if Options1 == nil then nil else Options1.selectedIndex).toBe(3)
		ExpectFunction(Count).toBe(2)
		FakeEngineResult.current = snapshot(125, 3)
		FakeEngineResult.viewportChanged:Fire()
		DeliverSignalsModule()
		ExpectFunction(Count).toBe(2)
		FakeEngineResult.current = snapshot(125, 1)
		FakeEngineResult.viewportChanged:Fire()
		DeliverSignalsModule()
		local Options2 = UIScaleOptionsModule.getOptions(false)
		ExpectFunction(if Options2 == nil then nil else Options2.selectedIndex).toBe(1)
		local BindableEvent = Instance.new("BindableEvent")
		FakeEngineResult3.CurrentCamera = {
			GetPropertyChangedSignal = function()
				-- upvalues: BindableEvent (copy)
				return BindableEvent.Event
			end
		}
		FakeEngineResult.current = snapshot(125, 2)
		FakeEngineResult.cameraChanged:Fire()
		DeliverSignalsModule()
		local Options3 = UIScaleOptionsModule.getOptions(false)
		ExpectFunction(if Options3 == nil then nil else Options3.selectedIndex).toBe(2)
		FakeEngineResult.current = snapshot(125, 3)
		BindableEvent:Fire()
		DeliverSignalsModule()
		local Options4 = UIScaleOptionsModule.getOptions(false)
		ExpectFunction(if Options4 == nil then nil else Options4.selectedIndex).toBe(3)
		ConnectResult()
		Effect()
		FakeEngineResult.current = snapshot(0, 2)
		FakeEngineResult.settingsChanged:Fire()
		BindableEvent:Fire()
		FakeEngineResult.cameraChanged:Fire()
		DeliverSignalsModule()
		local Options5 = UIScaleOptionsModule.getOptions(false)
		ExpectFunction(if Options5 == nil then nil else Options5.selectedIndex).toBe(3)
	end)
	ItFunction("writes the saved scale for a mode or an option, and ignores a stale or unchanged pick", function()
		-- upvalues: fakeEngine (upval), CreateUIScaleOptionsModule (upval), ExpectFunction (upval), snapshot (upval)
		local FakeEngineResult, FakeEngineResult2 = fakeEngine()
		local UIScaleOptionsModule = CreateUIScaleOptionsModule(FakeEngineResult2)
		UIScaleOptionsModule.selectMode("Manual")
		ExpectFunction(FakeEngineResult.written).toEqual({ 100 })
		UIScaleOptionsModule.selectMode("Auto")
		ExpectFunction(FakeEngineResult.written).toEqual({ 100 })
		FakeEngineResult.current = snapshot(100, 2)
		UIScaleOptionsModule.selectMode("Auto")
		ExpectFunction(FakeEngineResult.written).toEqual({ 100, 0 })
		FakeEngineResult.current = snapshot(100, 2)
		UIScaleOptionsModule.selectOption("3:125")
		ExpectFunction(FakeEngineResult.written).toEqual({ 100, 0, 125 })
		UIScaleOptionsModule.selectOption("2:100")
		UIScaleOptionsModule.selectOption("3:999")
		ExpectFunction(FakeEngineResult.written).toEqual({ 100, 0, 125 })
		FakeEngineResult.current = snapshot(0, 2)
		UIScaleOptionsModule.selectOption("3:125")
		ExpectFunction(FakeEngineResult.written).toEqual({ 100, 0, 125 })
	end)
end)
DescribeFunction("createUIScaleOptions cost", function()
	-- upvalues: ItFunction (copy), fakeEngine (copy), CreateUIScaleOptionsModule (copy), ExpectFunction (copy), AssertWithinCostModule (copy), ParityCostsModule (copy)
	ItFunction("connects no more than lua-apps' page does", function()
		-- upvalues: fakeEngine (upval), CreateUIScaleOptionsModule (upval), ExpectFunction (upval), AssertWithinCostModule (upval), ParityCostsModule (upval)
		local FakeEngineResult, FakeEngineResult2 = fakeEngine()
		local UIScaleOptionsModule = CreateUIScaleOptionsModule(FakeEngineResult2)
		ExpectFunction(FakeEngineResult.connects.count).toBe(0)
		local ConnectResult: () -> () = UIScaleOptionsModule.connect()
		AssertWithinCostModule(ParityCostsModule["adaptivity:src/internal/LuaApp/Modules/LuaApp/Components/More/DeviceSettings/DeviceSettingsPageContent.lua"].mount, { subscriptions = FakeEngineResult.connects.count })
		ConnectResult()
	end)
end)
DescribeFunction("createUIScaleOptions on an engine without UI scale options", function()
	-- upvalues: ItFunction (copy), fakeEngine (copy), t (ref), CreateUIScaleOptionsModule (copy), ExpectFunction (copy), DeliverSignalsModule (copy)
	ItFunction("has no options, follows nothing it can read, and writes nothing", function()
		-- upvalues: fakeEngine (upval), t (upval), CreateUIScaleOptionsModule (upval), ExpectFunction (upval), DeliverSignalsModule (upval)
		local FakeEngineResult, FakeEngineResult2 = fakeEngine()
		local Written = FakeEngineResult.written
		t.GuiService = {
			GetUIScaleOptions = function()
				error("GetUIScaleOptions is not a member of GuiService")
			end,
			SetUIScaleMultiplier = function(_, p1)
				-- upvalues: Written (copy)
				table.insert(Written, p1)
			end
		}
		local UIScaleOptionsModule = CreateUIScaleOptionsModule(FakeEngineResult2)
		ExpectFunction(UIScaleOptionsModule.getOptions(false)).toBeNil()
		local ConnectResult: () -> () = UIScaleOptionsModule.connect()
		FakeEngineResult.settingsChanged:Fire()
		DeliverSignalsModule()
		ExpectFunction(UIScaleOptionsModule.getOptions(false)).toBeNil()
		UIScaleOptionsModule.selectMode("Manual")
		UIScaleOptionsModule.selectOption("2:100")
		ExpectFunction(Written).toEqual({})
		ConnectResult()
	end)
end)