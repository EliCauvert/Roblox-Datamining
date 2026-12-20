local Parent = script:FindFirstAncestor("Adaptivity").Parent
local CreateSystemBarInsetsModule = require(Parent.Adaptivity.Display.createSystemBarInsets)
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeAllFunction: (any) -> () = JestGlobalsModule.beforeAll
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local GetServiceFunction = game.GetService
local t = {}

local function _(p1)
	-- upvalues: t (ref)
	t = p1
end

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

local function installFakeEngine(Y, X, Bottom)
	-- upvalues: t (ref), DeliverSignalsModule (copy)
	local BindableEvent = Instance.new("BindableEvent")
	local BindableEvent1 = Instance.new("BindableEvent")
	local UserInputService = {
		BottomBarSize = Vector2.new(0, Y),
		RightBarSize = Vector2.new(X, 0),
		GetPropertyChangedSignal = function()
			-- upvalues: BindableEvent (copy)
			return BindableEvent.Event
		end
	}
	local SafeZone = { bottom = Bottom }
	t = {
		UserInputService = UserInputService,
		GuiService = {
			GetSafeZoneOffsets = function()
				-- upvalues: SafeZone (copy)
				return SafeZone
			end,
			SafeZoneOffsetsChanged = BindableEvent1.Event
		}
	}
	
	return {
		userInputService = UserInputService,
		safeZone = SafeZone,
		fireBarChanged = function()
			-- upvalues: BindableEvent (copy), DeliverSignalsModule (upval)
			BindableEvent:Fire()
			DeliverSignalsModule()
		end,
		fireSafeZoneChanged = function()
			-- upvalues: BindableEvent1 (copy), DeliverSignalsModule (upval)
			BindableEvent1:Fire()
			DeliverSignalsModule()
		end
	}
end

DescribeFunction("createSystemBarInsets", function()
	-- upvalues: ItFunction (copy), installFakeEngine (copy), CreateSystemBarInsetsModule (copy), ExpectFunction (copy)
	ItFunction("reads the safe zone bottom when there is no native bottom bar", function()
		-- upvalues: installFakeEngine (upval), CreateSystemBarInsetsModule (upval), ExpectFunction (upval)
		installFakeEngine(0, 0, 34)
		local SystemBarInsetsModule, SystemBarInsetsModule2 = CreateSystemBarInsetsModule()
		ExpectFunction(SystemBarInsetsModule(false)).toEqual({ bottom = 34, right = 0 })
		SystemBarInsetsModule2()
	end)
	ItFunction("prefers the native bottom bar and reads RightBarSize", function()
		-- upvalues: installFakeEngine (upval), CreateSystemBarInsetsModule (upval), ExpectFunction (upval)
		installFakeEngine(48, 24, 34)
		local SystemBarInsetsModule, SystemBarInsetsModule2 = CreateSystemBarInsetsModule()
		ExpectFunction(SystemBarInsetsModule(false)).toEqual({ bottom = 48, right = 24 })
		SystemBarInsetsModule2()
	end)
	ItFunction("follows bar size and safe zone changes, and stops after destroy", function()
		-- upvalues: installFakeEngine (upval), CreateSystemBarInsetsModule (upval), ExpectFunction (upval)
		local InstallFakeEngineResult = installFakeEngine(0, 0, 34)
		local SystemBarInsetsModule, SystemBarInsetsModule2 = CreateSystemBarInsetsModule()
		InstallFakeEngineResult.userInputService.RightBarSize = Vector2.new(16, 0)
		InstallFakeEngineResult.fireBarChanged()
		ExpectFunction(SystemBarInsetsModule(false)).toEqual({ bottom = 34, right = 16 })
		InstallFakeEngineResult.safeZone.bottom = 20
		InstallFakeEngineResult.fireSafeZoneChanged()
		ExpectFunction(SystemBarInsetsModule(false)).toEqual({ bottom = 20, right = 16 })
		SystemBarInsetsModule2()
		InstallFakeEngineResult.safeZone.bottom = 0
		InstallFakeEngineResult.fireSafeZoneChanged()
		ExpectFunction(SystemBarInsetsModule(false).bottom).toBe(20)
	end)
end)