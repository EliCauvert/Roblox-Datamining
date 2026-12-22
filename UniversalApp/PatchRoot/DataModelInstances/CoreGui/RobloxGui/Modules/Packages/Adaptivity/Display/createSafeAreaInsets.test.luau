local Parent = script:FindFirstAncestor("Adaptivity").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeAllFunction: (any) -> () = JestGlobalsModule.beforeAll
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest

local function v3()
	return function() end
end

Jest.mock(script.Parent.watchSafeAreaProbes, function()
	-- upvalues: v3 (ref)
	return function(p1)
		-- upvalues: v3 (upval)
		return v3(p1)
	end
end)
local CreateSafeAreaInsetsModule = require(Parent.Adaptivity.Display.createSafeAreaInsets)
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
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
local _Vector2 = Vector2.new(800, 400)

local function fakeEngine(Left, Right, PS, p1)
	-- upvalues: t (ref), _Vector2 (copy), v3 (ref)
	local config = { left = Left, right = Right, coreUiTop = p1 or 0 }
	local Callback = nil
	t = {
		UserInputService = if PS then {
			GetPlatform = function()
				-- upvalues: PS (copy)
				return PS
			end
		} else nil,
		GuiService = {
			GetInsetArea = function(_, ScreenInsets): Rect
				-- upvalues: config (copy), _Vector2 (upval)
				return if ScreenInsets == Enum.ScreenInsets.DeviceSafeInsets then Rect.new(Vector2.new(config.left, 0), _Vector2 - Vector2.new(config.right, 0)) elseif ScreenInsets == Enum.ScreenInsets.CoreUISafeInsets then Rect.new(Vector2.new(config.left, config.coreUiTop), _Vector2 - Vector2.new(config.right, 0)) else Rect.new(Vector2.zero, _Vector2)
			end
		}
	}
	
	v3 = function(p2)
		-- upvalues: Callback (ref)
		Callback = p2
		
		return function()
			-- upvalues: Callback (upval)
			Callback = nil
		end
	end
	
	return {
		setInsets = function(Left, Right, p2)
			-- upvalues: config (copy), Callback (ref)
			config.left = Left
			config.right = Right
			config.coreUiTop = p2 or config.coreUiTop
			
			if Callback then
				Callback()
			end
		end,
		isWatching = function(): boolean
			-- upvalues: Callback (ref)
			return Callback ~= nil
		end
	}
end

DescribeFunction("createSafeAreaInsets", function()
	-- upvalues: ItFunction (copy), CreateTestDisplayStoreModule (copy), _Vector2 (copy), fakeEngine (copy), CreateSafeAreaInsetsModule (copy), ExpectFunction (copy)
	ItFunction("recomputes on an inset-only change with the viewport fixed", function()
		-- upvalues: CreateTestDisplayStoreModule (upval), _Vector2 (upval), fakeEngine (upval), CreateSafeAreaInsetsModule (upval), ExpectFunction (upval)
		local TestDisplayStoreModule = CreateTestDisplayStoreModule({ viewport = _Vector2 })
		local FakeEngineResult = fakeEngine(44, 0)
		local SafeAreaInsetsModule = CreateSafeAreaInsetsModule(TestDisplayStoreModule)
		ExpectFunction(SafeAreaInsetsModule(false)).toEqual({
			left = 44,
			top = 0,
			right = 0,
			bottom = 0,
			coreUiTop = 0
		})
		FakeEngineResult.setInsets(0, 44)
		ExpectFunction(SafeAreaInsetsModule(false)).toEqual({
			left = 0,
			top = 0,
			right = 44,
			bottom = 0,
			coreUiTop = 0
		})
	end)
	ItFunction("carries the core UI safe area's top below the device safe area's and recomputes when it moves", function()
		-- upvalues: CreateTestDisplayStoreModule (upval), _Vector2 (upval), fakeEngine (upval), CreateSafeAreaInsetsModule (upval), ExpectFunction (upval)
		local TestDisplayStoreModule = CreateTestDisplayStoreModule({ viewport = _Vector2 })
		local FakeEngineResult = fakeEngine(0, 0, nil, 36)
		local SafeAreaInsetsModule = CreateSafeAreaInsetsModule(TestDisplayStoreModule)
		ExpectFunction(SafeAreaInsetsModule(false).coreUiTop).toBe(36)
		FakeEngineResult.setInsets(0, 0, 0)
		ExpectFunction(SafeAreaInsetsModule(false).coreUiTop).toBe(0)
	end)
	ItFunction("is the device insets only on a console", function()
		-- upvalues: CreateTestDisplayStoreModule (upval), _Vector2 (upval), fakeEngine (upval), CreateSafeAreaInsetsModule (upval), ExpectFunction (upval)
		local TestDisplayStoreModule = CreateTestDisplayStoreModule({ viewport = _Vector2 })
		fakeEngine(44, 0, Enum.Platform.PS5)
		ExpectFunction(CreateSafeAreaInsetsModule(TestDisplayStoreModule)(false)).toEqual({
			left = 44,
			top = 0,
			right = 0,
			bottom = 0,
			coreUiTop = 0
		})
	end)
	ItFunction("stops watching the engine on destroy", function()
		-- upvalues: CreateTestDisplayStoreModule (upval), _Vector2 (upval), fakeEngine (upval), CreateSafeAreaInsetsModule (upval), ExpectFunction (upval)
		local TestDisplayStoreModule = CreateTestDisplayStoreModule({ viewport = _Vector2 })
		local FakeEngineResult = fakeEngine(0, 0)
		local _, SafeAreaInsetsModule2 = CreateSafeAreaInsetsModule(TestDisplayStoreModule)
		ExpectFunction(FakeEngineResult.isWatching()).toBe(true)
		SafeAreaInsetsModule2()
		ExpectFunction(FakeEngineResult.isWatching()).toBe(false)
	end)
end)