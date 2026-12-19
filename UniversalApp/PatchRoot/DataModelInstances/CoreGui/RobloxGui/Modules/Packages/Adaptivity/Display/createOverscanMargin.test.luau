local Parent = script:FindFirstAncestor("Adaptivity").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeAllFunction: (any) -> () = JestGlobalsModule.beforeAll
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = nil
Jest.mock(script.Parent.watchSafeAreaProbes, function()
	-- upvalues: Callback (ref)
	return function(p1)
		-- upvalues: Callback (upval)
		Callback = p1
		
		return function()
			-- upvalues: Callback (upval)
			Callback = nil
		end
	end
end)
local CreateOverscanMarginModule = require(Parent.Adaptivity.Display.createOverscanMargin)
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local GetServiceFunction = game.GetService
local PS5 = nil
local X = 0
local Y = 0
local _Vector2 = Vector2.new(1920, 1080)
BeforeAllFunction(function()
	-- upvalues: Jest (copy), PS5 (ref), X (ref), Y (ref), _Vector2 (ref), GetServiceFunction (copy)
	Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
		-- upvalues: PS5 (upval), X (upval), Y (upval), _Vector2 (upval), GetServiceFunction (upval)
		local PS = PS5
		
		return if p1 == "UserInputService" and PS ~= nil then {
			GetPlatform = function()
				-- upvalues: PS (copy)
				return PS
			end
		} elseif p1 == "GuiService" and PS ~= nil then {
			GetInsetArea = function(_, ScreenInsets): Rect
				-- upvalues: X (upval), Y (upval), _Vector2 (upval)
				return if ScreenInsets == Enum.ScreenInsets.DeviceSafeInsets then Rect.new(Vector2.new(X, Y), _Vector2) else Rect.new(Vector2.zero, _Vector2)
			end
		} else GetServiceFunction(game, p1)
	end)
end)
AfterEachFunction(function()
	-- upvalues: PS5 (ref), X (ref), Y (ref), _Vector2 (ref)
	PS5 = nil
	X = 0
	Y = 0
	_Vector2 = Vector2.new(1920, 1080)
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)
DescribeFunction("createOverscanMargin", function()
	-- upvalues: ItFunction (copy), CreateTestDisplayStoreModule (copy), PS5 (ref), CreateOverscanMarginModule (copy), ExpectFunction (copy), _Vector2 (ref), X (ref), Y (ref), Callback (ref)
	ItFunction("is 5% of the viewport per edge on a console", function()
		-- upvalues: CreateTestDisplayStoreModule (upval), PS5 (upval), CreateOverscanMarginModule (upval), ExpectFunction (upval)
		local TestDisplayStoreModule = CreateTestDisplayStoreModule({ viewport = Vector2.new(1920, 1080) })
		PS5 = Enum.Platform.XBoxOne
		ExpectFunction(CreateOverscanMarginModule(TestDisplayStoreModule)(false)).toEqual({ left = 96, top = 54, right = 96, bottom = 54 })
	end)
	ItFunction("follows the viewport, rounded per edge", function()
		-- upvalues: CreateTestDisplayStoreModule (upval), PS5 (upval), CreateOverscanMarginModule (upval), _Vector2 (upval), ExpectFunction (upval)
		local TestDisplayStoreModule = CreateTestDisplayStoreModule({ viewport = Vector2.new(1920, 1080) })
		PS5 = Enum.Platform.AndroidTV
		local OverscanMarginModule = CreateOverscanMarginModule(TestDisplayStoreModule)
		_Vector2 = Vector2.new(1290, 730)
		TestDisplayStoreModule.setViewportSize(_Vector2)
		ExpectFunction(OverscanMarginModule(false)).toEqual({ left = 65, top = 37, right = 65, bottom = 37 })
	end)
	ItFunction("with a fractional device inset, adds to it lua-apps' rounded sum", function()
		-- upvalues: _Vector2 (upval), CreateTestDisplayStoreModule (upval), PS5 (upval), X (upval), Y (upval), CreateOverscanMarginModule (upval), ExpectFunction (upval)
		_Vector2 = Vector2.new(1290, 730)
		local TestDisplayStoreModule = CreateTestDisplayStoreModule({ viewport = _Vector2 })
		PS5 = Enum.Platform.PS5
		X = 44.5
		Y = 10.4
		ExpectFunction(CreateOverscanMarginModule(TestDisplayStoreModule)(false)).toEqual({ left = 64, top = 37, right = 65, bottom = 37 })
	end)
	ItFunction("recomputes on an inset-only change", function()
		-- upvalues: _Vector2 (upval), CreateTestDisplayStoreModule (upval), PS5 (upval), CreateOverscanMarginModule (upval), ExpectFunction (upval), X (upval), Callback (upval)
		_Vector2 = Vector2.new(1290, 730)
		local TestDisplayStoreModule = CreateTestDisplayStoreModule({ viewport = _Vector2 })
		PS5 = Enum.Platform.PS5
		local OverscanMarginModule = CreateOverscanMarginModule(TestDisplayStoreModule)
		ExpectFunction(OverscanMarginModule(false).left).toBe(65)
		X = 44.5
		
		if Callback then
			Callback()
		end
		ExpectFunction(OverscanMarginModule(false).left).toBe(64)
	end)
	ItFunction("is 0 on every other platform", function()
		-- upvalues: CreateTestDisplayStoreModule (upval), PS5 (upval), CreateOverscanMarginModule (upval), ExpectFunction (upval)
		local TestDisplayStoreModule = CreateTestDisplayStoreModule({ viewport = Vector2.new(1920, 1080) })
		PS5 = Enum.Platform.IOS
		ExpectFunction(CreateOverscanMarginModule(TestDisplayStoreModule)(false)).toEqual({ left = 0, top = 0, right = 0, bottom = 0 })
	end)
end)