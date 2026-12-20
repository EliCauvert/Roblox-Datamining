local Parent = script:FindFirstAncestor("RobloxCoreScripts").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local _Vector2 = Vector2.new(700, 360)
Jest.mock(Parent.Adaptivity.Display.createViewportSize, function()
	-- upvalues: _Vector2 (ref)
	return function()
		-- upvalues: _Vector2 (upval)
		return {
			read = function()
				-- upvalues: _Vector2 (upval)
				return _Vector2
			end,
			destroy = function() end
		}
	end
end)
Jest.mock(Parent.Adaptivity.Display.createTopbarInset, function()
	return function()
		return {
			read = function(): number
				return 58
			end,
			destroy = function() end
		}
	end
end)
local config = { left = 0, top = 0, right = 0, bottom = 0 }
Jest.mock(Parent.Adaptivity.Display.createOverscanMargin, function()
	-- upvalues: config (ref)
	return function()
		-- upvalues: config (upval)
		local config1 = config
		
		return function(_)
			-- upvalues: config1 (copy)
			return config1
		end, function() end
	end
end)
Jest.mock(Parent.RobloxAppHost.createRequestInternalNetwork, function()
	return function()
		return {
			request = function(_, _)
				return function() end
			end
		}
	end
end)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local RobloxCoreScriptsModule = require(Parent.RobloxCoreScripts.RobloxCoreScripts)
local RobloxCoreScriptsReactModule = require(Parent.RobloxCoreScripts.View.React.RobloxCoreScriptsReact)
local Callback = require(Parent.Dev.HostDev.createSettle)(ReactTestingLibraryModule.waitFor)
local v1 = nil
AfterEachFunction(function()
	-- upvalues: _Vector2 (ref), config (ref), ReactTestingLibraryModule (copy), v1 (ref)
	_Vector2 = Vector2.new(700, 360)
	config = { left = 0, top = 0, right = 0, bottom = 0 }
	ReactTestingLibraryModule.cleanup()
	
	if v1 ~= nil then
		v1.destroy()
		v1 = nil
	end
end)

local function mount()
	-- upvalues: RobloxCoreScriptsModule (copy), Parent (copy), v1 (ref), ReactTestingLibraryModule (copy), TypedReactModule (copy), RobloxCoreScriptsReactModule (copy)
	local RobloxCoreScripts = RobloxCoreScriptsModule.createRobloxCoreScripts({
		registry = require(Parent.RobloxCoreScriptsPages.RobloxCoreScriptsPagesRoot),
		pageStrings = require(Parent.RobloxCoreScriptsPages.RobloxCoreScriptsPagesStrings)
	})
	v1 = RobloxCoreScripts
	
	return RobloxCoreScripts, ReactTestingLibraryModule.render(TypedReactModule.createElement(RobloxCoreScriptsReactModule, { app = RobloxCoreScripts }))
end

DescribeFunction("RobloxCoreScriptsReact", function()
	-- upvalues: ItFunction (copy), mount (copy), Callback (copy), ExpectFunction (copy), ReactTestingLibraryModule (copy), _Vector2 (ref), FoundationModule (copy), config (ref)
	ItFunction("draws Surface_0 behind a page that does not reveal the scene, and none on the experience", function()
		-- upvalues: mount (upval), Callback (upval), ExpectFunction (upval), ReactTestingLibraryModule (upval)
		local MountResult, MountResult2 = mount()
		local AppSurfaceByTestId = nil
		Callback(function()
			-- upvalues: AppSurfaceByTestId (ref), MountResult2 (copy)
			AppSurfaceByTestId = MountResult2.getByTestId("AppSurface")
		end)
		local Frame = AppSurfaceByTestId
		ExpectFunction(Frame.Visible).toBe(false)
		ReactTestingLibraryModule.act(function()
			-- upvalues: MountResult (copy)
			MountResult.app.shell.navigation.navigate("Games")
		end)
		ExpectFunction(MountResult.app.shell.active(false).activePage.name).toBe("Games")
		ExpectFunction(Frame.Visible).toBe(true)
		ExpectFunction(Frame.BackgroundTransparency).toBe(0)
		ReactTestingLibraryModule.act(function()
			-- upvalues: MountResult (copy)
			MountResult.app.shell.navigation.goBack()
		end)
		ExpectFunction(Frame.Visible).toBe(false)
	end)
	ItFunction("centers the title of a bar that has a leading action and no trailing action", function()
		-- upvalues: mount (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval), Callback (upval)
		local MountResult, MountResult2 = mount()
		ReactTestingLibraryModule.act(function()
			-- upvalues: MountResult (copy)
			MountResult.app.shell.navigation.navigate("Games")
		end)
		local v2 = MountResult.app.chrome.headerBarOf(MountResult.app.chrome.activeHeaderKey(false))(false)
		ExpectFunction(v2.leadingAction).never.toBe("none")
		ExpectFunction(v2.trailing).toEqual({})
		Callback(function()
			-- upvalues: MountResult2 (copy), ReactTestingLibraryModule (upval), ExpectFunction (upval)
			local AppTopBarByTestId = MountResult2.getByTestId("AppTopBar")
			local ChartsByText = ReactTestingLibraryModule.within(AppTopBarByTestId).getByText("Charts")
			ExpectFunction((math.abs(ChartsByText.AbsolutePosition.X + ChartsByText.AbsoluteSize.X / 2 - (AppTopBarByTestId.AbsolutePosition.X + AppTopBarByTestId.AbsoluteSize.X / 2)))).toBeLessThanOrEqual(2)
		end)
	end)
	
	for _, Vector in {
		Vector2.new(500, 900),
		Vector2.new(1200, 800),
		Vector2.new(1400, 900)
	} do
		ItFunction(`opens Charts in a window below the top bar at {Vector.X}x{Vector.Y}, with Close clear of the Pill`, function()
			-- upvalues: _Vector2 (upval), Vector (copy), mount (upval), FoundationModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval), Callback (upval)
			_Vector2 = Vector
			local MountResult, MountResult2 = mount()
			local IconName = FoundationModule.Enums.IconName
			ReactTestingLibraryModule.act(function()
				-- upvalues: MountResult (copy)
				MountResult.app.shell.navigation.navigate("Games")
			end)
			local WindowFrameResult = MountResult.app.layout.windowFrame(false)
			ExpectFunction(WindowFrameResult).never.toBeNil()
			local WindowFrameResultRect = WindowFrameResult.rect
			local IsXBelow: boolean = Vector.X < 844 or Vector.Y - 58 < 754
			ExpectFunction(WindowFrameResult.fillsArea).toBe(IsXBelow)
			ExpectFunction(WindowFrameResultRect.y).toBeGreaterThanOrEqual(58)
			
			if IsXBelow then
				ExpectFunction(WindowFrameResultRect).toEqual({ x = 0, y = 58, width = Vector.X, height = Vector.Y - 58 })
			else
				ExpectFunction(WindowFrameResultRect.width).toBe(844)
				ExpectFunction(WindowFrameResultRect.height).toBe(754)
				ExpectFunction(WindowFrameResultRect.x).toBe((Vector.X - 844) / 2)
			end
			local AppSurfaceByTestId = nil
			local ByText = nil
			Callback(function()
				-- upvalues: AppSurfaceByTestId (ref), MountResult2 (copy), ByText (ref), ReactTestingLibraryModule (upval), IconName (copy)
				AppSurfaceByTestId = MountResult2.getByTestId("AppSurface")
				ByText = ReactTestingLibraryModule.within((MountResult2.getByTestId("AppTopBar"))).getByText(IconName.X)
			end)
			local Frame = AppSurfaceByTestId
			Callback(function()
				-- upvalues: ExpectFunction (upval), Frame (copy), WindowFrameResultRect (copy)
				ExpectFunction(Frame.Visible).toBe(true)
				ExpectFunction(Frame.AbsolutePosition).toEqual(Vector2.new(WindowFrameResultRect.x, WindowFrameResultRect.y))
				ExpectFunction(Frame.AbsoluteSize).toEqual(Vector2.new(WindowFrameResultRect.width, WindowFrameResultRect.height))
			end)
			local Frame1 = ByText
			local PillByTestId = MountResult2.getByTestId("Pill")
			ExpectFunction(Frame1.Visible).toBe(true)
			ExpectFunction(Frame1.AbsoluteSize.X).toBeGreaterThan(0)
			ExpectFunction(Frame1.AbsoluteSize.Y).toBeGreaterThan(0)
			ExpectFunction(Frame1.AbsolutePosition.Y).toBeGreaterThanOrEqual(WindowFrameResultRect.y)
			ExpectFunction(Frame1.AbsolutePosition.X).toBeGreaterThanOrEqual(WindowFrameResultRect.x)
			ExpectFunction(Frame1.AbsolutePosition.X + Frame1.AbsoluteSize.X).toBeLessThanOrEqual(WindowFrameResultRect.x + WindowFrameResultRect.width)
			ExpectFunction(Frame1.AbsolutePosition.Y).toBeGreaterThanOrEqual(PillByTestId.AbsolutePosition.Y + PillByTestId.AbsoluteSize.Y)
		end)
	end
	ItFunction("paints Surface_0 on the window's drawn rectangle inside a console's overscan margin", function()
		-- upvalues: _Vector2 (upval), config (upval), mount (upval), ReactTestingLibraryModule (upval), Callback (upval), ExpectFunction (upval)
		_Vector2 = Vector2.new(1400, 900)
		config = { left = 70, top = 45, right = 70, bottom = 45 }
		local MountResult, MountResult2 = mount()
		ReactTestingLibraryModule.act(function()
			-- upvalues: MountResult (copy)
			MountResult.app.shell.navigation.navigate("Games")
		end)
		local AppAreaResult = MountResult.app.layout.appArea(false)
		local _Rect = MountResult.app.layout.windowFrame(false).rect
		local AppSurfaceByTestId = nil
		Callback(function()
			-- upvalues: AppSurfaceByTestId (ref), MountResult2 (copy)
			AppSurfaceByTestId = MountResult2.getByTestId("AppSurface")
		end)
		local Frame = AppSurfaceByTestId
		Callback(function()
			-- upvalues: ExpectFunction (upval), Frame (copy), _Rect (copy)
			ExpectFunction(Frame.Visible).toBe(true)
			ExpectFunction(Frame.AbsoluteSize).toEqual(Vector2.new(_Rect.width, _Rect.height))
		end)
		ExpectFunction(Frame.AbsolutePosition).toEqual(Vector2.new(AppAreaResult.x + _Rect.x, AppAreaResult.y + _Rect.y))
	end)
	ItFunction("closes the window with Close and with the Back input, and stacks the sort detail in it with Back", function()
		-- upvalues: _Vector2 (upval), mount (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval), Callback (upval)
		_Vector2 = Vector2.new(1400, 900)
		local MountResult, MountResult2 = mount()
		local Shell = MountResult.app.shell
		local Chrome = MountResult.app.chrome
		local Key = Shell.state.activeContext(false).key
		ReactTestingLibraryModule.act(function()
			-- upvalues: Shell (copy)
			Shell.navigation.navigate("Games")
		end)
		local WindowFrameResult = MountResult.app.layout.windowFrame(false)
		ExpectFunction(Chrome.headerBarOf(Chrome.activeHeaderKey(false))(false).leadingAction).toBe("close")
		ReactTestingLibraryModule.act(function()
			-- upvalues: Shell (copy)
			Shell.navigation.navigate("GamesList", { sortId = "sample" })
		end)
		Callback(function()
			-- upvalues: ExpectFunction (upval), MountResult2 (copy)
			ExpectFunction(#MountResult2.getAllByTestId("AppTopBar")).toBe(2)
		end)
		ExpectFunction(Chrome.headerBarOf(Chrome.activeHeaderKey(false))(false).leadingAction).toBe("back")
		ExpectFunction(MountResult.app.layout.windowFrame(false)).toBe(WindowFrameResult)
		ExpectFunction(Shell.state.activeContext(false).isWindow).toBe(true)
		ReactTestingLibraryModule.act(function()
			-- upvalues: Chrome (copy)
			Chrome.activateLeading(Chrome.activeHeaderKey(false))
		end)
		ExpectFunction(Shell.active(false).activePage.name).toBe("Games")
		ReactTestingLibraryModule.act(function()
			-- upvalues: Chrome (copy)
			Chrome.activateLeading(Chrome.activeHeaderKey(false))
		end)
		ExpectFunction(Shell.state.activeContext(false).key).toBe(Key)
		ExpectFunction(MountResult.app.layout.windowFrame(false)).toBeNil()
		ReactTestingLibraryModule.act(function()
			-- upvalues: Shell (copy)
			Shell.navigation.navigate("Games")
		end)
		ReactTestingLibraryModule.act(function()
			-- upvalues: Shell (copy)
			Shell.commands.handleBackButton()
		end)
		ExpectFunction(Shell.state.activeContext(false).key).toBe(Key)
	end)
end)