local Parent = script:FindFirstAncestor("PageRuntime").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DriveScrollModule = require(Parent.Dev.PageRuntimeDev.driveScroll)
local ConnectEndReachedModule = require(Parent.PageRuntime.connectEndReached)
local PageScrollStoreModule = require(Parent.PageRuntime.PageScrollStore)
local ViewModelPropsFunction = require(Parent.PageRuntime.viewModelProps).viewModelProps
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local SignalsModule = require(Parent.Signals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local SelectionChanged = {
	Connect = function()
		return { Disconnect = function() end }
	end
}

local function scrollingFrame(Y, Y1, Y2)
	-- upvalues: SelectionChanged (copy)
	return {
		AbsolutePosition = Vector2.zero,
		GetPropertyChangedSignal = function()
			-- upvalues: SelectionChanged (upval)
			return SelectionChanged
		end,
		SelectionChanged = SelectionChanged,
		CanvasPosition = Vector2.new(0, Y),
		AbsoluteWindowSize = Vector2.new(100, Y1),
		AbsoluteCanvasSize = Vector2.new(100, Y2)
	}
end

local function _(p1)
	-- upvalues: SignalsModule (copy)
	local v1 = 0
	
	return function()
		-- upvalues: v1 (ref)
		return v1
	end, (SignalsModule.createEffect(function(p2)
		-- upvalues: p1 (copy), v1 (ref)
		if p1.getIsEndReached(p2) then
			v1 += 1
		end
	end))
end

DescribeFunction("isEndReached", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy)
	ItFunction("is false until measured, true at or within the threshold of the end", function()
		-- upvalues: ExpectFunction (upval)
		local IsEndReachedModule = require(script.Parent.isEndReached)
		ExpectFunction(IsEndReachedModule(0, 0, 0, nil)).toBe(false)
		ExpectFunction(IsEndReachedModule(0, 100, 500, nil)).toBe(false)
		ExpectFunction(IsEndReachedModule(400, 100, 500, nil)).toBe(true)
		ExpectFunction(IsEndReachedModule(350, 100, 500, 50)).toBe(true)
		ExpectFunction(IsEndReachedModule(349, 100, 500, 50)).toBe(false)
		ExpectFunction(IsEndReachedModule(0, 500, 100, nil)).toBe(true)
	end)
	ItFunction("measures to the real content end when it is before the canvas end", function()
		-- upvalues: ExpectFunction (upval)
		local IsEndReachedModule = require(script.Parent.isEndReached)
		ExpectFunction(IsEndReachedModule(250, 100, 500, 50, 400)).toBe(true)
		ExpectFunction(IsEndReachedModule(250, 100, 500, 50, nil)).toBe(false)
		ExpectFunction(IsEndReachedModule(250, 100, 500, 50, 900)).toBe(false)
	end)
end)
DescribeFunction("createPageScrollStore", function()
	-- upvalues: ItFunction (copy), PageScrollStoreModule (copy), SignalsModule (copy), DriveScrollModule (copy), ExpectFunction (copy), scrollingFrame (copy)
	ItFunction("notifies end reached once per entry into the end zone, honouring the threshold", function()
		-- upvalues: PageScrollStoreModule (upval), SignalsModule (upval), DriveScrollModule (upval), ExpectFunction (upval)
		local PageScrollStoreModuleResult = PageScrollStoreModule()
		local v1 = 0
		
		local function v15()
			-- upvalues: v1 (ref)
			return v1
		end
		
		local Effect: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: PageScrollStoreModuleResult (copy), v1 (ref)
			if PageScrollStoreModuleResult.getIsEndReached(p1) then
				v1 += 1
			end
		end)
		DriveScrollModule.setViewport(PageScrollStoreModuleResult, 100)
		PageScrollStoreModuleResult.setContentHeight(500)
		PageScrollStoreModuleResult.setEndReachedThreshold(50)
		DriveScrollModule.scrollTo(PageScrollStoreModuleResult, 340)
		ExpectFunction(v15()).toBe(0)
		DriveScrollModule.scrollTo(PageScrollStoreModuleResult, 350)
		DriveScrollModule.scrollTo(PageScrollStoreModuleResult, 380)
		ExpectFunction(v15()).toBe(1)
		DriveScrollModule.scrollTo(PageScrollStoreModuleResult, 0)
		DriveScrollModule.scrollTo(PageScrollStoreModuleResult, 400)
		ExpectFunction(v15()).toBe(2)
		Effect()
	end)
	ItFunction("applies window and canvas together without a transient end reached", function()
		-- upvalues: PageScrollStoreModule (upval), DriveScrollModule (upval), SignalsModule (upval), scrollingFrame (upval), ExpectFunction (upval)
		local PageScrollStoreModuleResult = PageScrollStoreModule()
		DriveScrollModule.scrollTo(PageScrollStoreModuleResult, 2000)
		DriveScrollModule.setViewport(PageScrollStoreModuleResult, 400)
		PageScrollStoreModuleResult.setContentHeight(2410)
		local v1 = 0
		
		local function v19()
			-- upvalues: v1 (ref)
			return v1
		end
		
		local Effect: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: PageScrollStoreModuleResult (copy), v1 (ref)
			if PageScrollStoreModuleResult.getIsEndReached(p1) then
				v1 += 1
			end
		end)
		PageScrollStoreModuleResult.setExtentsFromScrollingFrame((scrollingFrame(2000, 428, 2438)))
		Effect()
		ExpectFunction(v19()).toBe(0)
		ExpectFunction({
			PageScrollStoreModuleResult.getViewportHeight(false),
			PageScrollStoreModuleResult.getContentHeight(false)
		}).toEqual({ 428, 2438 })
	end)
	ItFunction("records the frame geometry when the frame is set", function()
		-- upvalues: PageScrollStoreModule (upval), DriveScrollModule (upval), SignalsModule (upval), scrollingFrame (upval), ExpectFunction (upval)
		local PageScrollStoreModuleResult = PageScrollStoreModule()
		DriveScrollModule.setViewport(PageScrollStoreModuleResult, 100)
		PageScrollStoreModuleResult.setContentHeight(150)
		local v1 = 0
		
		local function v23()
			-- upvalues: v1 (ref)
			return v1
		end
		
		local Effect: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: PageScrollStoreModuleResult (copy), v1 (ref)
			if PageScrollStoreModuleResult.getIsEndReached(p1) then
				v1 += 1
			end
		end)
		local ScrollingFrameResult = scrollingFrame(40, 200, 1000)
		PageScrollStoreModuleResult.setScrollingFrame(ScrollingFrameResult)
		Effect()
		ExpectFunction(PageScrollStoreModuleResult.getScrollingFrame(false)).toBe(ScrollingFrameResult)
		ExpectFunction({
			PageScrollStoreModuleResult.getCanvasPosition(false),
			PageScrollStoreModuleResult.getViewportHeight(false),
			PageScrollStoreModuleResult.getContentHeight(false)
		}).toEqual({ 40, 200, 1000 })
		ExpectFunction(v23()).toBe(0)
	end)
end)
DescribeFunction("createPageScrollStore trailing spinner", function()
	-- upvalues: ItFunction (copy), PageScrollStoreModule (copy), SignalsModule (copy), scrollingFrame (copy), DriveScrollModule (copy), ExpectFunction (copy)
	local function _(Y)
		return { AbsoluteSize = Vector2.new(100, Y) }
	end
	
	ItFunction("measures the end above the spinner, and fires again at the new end when the rows add exactly its height", function()
		-- upvalues: PageScrollStoreModule (upval), SignalsModule (upval), scrollingFrame (upval), DriveScrollModule (upval), ExpectFunction (upval)
		local PageScrollStoreModuleResult = PageScrollStoreModule()
		local v1 = 0
		
		local function v29()
			-- upvalues: v1 (ref)
			return v1
		end
		
		local Effect: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: PageScrollStoreModuleResult (copy), v1 (ref)
			if PageScrollStoreModuleResult.getIsEndReached(p1) then
				v1 += 1
			end
		end)
		PageScrollStoreModuleResult.setExtentsFromScrollingFrame((scrollingFrame(600, 400, 1000)))
		DriveScrollModule.scrollTo(PageScrollStoreModuleResult, 600)
		ExpectFunction(v29()).toBe(1)
		local config = { AbsoluteSize = Vector2.new(100, 50) }
		PageScrollStoreModuleResult.setTrailingSpinner(config)
		PageScrollStoreModuleResult.setExtentsFromScrollingFrame((scrollingFrame(600, 400, 1050)))
		ExpectFunction(v29()).toBe(1)
		DriveScrollModule.scrollTo(PageScrollStoreModuleResult, 500)
		config.AbsoluteSize = Vector2.new(100, 0)
		PageScrollStoreModuleResult.setTrailingSpinner(config)
		ExpectFunction(PageScrollStoreModuleResult.getContentHeight(false)).toBe(1050)
		ExpectFunction(v29()).toBe(1)
		DriveScrollModule.scrollTo(PageScrollStoreModuleResult, 650)
		Effect()
		ExpectFunction(v29()).toBe(2)
	end)
end)
DescribeFunction("connectEndReached", function()
	-- upvalues: ItFunction (copy), PageScrollStoreModule (copy), SignalsModule (copy), ConnectEndReachedModule (copy), DriveScrollModule (copy), ExpectFunction (copy), ViewModelPropsFunction (copy)
	ItFunction("calls the ViewModel's onEndReached once per entry, and keeps it out of View props", function()
		-- upvalues: PageScrollStoreModule (upval), SignalsModule (upval), ConnectEndReachedModule (upval), DriveScrollModule (upval), ExpectFunction (upval), ViewModelPropsFunction (upval)
		local PageScrollStoreModuleResult = PageScrollStoreModule()
		local Count = 0
		local config = {
			label = SignalsModule.createSignal("hi"),
			onEndReached = function()
				-- upvalues: Count (ref)
				Count += 1
			end
		}
		local ConnectEndReachedModuleResult: () -> () = ConnectEndReachedModule(PageScrollStoreModuleResult, config)
		DriveScrollModule.setViewport(PageScrollStoreModuleResult, 100)
		PageScrollStoreModuleResult.setContentHeight(300)
		DriveScrollModule.scrollTo(PageScrollStoreModuleResult, 200)
		DriveScrollModule.scrollTo(PageScrollStoreModuleResult, 210)
		ConnectEndReachedModuleResult()
		DriveScrollModule.scrollTo(PageScrollStoreModuleResult, 0)
		DriveScrollModule.scrollTo(PageScrollStoreModuleResult, 200)
		ExpectFunction(Count).toBe(1)
		ExpectFunction(ViewModelPropsFunction(config, false)).toEqual({ label = "hi" })
	end)
end)
DescribeFunction("registerEndReached", function()
	-- upvalues: SignalsModule (copy), DriveScrollModule (copy), ItFunction (copy), PageScrollStoreModule (copy), ConnectEndReachedModule (copy), ExpectFunction (copy)
	local function register(p1, p2, p3)
		-- upvalues: SignalsModule (upval), DriveScrollModule (upval)
		local Signal, Signal2 = SignalsModule.createSignal(p3 == nil or p3)
		local Signal1, Signal2_1 = SignalsModule.createSignal(p2)
		local Count = 0
		local RegisterEndReachedResult = p1.registerEndReached({
			threshold = 50,
			onEndReached = function()
				-- upvalues: Count (ref)
				Count += 1
			end,
			enabled = Signal,
			realContentEnd = Signal1
		})
		DriveScrollModule.setViewport(p1, 100)
		p1.setContentHeight(1000)
		
		return function()
			-- upvalues: Count (ref)
			return Count
		end, Signal2, Signal2_1, RegisterEndReachedResult
	end
	
	ItFunction("fires on entering the zone at the real content end, before the canvas end, and fires again on re-entering after leaving it", function()
		-- upvalues: PageScrollStoreModule (upval), ConnectEndReachedModule (upval), register (copy), DriveScrollModule (upval), ExpectFunction (upval)
		local PageScrollStoreModuleResult = PageScrollStoreModule()
		local ConnectEndReachedModuleResult: () -> () = ConnectEndReachedModule(PageScrollStoreModuleResult, {})
		local RegisterResult = register(PageScrollStoreModuleResult, 500)
		DriveScrollModule.scrollTo(PageScrollStoreModuleResult, 340)
		ExpectFunction(RegisterResult()).toBe(0)
		DriveScrollModule.scrollTo(PageScrollStoreModuleResult, 350)
		DriveScrollModule.scrollTo(PageScrollStoreModuleResult, 380)
		ExpectFunction(RegisterResult()).toBe(1)
		DriveScrollModule.scrollTo(PageScrollStoreModuleResult, 0)
		DriveScrollModule.scrollTo(PageScrollStoreModuleResult, 400)
		ExpectFunction(RegisterResult()).toBe(2)
		ConnectEndReachedModuleResult()
	end)
	ItFunction("is suppressed while disabled and fires on enabling inside the zone", function()
		-- upvalues: PageScrollStoreModule (upval), ConnectEndReachedModule (upval), register (copy), DriveScrollModule (upval), ExpectFunction (upval)
		local PageScrollStoreModuleResult = PageScrollStoreModule()
		local ConnectEndReachedModuleResult: () -> () = ConnectEndReachedModule(PageScrollStoreModuleResult, {})
		local RegisterResult, RegisterResult2 = register(PageScrollStoreModuleResult, 500, false)
		DriveScrollModule.scrollTo(PageScrollStoreModuleResult, 400)
		ExpectFunction(RegisterResult()).toBe(0)
		RegisterResult2(true)
		ExpectFunction(RegisterResult()).toBe(1)
		ConnectEndReachedModuleResult()
	end)
	ItFunction("follows the real end as it moves and stops when unregistered", function()
		-- upvalues: PageScrollStoreModule (upval), ConnectEndReachedModule (upval), register (copy), DriveScrollModule (upval), ExpectFunction (upval)
		local PageScrollStoreModuleResult = PageScrollStoreModule()
		local ConnectEndReachedModuleResult: () -> () = ConnectEndReachedModule(PageScrollStoreModuleResult, {})
		local RegisterResult, _, RegisterResult3, RegisterResult4 = register(PageScrollStoreModuleResult, 500)
		DriveScrollModule.scrollTo(PageScrollStoreModuleResult, 400)
		ExpectFunction(RegisterResult()).toBe(1)
		RegisterResult3(900)
		DriveScrollModule.scrollTo(PageScrollStoreModuleResult, 850)
		ExpectFunction(RegisterResult()).toBe(2)
		RegisterResult4()
		DriveScrollModule.scrollTo(PageScrollStoreModuleResult, 0)
		DriveScrollModule.scrollTo(PageScrollStoreModuleResult, 900)
		ExpectFunction(RegisterResult()).toBe(2)
		ConnectEndReachedModuleResult()
	end)
end)
DescribeFunction("registerEndReached across cover and uncover", function()
	-- upvalues: PageScrollStoreModule (copy), ConnectEndReachedModule (copy), SignalsModule (copy), DriveScrollModule (copy), ItFunction (copy), ExpectFunction (copy)
	local function connect()
		-- upvalues: PageScrollStoreModule (upval), ConnectEndReachedModule (upval), SignalsModule (upval), DriveScrollModule (upval)
		local PageScrollStoreModuleResult = PageScrollStoreModule()
		local ConnectEndReachedModuleResult = ConnectEndReachedModule(PageScrollStoreModuleResult, {})
		local Count = 0
		local Signal = SignalsModule.createSignal(true)
		
		local function register()
			-- upvalues: PageScrollStoreModuleResult (copy), Count (ref), Signal (copy), SignalsModule (upval)
			return PageScrollStoreModuleResult.registerEndReached({
				threshold = 50,
				onEndReached = function()
					-- upvalues: Count (upval)
					Count += 1
				end,
				enabled = Signal,
				realContentEnd = SignalsModule.createSignal(nil)
			})
		end
		
		DriveScrollModule.setViewport(PageScrollStoreModuleResult, 100)
		PageScrollStoreModuleResult.setContentHeight(1000)
		
		return PageScrollStoreModuleResult, register, function()
			-- upvalues: Count (ref)
			return Count
		end, ConnectEndReachedModuleResult
	end
	
	ItFunction("fires when a registration first appears in the zone, as a cold load does", function()
		-- upvalues: connect (copy), DriveScrollModule (upval), ExpectFunction (upval)
		local ConnectResult, ConnectResult2, ConnectResult3, ConnectResult4 = connect()
		DriveScrollModule.scrollTo(ConnectResult, 880)
		ConnectResult2()
		ExpectFunction(ConnectResult3()).toBe(1)
		ConnectResult4()
	end)
	ItFunction("does not fire again when the registration returns while the zone is still held", function()
		-- upvalues: connect (copy), DriveScrollModule (upval), ExpectFunction (upval)
		local ConnectResult, ConnectResult2, ConnectResult3, ConnectResult4 = connect()
		DriveScrollModule.scrollTo(ConnectResult, 880)
		local Callback: () -> () = ConnectResult2()
		ExpectFunction(ConnectResult3()).toBe(1)
		Callback()
		ConnectResult2()
		ExpectFunction(ConnectResult3()).toBe(1)
		ConnectResult4()
	end)
	ItFunction("fires once on a real entry after the zone was left and entered again", function()
		-- upvalues: connect (copy), DriveScrollModule (upval), ExpectFunction (upval)
		local ConnectResult, ConnectResult2, ConnectResult3, ConnectResult4 = connect()
		DriveScrollModule.scrollTo(ConnectResult, 880)
		local Callback: () -> () = ConnectResult2()
		DriveScrollModule.scrollTo(ConnectResult, 0)
		Callback()
		ConnectResult2()
		ExpectFunction(ConnectResult3()).toBe(1)
		DriveScrollModule.scrollTo(ConnectResult, 880)
		ExpectFunction(ConnectResult3()).toBe(2)
		ConnectResult4()
	end)
end)
DescribeFunction("registerEndReached while the next page loads", function()
	-- upvalues: SignalsModule (copy), PageScrollStoreModule (copy), ConnectEndReachedModule (copy), DriveScrollModule (copy), ItFunction (copy), ExpectFunction (copy)
	local function connect()
		-- upvalues: SignalsModule (upval), PageScrollStoreModule (upval), ConnectEndReachedModule (upval), DriveScrollModule (upval)
		local Signal, Signal2 = SignalsModule.createSignal(false)
		local Signal1, Signal2_1 = SignalsModule.createSignal({ rows = 1 })
		local PageScrollStoreModuleResult = PageScrollStoreModule({ loadMore = { isLoading = Signal, data = Signal1 } })
		local ConnectEndReachedModuleResult = ConnectEndReachedModule(PageScrollStoreModuleResult, {})
		local Count = 0
		PageScrollStoreModuleResult.registerEndReached({
			threshold = 50,
			onEndReached = function()
				-- upvalues: Count (ref)
				Count += 1
			end,
			enabled = SignalsModule.createSignal(true),
			realContentEnd = SignalsModule.createSignal(nil)
		})
		DriveScrollModule.setViewport(PageScrollStoreModuleResult, 100)
		PageScrollStoreModuleResult.setContentHeight(1000)
		DriveScrollModule.scrollTo(PageScrollStoreModuleResult, 880)
		
		return PageScrollStoreModuleResult, Signal2, Signal2_1, function()
			-- upvalues: Count (ref)
			return Count
		end, ConnectEndReachedModuleResult
	end
	
	ItFunction("fires again when the next page moves the content end and the position is still in the zone", function()
		-- upvalues: connect (copy), ExpectFunction (upval)
		local ConnectResult, ConnectResult2, ConnectResult3, ConnectResult4, ConnectResult5 = connect()
		ExpectFunction(ConnectResult4()).toBe(1)
		ConnectResult2(true)
		ConnectResult3({ rows = 2 })
		ConnectResult2(false)
		ExpectFunction(ConnectResult4()).toBe(1)
		ConnectResult.setContentHeight(1030)
		ExpectFunction(ConnectResult4()).toBe(2)
		ConnectResult5()
	end)
	ItFunction("keeps an unmoved next page held while the registration is gone, whatever the canvas does meanwhile", function()
		-- upvalues: SignalsModule (upval), PageScrollStoreModule (upval), ConnectEndReachedModule (upval), DriveScrollModule (upval), ExpectFunction (upval)
		local Signal, Signal2 = SignalsModule.createSignal(false)
		local Signal1, Signal2_1 = SignalsModule.createSignal({ rows = 1 })
		local PageScrollStoreModuleResult = PageScrollStoreModule({ loadMore = { isLoading = Signal, data = Signal1 } })
		local ConnectEndReachedModuleResult: () -> () = ConnectEndReachedModule(PageScrollStoreModuleResult, {})
		local Count = 0
		
		local function register()
			-- upvalues: PageScrollStoreModuleResult (copy), Count (ref), SignalsModule (upval)
			return PageScrollStoreModuleResult.registerEndReached({
				threshold = 50,
				onEndReached = function()
					-- upvalues: Count (upval)
					Count += 1
				end,
				enabled = SignalsModule.createSignal(true),
				realContentEnd = SignalsModule.createSignal(900)
			})
		end
		
		local Callback: () -> () = register()
		DriveScrollModule.setViewport(PageScrollStoreModuleResult, 100)
		PageScrollStoreModuleResult.setContentHeight(1000)
		DriveScrollModule.scrollTo(PageScrollStoreModuleResult, 880)
		ExpectFunction(Count).toBe(1)
		Signal2(true)
		Signal2_1({ rows = 2 })
		Signal2(false)
		Callback()
		PageScrollStoreModuleResult.setContentHeight(1030)
		register()
		ExpectFunction(Count).toBe(1)
		ConnectEndReachedModuleResult()
	end)
	ItFunction("compares a list on its last real row end: placeholders swapped for equal-height rows still count as moved", function()
		-- upvalues: connect (copy), ExpectFunction (upval)
		local ConnectResult, ConnectResult2, ConnectResult3, ConnectResult4, ConnectResult5 = connect()
		ConnectResult.setLastRealRowEnd(800)
		ConnectResult2(true)
		ConnectResult3({ rows = 2 })
		ConnectResult2(false)
		ConnectResult.setContentHeight(1030)
		ExpectFunction(ConnectResult4()).toBe(1)
		ConnectResult.setLastRealRowEnd(900)
		ExpectFunction(ConnectResult4()).toBe(2)
		ConnectResult5()
	end)
	ItFunction("does not fire again when the next page fails, until the position leaves the zone and enters it again", function()
		-- upvalues: connect (copy), ExpectFunction (upval), DriveScrollModule (upval)
		local ConnectResult, ConnectResult2, _, ConnectResult4, ConnectResult5 = connect()
		ExpectFunction(ConnectResult4()).toBe(1)
		ConnectResult2(true)
		ConnectResult2(false)
		ExpectFunction(ConnectResult4()).toBe(1)
		DriveScrollModule.scrollTo(ConnectResult, 0)
		DriveScrollModule.scrollTo(ConnectResult, 880)
		ExpectFunction(ConnectResult4()).toBe(2)
		ConnectResult5()
	end)
end)
DescribeFunction("computeStickyOffset", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy)
	ItFunction("follows the chrome edge, floored and clamped at rest", function()
		-- upvalues: ExpectFunction (upval)
		local ComputeStickyOffsetModule = require(script.Parent.computeStickyOffset)
		ExpectFunction(ComputeStickyOffsetModule(56, 56)).toBe(0)
		ExpectFunction(ComputeStickyOffsetModule(0, 56)).toBe(-56)
		ExpectFunction(ComputeStickyOffsetModule(30.5, 56)).toBe(-26)
		ExpectFunction(ComputeStickyOffsetModule(80, 56)).toBe(0)
	end)
end)
DescribeFunction("PageScrollStore budget", function()
	-- upvalues: ItFunction (copy), CountNodesModule (copy), PageScrollStoreModule (copy), ExpectFunction (copy)
	ItFunction("makes at most 10 signals and 2 computeds", function()
		-- upvalues: CountNodesModule (upval), PageScrollStoreModule (upval), ExpectFunction (upval)
		local CountNodesModuleResult = CountNodesModule(function()
			-- upvalues: PageScrollStoreModule (upval)
			PageScrollStoreModule()
		end)
		ExpectFunction(CountNodesModuleResult.signals).toBeLessThanOrEqual(10)
		ExpectFunction(CountNodesModuleResult.computeds).toBeLessThanOrEqual(2)
	end)
end)