local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
Jest.mock(Parent.Adaptivity.Display.shouldUseDeviceSafeInsets, function(): boolean
	return true
end)
local v1 = nil
Jest.mock(Parent.Adaptivity.Input.getInputStore, function()
	-- upvalues: v1 (ref)
	return function()
		-- upvalues: v1 (upval)
		return v1
	end
end)
local SignalsModule = require(Parent.Signals)
local AppLayoutsModule = require(Parent.AppShell.AppLayouts)
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local CreateRootLayoutModule = require(Parent.AppShell.createRootLayout)
local CreateFakeInputStoreModule = require(Parent.Dev.AdaptivityDev.createFakeInputStore)
local ShellTestStructureModule = require(Parent.Dev.AppShellDev.shellTestStructure)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEachFunction)
local Destroys = {}
AfterEachFunction(function()
	-- upvalues: Destroys (copy)
	for i = #Destroys, 1, -1 do
		Destroys[i]()
	end
	table.clear(Destroys)
end)
local Tbl = {}

local function record(p1, p2)
	-- upvalues: Tbl (copy)
	Tbl[p1.name] = p2
	
	return {}
end

local Names = { "Menu", "Alert", "Center" }

local function _(ViewportDisplaySize)
	return {
		ViewportDisplaySize = ViewportDisplaySize,
		GetPropertyChangedSignal = function()
			return {
				Connect = function()
					return { Disconnect = function() end }
				end
			}
		end
	}
end

local function setup(Vector, p1, p2, ViewportDisplaySize)
	-- upvalues: Callback (copy), CreateFakeInputStoreModule (copy), v1 (ref), ShellTestStructureModule (copy), AppLayoutsModule (copy), record (copy), CreateAppShellModule (copy), CreateChromeLayoutStoreModule (copy), CreateRootLayoutModule (copy), SignalsModule (copy), Destroys (copy)
	local CallbackResult, CallbackResult2 = Callback({
		viewport = Vector,
		guiService = if ViewportDisplaySize then {
			ViewportDisplaySize = ViewportDisplaySize,
			GetPropertyChangedSignal = function()
				return {
					Connect = function()
						return { Disconnect = function() end }
					end
				}
			end
		} else nil
	})
	local FakeInputStoreModule = CreateFakeInputStoreModule()
	FakeInputStoreModule.setLastInputMode("Focus")
	v1 = FakeInputStoreModule
	local ShellTestStructureModuleResult = ShellTestStructureModule({
		bar = { "Home" },
		transients = {
			AppLayoutsModule.transient("Menu", { sheet = {} }, nil, nil, record),
			AppLayoutsModule.transient("Alert", { dialog = {} }, nil, nil, record),
			AppLayoutsModule.transient("Center", { sheet = { preferCenterSheet = true } }, nil, nil, record)
		}
	})
	local AppShellModule = CreateAppShellModule({
		registry = ShellTestStructureModuleResult.registry,
		navigationStructure = ShellTestStructureModuleResult.structure,
		display = CallbackResult2
	})
	CallbackResult.navigation = AppShellModule.navigation
	local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
	local RootLayoutModule = CreateRootLayoutModule({
		shell = AppShellModule,
		display = CallbackResult2,
		chromeLayout = ChromeLayoutStoreModule,
		safeArea = SignalsModule.createSignal({
			coreUiTop = 0,
			left = p1.left,
			top = p1.top,
			right = p1.right,
			bottom = p1.bottom
		}),
		overscanMargin = SignalsModule.createSignal(p2)
	})
	table.insert(Destroys, RootLayoutModule.destroy)
	table.insert(Destroys, AppShellModule.destroy)
	
	return RootLayoutModule, CallbackResult2, ChromeLayoutStoreModule, AppShellModule
end

local config = { left = 0, top = 0, right = 0, bottom = 0 }
local config1 = { left = 96, top = 54, right = 96, bottom = 54 }
DescribeFunction("appArea", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), config (copy), config1 (copy), Names (copy), Tbl (copy)
	ItFunction("is the gui inset by the overscan margin on a console, and the gui is the viewport", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup(Vector2.new(1900, 1080), { left = 20, top = 0, right = 0, bottom = 0 }, { left = 96, top = 54, right = 96, bottom = 54 })
		ExpectFunction(SetupResult.guiSize(false)).toEqual(Vector2.new(1900, 1080))
		ExpectFunction(SetupResult.appArea(false)).toEqual({ x = 96, y = 54, width = 1708, height = 972 })
	end)
	ItFunction("is the whole gui at its origin with no overscan margin", function()
		-- upvalues: setup (upval), config (upval), ExpectFunction (upval)
		ExpectFunction(setup(Vector2.new(750, 369), { left = 47, top = 0, right = 47, bottom = 21 }, config).appArea(false)).toEqual({ x = 0, y = 0, width = 750, height = 369 })
	end)
	ItFunction("ends at the gui's bottom on a notch phone in portrait: the insets lie outside the viewport", function()
		-- upvalues: setup (upval), config (upval), ExpectFunction (upval)
		local SetupResult = setup(Vector2.new(401, 777), { left = 0, top = 62, right = 0, bottom = 34 }, config)
		ExpectFunction(SetupResult.guiSize(false)).toEqual(Vector2.new(401, 777))
		local AppAreaResult = SetupResult.appArea(false)
		ExpectFunction(AppAreaResult.y + AppAreaResult.height).toBe(SetupResult.guiSize(false).Y)
	end)
	ItFunction("follows a viewport change", function()
		-- upvalues: setup (upval), config (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup(Vector2.new(1920, 1080), config, { left = 96, top = 54, right = 96, bottom = 54 })
		SetupResult2.setViewportSize(Vector2.new(1280, 720))
		ExpectFunction(SetupResult.appArea(false)).toEqual({ x = 96, y = 54, width = 1088, height = 612 })
	end)
	ItFunction("gives the content region the app area's width less the rail, and its height", function()
		-- upvalues: setup (upval), config (upval), config1 (upval), ExpectFunction (upval)
		local SetupResult, _, SetupResult3 = setup(Vector2.new(1920, 1080), config, config1)
		SetupResult3.setLeftInset(72)
		ExpectFunction(SetupResult.composition(false).regions.navigation).toEqual({ x = 0, y = 0, width = 72, height = 972 })
		ExpectFunction(SetupResult.composition(false).regions.content).toEqual({ x = 72, y = 0, width = 1656, height = 972 })
	end)
	ItFunction("ends the content region at the gui's right edge on a notch phone in landscape", function()
		-- upvalues: setup (upval), config (upval), ExpectFunction (upval)
		local SetupResult, _, SetupResult3 = setup(Vector2.new(844, 390), { left = 47, top = 0, right = 47, bottom = 0 }, config)
		SetupResult3.setLeftInset(72)
		local Content = SetupResult.composition(false).regions.content
		ExpectFunction(Content.x + Content.width).toBe(SetupResult.guiSize(false).X)
	end)
	ItFunction("lays the content region out in the whole gui with no overscan margin", function()
		-- upvalues: setup (upval), config (upval), ExpectFunction (upval)
		ExpectFunction(setup(Vector2.new(1280, 800), config, config).composition(false).regions.content).toEqual({ x = 0, y = 0, width = 1280, height = 800 })
	end)
	ItFunction("starts an entry's content bounds at the app area's origin, in screen space", function()
		-- upvalues: setup (upval), config (upval), config1 (upval), ExpectFunction (upval)
		local SetupResult, _, _, SetupResult4 = setup(Vector2.new(1920, 1080), config, config1)
		local ContentBounds = SetupResult.chromeLayoutOf(SetupResult4.active(false).activePage.key).getContentBounds(false)
		ExpectFunction(ContentBounds.min).toEqual(Vector2.new(96, 54))
		ExpectFunction(ContentBounds.max).toEqual(Vector2.new(1824, 1026))
	end)
	ItFunction("keeps breakpoints, design width and the notification placement on the full viewport", function()
		-- upvalues: setup (upval), config (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup(Vector2.new(640, 1000), config, { left = 32, top = 50, right = 32, bottom = 50 })
		local SetupResult1, SetupResult2_1 = setup(Vector2.new(640, 1000), config, config)
		ExpectFunction(SetupResult2.getDesignSpaceViewportWidth(false)).toBe(SetupResult2_1.getDesignSpaceViewportWidth(false))
		ExpectFunction(SetupResult2.getPlatformScale(false)).toBe(SetupResult2_1.getPlatformScale(false))
		ExpectFunction(SetupResult.notificationPlacement(false)).toBe("TopRight")
		ExpectFunction(SetupResult.notificationPlacement(false)).toBe(SetupResult1.notificationPlacement(false))
	end)
	ItFunction("keeps Foundation's overlay widths at the viewport's on a notch phone in landscape", function()
		-- upvalues: Names (upval), Tbl (upval), setup (upval), config (upval), ExpectFunction (upval)
		local function widths(p1)
			-- upvalues: Names (upval), Tbl (upval), setup (upval), config (upval)
			local WidthResults = {}
			
			for _, name in Names do
				table.clear(Tbl)
				local SetupResult, _, _, SetupResult4 = setup(Vector2.new(430, 369), p1, config)
				SetupResult4.navigation.navigate(name)
				WidthResults[name] = Tbl[name].width(false)
				SetupResult.destroy()
				SetupResult4.destroy()
			end
			return WidthResults
		end
		
		ExpectFunction((widths({ left = 47, top = 0, right = 47, bottom = 21 }))).toEqual((widths(config)))
	end)
	ItFunction("keeps a bottom sheet's width at the viewport's on a Small display in portrait with side insets", function()
		-- upvalues: Tbl (upval), setup (upval), config (upval), ExpectFunction (upval)
		local function sheetWidth(p1)
			-- upvalues: Tbl (upval), setup (upval), config (upval), ExpectFunction (upval)
			table.clear(Tbl)
			local SetupResult, SetupResult2, _, SetupResult4 = setup(Vector2.new(401, 777), p1, config, Enum.DisplaySize.Small)
			ExpectFunction(SetupResult2.getDisplaySize(false)).toBe(Enum.DisplaySize.Small)
			SetupResult4.navigation.navigate("Menu")
			local WidthResult = Tbl.Menu.width(false)
			SetupResult.destroy()
			SetupResult4.destroy()
			
			return WidthResult
		end
		
		ExpectFunction((sheetWidth({ left = 20, top = 62, right = 20, bottom = 34 }))).toBe((sheetWidth(config)))
	end)
	ItFunction("keeps Foundation's overlays on the device insets only on a console", function()
		-- upvalues: Names (upval), Tbl (upval), setup (upval), ExpectFunction (upval), config (upval), config1 (upval)
		local config2 = { left = 44, top = 0, right = 0, bottom = 0 }
		
		local function overlayGeometry(p1)
			-- upvalues: Names (upval), Tbl (upval), setup (upval), config2 (copy), ExpectFunction (upval)
			local t = {}
			
			for _, name in Names do
				table.clear(Tbl)
				local SetupResult, _, _, SetupResult4 = setup(Vector2.new(1920, 1080), config2, p1)
				SetupResult4.navigation.navigate(name)
				local Entry = Tbl[name]
				ExpectFunction({ name = name, isBuilt = Entry ~= nil }).toEqual({ isBuilt = true, name = name })
				t[name] = {
					width = Entry.width(false),
					bounds = Entry.chromeLayout.getContentBounds(false)
				}
				SetupResult.destroy()
				SetupResult4.destroy()
			end
			return t
		end
		
		local OverlayGeometryResult = overlayGeometry(config)
		ExpectFunction((overlayGeometry(config1))).toEqual(OverlayGeometryResult)
		
		for _, name in Names do
			ExpectFunction(OverlayGeometryResult[name].bounds).toEqual({ min = Vector2.zero, max = Vector2.new(1920, 1080) })
		end
	end)
end)