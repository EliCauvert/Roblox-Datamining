local Parent = script:FindFirstAncestor("AppSdui").Parent
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local TokenScaleAtPreferenceModule = require(Parent.Dev.AdaptivityDev.tokenScaleAtPreference)
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local CreateCapabilitySourceModule = require(script.Parent.createCapabilitySource)
local CreateResponsiveSourceModule = require(script.Parent.createResponsiveSource)
local SignalsModule = require(Parent.Signals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function setup(p1)
	-- upvalues: Callback (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy), CreateTestDisplayStoreModule (copy), CreateFakeInputStoreModule (copy), CreateResponsiveSourceModule (copy)
	local CallbackResult = Callback({
		flags = p1 or AllOnHostFlagsModule(DefaultHostFlagsModule()),
		createDisplayStore = function()
			-- upvalues: CreateTestDisplayStoreModule (upval)
			return CreateTestDisplayStoreModule()
		end
	})
	local FakeInputStoreModule = CreateFakeInputStoreModule()
	
	return CreateResponsiveSourceModule(CallbackResult, FakeInputStoreModule), CallbackResult.getDisplayStore(), FakeInputStoreModule
end

DescribeFunction("responsive", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy), TokenScaleAtPreferenceModule (copy), SignalsModule (copy)
	ItFunction("SHOULD bind the viewport size and orientation", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		SetupResult2.setViewportSize(Vector2.new(400, 800))
		ExpectFunction(SetupResult.read({ "responsive", "screenWidth" }, false)).toBe(400)
		ExpectFunction(SetupResult.read({ "responsive", "screenHeight" }, false)).toBe(800)
		ExpectFunction(SetupResult.read({ "responsive", "isPortrait" }, false)).toBe(true)
	end)
	ItFunction("SHOULD be compact touch only for a narrow portrait viewport with touch input", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		SetupResult2.setViewportSize(Vector2.new(600, 900))
		SetupResult3.setPreferredInput("Touch")
		ExpectFunction(SetupResult.read({ "responsive", "isCompactTouch" }, false)).toBe(true)
		SetupResult2.setViewportSize(Vector2.new(601, 900))
		ExpectFunction(SetupResult.read({ "responsive", "isCompactTouch" }, false)).toBe(false)
		SetupResult2.setViewportSize(Vector2.new(600, 900))
		SetupResult3.setPreferredInput("Pointer")
		ExpectFunction(SetupResult.read({ "responsive", "isCompactTouch" }, false)).toBe(false)
	end)
	ItFunction("SHOULD compare the viewport to compactMaxWidth in design-space pixels at a non-1 scale", function()
		-- upvalues: AllOnHostFlagsModule (upval), DefaultHostFlagsModule (upval), setup (upval), TokenScaleAtPreferenceModule (upval), ExpectFunction (upval)
		local AllOnHostFlagsModuleResult = AllOnHostFlagsModule(DefaultHostFlagsModule())
		AllOnHostFlagsModuleResult.FFlagDisableLuaAppConsoleScale = false
		local SetupResult, SetupResult2, SetupResult3 = setup(AllOnHostFlagsModuleResult)
		SetupResult2.setTokenScale(2)
		local PlatformScale: number = SetupResult2.getPlatformScale(false)
		
		if TokenScaleAtPreferenceModule(2) == 2 then
			ExpectFunction(PlatformScale).never.toBe(1)
		end
		SetupResult3.setPreferredInput("Touch")
		SetupResult2.setViewportSize(Vector2.new(600 * PlatformScale, 900 * PlatformScale))
		ExpectFunction(SetupResult.read({ "responsive", "isCompactTouch" }, false)).toBe(true)
		SetupResult2.setViewportSize(Vector2.new(600 * PlatformScale + 1, 900 * PlatformScale))
		ExpectFunction(SetupResult.read({ "responsive", "isCompactTouch" }, false)).toBe(false)
	end)
	ItFunction("SHOULD bind the input fields and spatial", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, _, SetupResult3 = setup()
		SetupResult3.setLastInput("Directional")
		SetupResult3.setPreferredInput("Touch")
		SetupResult3.setUsesSpatialLayout(true)
		ExpectFunction(SetupResult.read({ "responsive", "lastInput" }, false)).toBe("Directional")
		ExpectFunction(SetupResult.read({ "responsive", "preferredInput" }, false)).toBe("Touch")
		ExpectFunction(SetupResult.read({ "responsive", "isDirectional" }, false)).toBe(true)
		ExpectFunction(SetupResult.read({ "responsive", "isSpatial" }, false)).toBe(true)
	end)
	
	local function reader(p1, p2)
		-- upvalues: SignalsModule (upval)
		local config = { runs = 0, value = nil }
		local Computed = SignalsModule.createComputed(function(p3)
			-- upvalues: config (copy), p1 (copy), p2 (copy)
			config.runs += 1
			
			return (p1.read({ "responsive", p2 }, p3))
		end)
		
		function config.value()
			-- upvalues: Computed (copy)
			return Computed(false)
		end
		
		config.value()
		
		return config
	end
	
	ItFunction("SHOULD rerun an isPortrait or isCompactTouch reader only when its value flips, not on every viewport step", function()
		-- upvalues: setup (upval), reader (copy), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		SetupResult3.setPreferredInput("Touch")
		SetupResult2.setViewportSize(Vector2.new(1200, 800))
		local IsPortrait = reader(SetupResult, "isPortrait")
		local IsCompactTouch = reader(SetupResult, "isCompactTouch")
		
		for _, value in { 1196, 1192, 1188 } do
			SetupResult2.setViewportSize(Vector2.new(value, 800))
			ExpectFunction(IsPortrait.value()).toBe(false)
			ExpectFunction(IsCompactTouch.value()).toBe(false)
		end
		ExpectFunction(IsPortrait.runs).toBe(1)
		ExpectFunction(IsCompactTouch.runs).toBe(1)
		SetupResult2.setViewportSize(Vector2.new(600, 900))
		ExpectFunction(IsPortrait.value()).toBe(true)
		ExpectFunction(IsCompactTouch.value()).toBe(true)
		ExpectFunction(IsPortrait.runs).toBe(2)
		ExpectFunction(IsCompactTouch.runs).toBe(2)
		SetupResult3.setPreferredInput("Pointer")
		ExpectFunction(IsCompactTouch.value()).toBe(false)
		ExpectFunction(IsCompactTouch.runs).toBe(3)
	end)
	ItFunction("SHOULD rerun an isDirectional reader only when the last input becomes or stops being directional", function()
		-- upvalues: setup (upval), reader (copy), ExpectFunction (upval)
		local SetupResult, _, SetupResult3 = setup()
		SetupResult3.setLastInput("Pointer")
		local IsDirectional = reader(SetupResult, "isDirectional")
		SetupResult3.setLastInput("Touch")
		ExpectFunction(IsDirectional.value()).toBe(false)
		ExpectFunction(IsDirectional.runs).toBe(1)
		SetupResult3.setLastInput("Directional")
		ExpectFunction(IsDirectional.value()).toBe(true)
		ExpectFunction(IsDirectional.runs).toBe(2)
	end)
	ItFunction("SHOULD bind nothing for a nested path or an unknown field", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		ExpectFunction(SetupResult.read({ "responsive", "screenWidth", "x" }, false)).toBeNil()
		ExpectFunction(SetupResult.read({ "responsive", "unknown" }, false)).toBeNil()
	end)
end)
DescribeFunction("capability", function()
	-- upvalues: ItFunction (copy), Callback (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy), CreateCapabilitySourceModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD read SduiCapabilityFlags", function()
		-- upvalues: Callback (upval), AllOnHostFlagsModule (upval), DefaultHostFlagsModule (upval), CreateCapabilitySourceModule (upval), ExpectFunction (upval)
		Callback({ flags = AllOnHostFlagsModule(DefaultHostFlagsModule()) })
		local CapabilitySourceModule = CreateCapabilitySourceModule()
		ExpectFunction(CapabilitySourceModule.read({
			"capability",
			"CAPABILITY_SUPPORTS_HYDRATION_CLIENT_HINTS"
		}, false)).toBe(true)
		ExpectFunction(CapabilitySourceModule.read({ "capability", "CAPABILITY_UNKNOWN" }, false)).toBe(false)
		ExpectFunction(CapabilitySourceModule.read({ "capability" }, false)).toBeNil()
	end)
end)