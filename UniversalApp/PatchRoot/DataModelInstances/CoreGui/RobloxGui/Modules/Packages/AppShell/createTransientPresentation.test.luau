local Parent = script:FindFirstAncestor("AppShell").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local CreateTransientPresentationModule = require(script.Parent.createTransientPresentation)

local function _(Key, Element)
	return { entry = { key = Key }, element = Element }
end

local function setup()
	-- upvalues: SignalsModule (copy), CreateTransientPresentationModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal({
		isSupportUnderOverlay = false,
		scrimHeaderKey = nil,
		main = {},
		support = {},
		transients = {},
		appTransients = {}
	})
	local v1 = "home"
	local v2 = nil
	local Signal1, Signal2_1 = SignalsModule.createSignal(Vector2.new(400, 800))
	local Signal3, Signal2_2 = SignalsModule.createSignal({
		left = 0,
		top = 0,
		right = 0,
		bottom = 0,
		coreUiTop = 0
	})
	local Signal4, Signal2_3 = SignalsModule.createSignal(0)
	
	return CreateTransientPresentationModule({
		surfaces = Signal,
		viewportHeight = function(p1)
			-- upvalues: Signal1 (copy)
			return Signal1(p1).Y
		end,
		safeArea = Signal3,
		keyboardHeight = Signal4,
		activeContextKey = function()
			-- upvalues: v1 (ref)
			return v1
		end,
		promotedFrom = function()
			-- upvalues: v2 (ref)
			return v2
		end,
		activePageKey = function(): string
			return "home"
		end,
		isBottomSheet = function(): boolean
			return false
		end,
		isRevealReady = function(): boolean
			return true
		end,
		spotlightAnchor = function()
			return function()
				return nil
			end
		end
	}), function(Transients, p1)
		-- upvalues: Signal2 (copy)
		Signal2({
			isSupportUnderOverlay = false,
			scrimHeaderKey = nil,
			main = {},
			support = {},
			transients = Transients,
			appTransients = p1 or {}
		})
	end, function(p1, p2)
		-- upvalues: v1 (ref), v2 (ref)
		v1 = p1
		v2 = p2
	end, Signal2_1, Signal2_2, Signal2_3
end

local _ = function(List)
	local List1 = {}
	
	for i in List do
		table.insert(List1, i)
	end
	table.sort(List1)
	
	return List1
end

DescribeFunction("createTransientPresentation", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy), SignalsModule (copy)
	ItFunction("drops a closing Spotlight's record when another Spotlight opens and ends it", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		local Context = SetupResult.entries("context")
		SetupResult2({ { element = "spotlight", entry = { key = "p1" } } })
		ExpectFunction(#Context(false).surfaces).toBe(1)
		local P1 = SetupResult.spotlight("p1", "a")
		SetupResult2({})
		local List = {}
		
		for i in Context(false).closing do
			table.insert(List, i)
		end
		table.sort(List)
		ExpectFunction(#List).toBe(1)
		ExpectFunction(SetupResult.spotlight("p1", "a")).toBe(P1)
		SetupResult2({ { element = "spotlight", entry = { key = "p2" } } })
		local List1 = {}
		
		for i1 in Context(false).closing do
			table.insert(List1, i1)
		end
		table.sort(List1)
		ExpectFunction(#List1).toBe(0)
		ExpectFunction(SetupResult.spotlight("p1", "a")).never.toBe(P1)
	end)
	ItFunction("discards a Spotlight's record that never became a surface, and keeps one that is shown or closing", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		local Context = SetupResult.entries("context")
		local Q1 = SetupResult.spotlight("q1", "a")
		SetupResult.discardUnshownSpotlight("q1")
		ExpectFunction(SetupResult.spotlight("q1", "a")).never.toBe(Q1)
		SetupResult2({ { element = "spotlight", entry = { key = "p1" } } })
		ExpectFunction(#Context(false).surfaces).toBe(1)
		local P1 = SetupResult.spotlight("p1", "a")
		SetupResult.discardUnshownSpotlight("p1")
		ExpectFunction(SetupResult.spotlight("p1", "a")).toBe(P1)
		SetupResult2({})
		local List = {}
		
		for i in Context(false).closing do
			table.insert(List, i)
		end
		table.sort(List)
		ExpectFunction(#List).toBe(1)
		SetupResult.discardUnshownSpotlight("p1")
		ExpectFunction(SetupResult.spotlight("p1", "a")).toBe(P1)
	end)
	ItFunction("keeps a Sheet that leaves without closing itself until sheetClosed, and drops its record then", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		local Context = SetupResult.entries("context")
		SetupResult2({
			{ element = "sheet", entry = { key = "s1" } },
			{ element = "dialog", entry = { key = "d1" } }
		})
		ExpectFunction(#Context(false).surfaces).toBe(2)
		local S1 = SetupResult.sheet("s1")
		SetupResult2({})
		ExpectFunction(Context(false).surfaces).toEqual({})
		local List = {}
		
		for i in Context(false).closing do
			table.insert(List, i)
		end
		table.sort(List)
		ExpectFunction(List).toEqual({ "s1" })
		ExpectFunction(SetupResult.sheet("s1")).toBe(S1)
		SetupResult.sheetClosed("s1")
		local List1 = {}
		
		for i1 in Context(false).closing do
			table.insert(List1, i1)
		end
		table.sort(List1)
		ExpectFunction(List1).toEqual({})
		ExpectFunction(SetupResult.sheet("s1")).never.toBe(S1)
	end)
	ItFunction("notifies a tracked reader when a closing Sheet finishes leaving, with a new closing table", function()
		-- upvalues: setup (upval), SignalsModule (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		local Context = SetupResult.entries("context")
		SetupResult2({ { element = "sheet", entry = { key = "s1" } } })
		local Closings = {}
		local Effect: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: Closings (copy), Context (copy)
			table.insert(Closings, Context(p1).closing)
		end)
		SetupResult2({})
		local Closing = Closings[#Closings]
		local List = {}
		
		for i in Closing do
			table.insert(List, i)
		end
		table.sort(List)
		ExpectFunction(List).toEqual({ "s1" })
		SetupResult.sheetClosed("s1")
		ExpectFunction(Closings[#Closings]).never.toBe(Closing)
		local List1 = {}
		
		for i1 in Closings[#Closings] do
			table.insert(List1, i1)
		end
		table.sort(List1)
		ExpectFunction(List1).toEqual({})
		local List2 = {}
		
		for i2 in Closing do
			table.insert(List2, i2)
		end
		table.sort(List2)
		ExpectFunction(List2).toEqual({ "s1" })
		Effect()
	end)
	ItFunction("does not keep a self-closed Sheet", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup()
		local Context = SetupResult.entries("context")
		SetupResult2({ { element = "sheet", entry = { key = "s1" } } })
		Context(false)
		SetupResult.markSelfClosed("s1")
		SetupResult2({})
		local List = {}
		
		for i in Context(false).closing do
			table.insert(List, i)
		end
		table.sort(List)
		ExpectFunction(List).toEqual({})
	end)
	ItFunction("does not keep a context Sheet leaving with its Screen Context; the app layer keeps its own", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		local Context = SetupResult.entries("context")
		local App = SetupResult.entries("app")
		SetupResult2({ { element = "sheet", entry = { key = "s1" } } }, { { element = "sheet", entry = { key = "a1" } } })
		Context(false)
		App(false)
		SetupResult3("games")
		SetupResult2({}, {})
		local List = {}
		
		for i in Context(false).closing do
			table.insert(List, i)
		end
		table.sort(List)
		ExpectFunction(List).toEqual({})
		local List1 = {}
		
		for i1 in App(false).closing do
			table.insert(List1, i1)
		end
		table.sort(List1)
		ExpectFunction(List1).toEqual({ "a1" })
	end)
	ItFunction("keeps the Sheet the context change promoted until sheetClosed", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2, SetupResult3 = setup()
		local Context = SetupResult.entries("context")
		SetupResult2({
			{ element = "sheet", entry = { key = "s0" } },
			{ element = "sheet", entry = { key = "s1" } }
		})
		Context(false)
		SetupResult3("promoted", "s1")
		SetupResult2({})
		local List = {}
		
		for i in Context(false).closing do
			table.insert(List, i)
		end
		table.sort(List)
		ExpectFunction(List).toEqual({ "s1" })
		SetupResult.sheetClosed("s1")
		local List1 = {}
		
		for i1 in Context(false).closing do
			table.insert(List1, i1)
		end
		table.sort(List1)
		ExpectFunction(List1).toEqual({})
	end)
	ItFunction("derives the overlay and screen heights from the viewport (the device safe area, as Foundation's overlay gui) and the keyboard, 0 until an overlay is registered", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, _, _, SetupResult4, SetupResult5, SetupResult6 = setup()
		ExpectFunction(SetupResult.overlayHeight(false)).toBe(0)
		ExpectFunction(SetupResult.screenHeight(false)).toBe(0)
		local SetOverlayResult: () -> () = SetupResult.setOverlay({})
		ExpectFunction(SetupResult.overlayHeight(false)).toBe(800)
		ExpectFunction(SetupResult.screenHeight(false)).toBe(800)
		SetupResult4(Vector2.new(400, 700))
		SetupResult5({
			left = 0,
			top = 40,
			right = 0,
			bottom = 20,
			coreUiTop = 0
		})
		ExpectFunction(SetupResult.overlayHeight(false)).toBe(700)
		ExpectFunction(SetupResult.screenHeight(false)).toBe(700)
		SetupResult6(300)
		ExpectFunction(SetupResult.overlayHeight(false)).toBe(420)
		ExpectFunction(SetupResult.screenHeight(false)).toBe(700)
		SetupResult6(0)
		local SetOverlayResult1: () -> () = SetupResult.setOverlay({})
		SetOverlayResult()
		ExpectFunction(SetupResult.overlayHeight(false)).toBe(700)
		SetOverlayResult1()
		ExpectFunction(SetupResult.overlayHeight(false)).toBe(0)
		ExpectFunction(SetupResult.screenHeight(false)).toBe(0)
	end)
end)