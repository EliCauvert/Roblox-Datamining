local Parent = script:FindFirstAncestor("RobloxCoreScripts").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local GetServiceFunction = game.GetService
local t = {}
local config = {
	BindCoreActionAtPriority = function(_, Key, Handler, _, _, ...)
		-- upvalues: t (copy)
		t[Key] = { handler = Handler, keys = { ... } }
	end,
	UnbindCoreAction = function(_, Key)
		-- upvalues: t (copy)
		t[Key] = nil
	end
}
Jest.mock(script.Parent.hasInGameChromeSignalApi, function()
	return function(): boolean
		return true
	end
end)
local List = {}
local List1 = {}
local Y = 0
local config1 = {
	GetGuiInset = function(_)
		-- upvalues: Y (ref)
		return Vector2.new(0, Y), Vector2.new(0, 0)
	end,
	SetGlobalGuiInset = function(_, _, Value, _, _)
		-- upvalues: Y (ref)
		Y = Value
	end,
	SetTopbarInset = function(_, p1)
		-- upvalues: List1 (ref)
		table.insert(List1, p1)
	end,
	TopbarInset = Rect.new(0, 0, 0, 0),
	ViewportDisplaySize = Enum.DisplaySize.Large,
	IsTenFootInterface = function(_): boolean
		return false
	end,
	GetPropertyChangedSignal = function(_, p1)
		-- upvalues: List (ref)
		return {
			Connect = function(_, p2)
				-- upvalues: p1 (copy), List (upval)
				if p1 == "TopbarInset" then
					table.insert(List, p2)
				end
				return { Disconnect = function() end }
			end
		}
	end
}
local self = setmetatable(config1, {
	__index = function(_, p1)
		-- upvalues: GetServiceFunction (copy)
		local GuiService = GetServiceFunction(game, "GuiService")
		local Callback = GuiService[p1]
		
		return if type(Callback) == "function" then function(_, ...)
			-- upvalues: Callback (copy), GuiService (copy)
			return Callback(GuiService, ...)
		end else Callback
	end
})

local function _(p1)
	-- upvalues: config1 (copy), List (ref)
	config1.TopbarInset = Rect.new(0, 0, 100, p1)
	
	for _, value in List do
		value()
	end
end

Jest.spyOn(game, "GetService").mockImplementation(function(_, p2)
	-- upvalues: self (copy), config (copy), GetServiceFunction (copy)
	if p2 == "GuiService" then
		return self
	elseif p2 == "ContextActionService" then
		return config
	elseif p2 == "HttpService" then
		local HttpService = GetServiceFunction(game, "HttpService")
		
		return (setmetatable({
			RequestInternal = function(_, _)
				return {
					Start = function() end,
					Cancel = function() end
				}
			end
		}, {
			__index = function(_, p3)
				-- upvalues: HttpService (copy)
				local HttpServiceEntry = HttpService[p3]
				
				return if type(HttpServiceEntry) == "function" then function(_, ...)
					-- upvalues: HttpServiceEntry (copy), HttpService (upval)
					return HttpServiceEntry(HttpService, ...)
				end else HttpServiceEntry
			end
		}))
	else
		return GetServiceFunction(game, p2)
	end
end)
local GetFunction = require(Parent.AppShell.transientRequestsOf).get
local RobloxCoreScriptsModule = require(Parent.RobloxCoreScripts.RobloxCoreScripts)
DescribeFunction("RobloxCoreScripts", function()
	-- upvalues: ItFunction (copy), RobloxCoreScriptsModule (copy), Parent (copy), ExpectFunction (copy), GetFunction (copy), List (ref), config1 (copy), List1 (ref), Y (ref), t (copy)
	ItFunction("starts on the experience, opens the drawer, pushes Charts over it and goes back", function()
		-- upvalues: RobloxCoreScriptsModule (upval), Parent (upval), ExpectFunction (upval), GetFunction (upval)
		local RobloxCoreScripts = RobloxCoreScriptsModule.createRobloxCoreScripts({
			registry = require(Parent.RobloxCoreScriptsPages.RobloxCoreScriptsPagesRoot),
			pageStrings = require(Parent.RobloxCoreScriptsPages.RobloxCoreScriptsPagesStrings)
		})
		local Shell = RobloxCoreScripts.app.shell
		ExpectFunction(Shell.navigationStructure.structure(false).initial).toBe("ExperienceSurface")
		ExpectFunction(Shell.registry.drawer and Shell.registry.drawer.name).toBe("RoseSideSheet")
		ExpectFunction(Shell.active(false).activePage.name).toBe("ExperienceSurface")
		local GetResult = GetFunction(require(Parent.Host.RuntimeHost).getRuntimeHost())
		
		if GetResult == nil then
			error("the shell registers its transient requests with the host")
		end
		RobloxCoreScripts.chrome.onActivate("menu")
		ExpectFunction(GetResult.drawerOpen(false)).toBe(true)
		ExpectFunction(Shell.commands.handleBackButton()).toBe(true)
		ExpectFunction(GetResult.drawerOpen(false)).toBe(false)
		ExpectFunction(Shell.active(false).activePage.name).toBe("ExperienceSurface")
		Shell.navigation.navigate("Games")
		ExpectFunction(Shell.active(false).activePage.name).toBe("Games")
		Shell.navigation.goBack()
		ExpectFunction(Shell.active(false).activePage.name).toBe("ExperienceSurface")
		RobloxCoreScripts.destroy()
	end)
	ItFunction("draws a page's window below GuiService.TopbarInset and moves it when whoever writes the inset changes it", function()
		-- upvalues: List (upval), config1 (upval), RobloxCoreScriptsModule (upval), Parent (upval), ExpectFunction (upval)
		List = {}
		config1.TopbarInset = Rect.new(0, 0, 100, 0)
		
		for _, value in List do
			value()
		end
		local RobloxCoreScripts = RobloxCoreScriptsModule.createRobloxCoreScripts({
			registry = require(Parent.RobloxCoreScriptsPages.RobloxCoreScriptsPagesRoot),
			pageStrings = require(Parent.RobloxCoreScriptsPages.RobloxCoreScriptsPagesStrings)
		})
		local Chrome = RobloxCoreScripts.app.chrome
		local Layout = RobloxCoreScripts.app.layout
		RobloxCoreScripts.app.shell.navigation.navigate("Games")
		local ActiveHeaderKeyResult = Chrome.activeHeaderKey(false)
		local BarHeight = Chrome.headerFrameOf(ActiveHeaderKeyResult)(false).barHeight
		ExpectFunction(BarHeight).toBeGreaterThan(0)
		ExpectFunction(Chrome.headerBarOf(ActiveHeaderKeyResult)(false).visible).toBe(true)
		local Y = Layout.windowFrame(false).rect.y
		ExpectFunction(Chrome.headerFrameOf(ActiveHeaderKeyResult)(false).statusBar).toBe(0)
		ExpectFunction(Y).toBeLessThan(58)
		config1.TopbarInset = Rect.new(0, 0, 100, 58)
		
		for _, value1 in List do
			value1()
		end
		ExpectFunction(Layout.windowFrame(false).rect.y).toBe(58)
		ExpectFunction(Chrome.headerFrameOf(ActiveHeaderKeyResult)(false).statusBar).toBe(0)
		ExpectFunction(Chrome.insetsOf(ActiveHeaderKeyResult)(false).top).toBe(BarHeight)
		config1.TopbarInset = Rect.new(0, 0, 100, 36)
		
		for _, value2 in List do
			value2()
		end
		ExpectFunction(Layout.windowFrame(false).rect.y).toBe(36)
		ExpectFunction(Chrome.insetsOf(ActiveHeaderKeyResult)(false).top).toBe(BarHeight)
		RobloxCoreScripts.destroy()
	end)
	ItFunction("reports the Rose chrome's keep-out areas as the top bar inset until destroyed", function()
		-- upvalues: List1 (upval), Y (upval), RobloxCoreScriptsModule (upval), Parent (upval), ExpectFunction (upval)
		List1 = {}
		Y = 0
		local RobloxCoreScripts = RobloxCoreScriptsModule.createRobloxCoreScripts({
			registry = require(Parent.RobloxCoreScriptsPages.RobloxCoreScriptsPagesRoot),
			pageStrings = require(Parent.RobloxCoreScriptsPages.RobloxCoreScriptsPagesStrings)
		})
		local Chrome = RobloxCoreScripts.chrome
		local CountList1 = #List1
		ExpectFunction(CountList1).toBe(1)
		ExpectFunction(List1[1].Height).toBe(58)
		Chrome.reportKeepOutArea("Pill", Vector2.new(0, 8), Vector2.new(100, 40))
		ExpectFunction(#List1).toBe(CountList1 + 1)
		RobloxCoreScripts.destroy()
		local CountList11 = #List1
		Chrome.removeKeepOutArea("Pill")
		ExpectFunction(#List1).toBe(CountList11)
	end)
	ItFunction("opens the sheet from R2 with nothing selected, and Back toggles it", function()
		-- upvalues: RobloxCoreScriptsModule (upval), Parent (upval), GetFunction (upval), t (upval), ExpectFunction (upval)
		local RobloxCoreScripts = RobloxCoreScriptsModule.createRobloxCoreScripts({
			registry = require(Parent.RobloxCoreScriptsPages.RobloxCoreScriptsPagesRoot),
			pageStrings = require(Parent.RobloxCoreScriptsPages.RobloxCoreScriptsPagesStrings)
		})
		local Shell = RobloxCoreScripts.app.shell
		local GetResult = GetFunction(require(Parent.Host.RuntimeHost).getRuntimeHost())
		
		if GetResult == nil then
			error("the shell registers its transient requests with the host")
		end
		local AppShortcutRoseOpen = t["AppShortcut.rose.open"]
		ExpectFunction(AppShortcutRoseOpen).never.toBeNil()
		ExpectFunction(AppShortcutRoseOpen.handler("AppShortcut.rose.open", Enum.UserInputState.Begin, { KeyCode = Enum.KeyCode.ButtonR2 })).toBe(Enum.ContextActionResult.Sink)
		ExpectFunction(GetResult.drawerOpen(false)).toBe(true)
		ExpectFunction(Shell.commands.handleBackButton()).toBe(true)
		ExpectFunction(GetResult.drawerOpen(false)).toBe(false)
		ExpectFunction(GetResult.drawerClosing(false)).toBe(true)
		ExpectFunction(Shell.commands.handleBackButton()).toBe(true)
		ExpectFunction(GetResult.drawerOpen(false)).toBe(true)
		RobloxCoreScripts.destroy()
		ExpectFunction(t["AppShortcut.rose.open"]).toBeNil()
	end)
end)