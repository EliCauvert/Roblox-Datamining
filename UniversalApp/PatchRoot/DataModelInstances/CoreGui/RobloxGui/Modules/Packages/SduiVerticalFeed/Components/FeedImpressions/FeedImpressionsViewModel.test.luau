local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local StepFramesModule = require(Parent.Dev.HostDev.stepFrames)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local FeedImpressionsModule = require(Components.FeedImpressions)
local ImpressionFramesModule = require(Parent.Impressions.impressionFrames)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for _, value in List do
		value()
	end
	table.clear(List)
end)
local Callback = FakeRuntimeHostsModule(AfterEachFunction)

local function _(p1)
	-- upvalues: StepFramesModule (copy)
	StepFramesModule(p1, "the engine's layout steps", {
		step = function()
			game:GetService("RunService").PreRender:Wait()
		end
	})
end

local function mountFrames(p1)
	-- upvalues: List (copy)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.IgnoreGuiInset = true
	ScreenGui.Parent = game:GetService("CoreGui")
	table.insert(List, function()
		-- upvalues: ScreenGui (copy)
		ScreenGui:Destroy()
	end)
	local Frame = Instance.new("Frame")
	Frame.Size = UDim2.fromOffset(1000, 800)
	Frame.Parent = ScreenGui
	local Frames = {}
	
	for i = 1, p1 do
		local Frame1 = Instance.new("Frame")
		Frame1.Size = UDim2.fromOffset(100, 100)
		Frame1.Position = UDim2.fromOffset(0, (i - 1) * 200)
		Frame1.Parent = Frame
		Frames[i] = Frame1
	end
	return Frames, Frame
end

local function createFeed(Tag, Current, List1, p2, VideoAutoplayController)
	-- upvalues: SignalsModule (copy), CreateViewModelParentModule (copy), List (copy), FeedImpressionsModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(true)
	local Signal1, Signal2_1 = SignalsModule.createSignal({ min = Vector2.new(0, 0), max = Vector2.new(1000, 800) })
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({
		entryKey = "entry-1",
		attached = Signal,
		chromeLayout = { getContentBounds = Signal1 }
	})
	table.insert(List, ViewModelParentModule2)
	
	return ViewModelParentModule.createChild(FeedImpressionsModule.definition, function()
		-- upvalues: Tag (copy), Current (copy), p2 (copy), List1 (copy), VideoAutoplayController (copy)
		return {
			tag = Tag,
			sduiContext = {},
			scrollingFrameRef = { current = Current },
			getTrackedScrollingFrame = p2 or function()
				return nil
			end,
			sendImpressions = function(Tbl)
				-- upvalues: List1 (upval)
				local Copy = table.clone(Tbl)
				table.sort(Copy)
				table.insert(List1, Copy)
			end,
			videoAutoplayController = VideoAutoplayController
		}
	end)(false), Signal2, Signal2_1, ViewModelParentModule2
end

DescribeFunction("FeedImpressions ViewModel", function()
	-- upvalues: ItFunction (copy), Callback (copy), mountFrames (copy), createFeed (copy), ExpectFunction (copy), ImpressionFramesModule (copy), StepFramesModule (copy), SignalsModule (copy), List (copy)
	ItFunction("gives its rows no stamp while the feed has no impressions tag", function()
		-- upvalues: Callback (upval), mountFrames (upval), createFeed (upval), ExpectFunction (upval)
		Callback()
		local _, MountFramesResult2 = mountFrames(1)
		ExpectFunction(createFeed(nil, MountFramesResult2, {}, nil).impressionStamp(false)).toBeNil()
	end)
	ItFunction("does not send the rows it already sent when its page is covered and uncovered", function()
		-- upvalues: Callback (upval), mountFrames (upval), createFeed (upval), ExpectFunction (upval), ImpressionFramesModule (upval), StepFramesModule (upval)
		local CallbackResult = Callback()
		local MountFramesResult, MountFramesResult2 = mountFrames(3)
		local t = {}
		local FeedProbe, FeedProbe2 = createFeed("FeedProbe", MountFramesResult2, t, nil)
		local ImpressionStampResult = FeedProbe.impressionStamp(false)
		ExpectFunction(ImpressionStampResult).never.toBeNil()
		
		local function _(p2, p3)
			-- upvalues: ImpressionFramesModule (upval), ImpressionStampResult (copy)
			local Slot = ImpressionFramesModule.newSlot()
			ImpressionFramesModule.setInstance(Slot, p2)
			ImpressionFramesModule.write(Slot, ImpressionStampResult, p3, true)
		end
		
		local Slot = ImpressionFramesModule.newSlot()
		ImpressionFramesModule.setInstance(Slot, MountFramesResult[1])
		ImpressionFramesModule.write(Slot, ImpressionStampResult, 1, true)
		local Slot1 = ImpressionFramesModule.newSlot()
		ImpressionFramesModule.setInstance(Slot1, MountFramesResult[2])
		ImpressionFramesModule.write(Slot1, ImpressionStampResult, 2, true)
		StepFramesModule(3, "the engine's layout steps", {
			step = function()
				game:GetService("RunService").PreRender:Wait()
			end
		})
		CallbackResult.advance(1)
		ExpectFunction(t).toEqual({ { 1, 2 } })
		FeedProbe2(false)
		CallbackResult.advance(1)
		FeedProbe2(true)
		StepFramesModule(3, "the engine's layout steps", {
			step = function()
				game:GetService("RunService").PreRender:Wait()
			end
		})
		CallbackResult.advance(1)
		ExpectFunction(t).toEqual({ { 1, 2 } })
		local Slot2 = ImpressionFramesModule.newSlot()
		ImpressionFramesModule.setInstance(Slot2, MountFramesResult[3])
		ImpressionFramesModule.write(Slot2, ImpressionStampResult, 3, true)
		StepFramesModule(3, "the engine's layout steps", {
			step = function()
				game:GetService("RunService").PreRender:Wait()
			end
		})
		CallbackResult.advance(1)
		ExpectFunction(t).toEqual({ { 1, 2 }, { 3 } })
	end)
	ItFunction("hands the video scroll detector a new ref once the page scroller attaches, and none while it is unchanged", function()
		-- upvalues: Callback (upval), mountFrames (upval), SignalsModule (upval), createFeed (upval), ExpectFunction (upval), List (upval)
		Callback()
		local _, MountFramesResult2 = mountFrames(1)
		local Signal, Signal2 = SignalsModule.createSignal(nil)
		local FeedProbe = createFeed("FeedProbe", MountFramesResult2, {}, Signal)
		local ScrollingFrameRefResult = FeedProbe.scrollingFrameRef(false)
		ExpectFunction(ScrollingFrameRefResult.current).toBeNil()
		ExpectFunction(FeedProbe.scrollingFrameRef(false)).toBe(ScrollingFrameRefResult)
		local ScrollFrame = Instance.new("ScrollingFrame")
		table.insert(List, function()
			-- upvalues: ScrollFrame (copy)
			ScrollFrame:Destroy()
		end)
		Signal2(ScrollFrame)
		local ScrollingFrameRefResult1 = FeedProbe.scrollingFrameRef(false)
		ExpectFunction(ScrollingFrameRefResult1).never.toBe(ScrollingFrameRefResult)
		ExpectFunction(ScrollingFrameRefResult1.current).toBe(ScrollFrame)
		ExpectFunction(FeedProbe.scrollingFrameRef(false)).toBe(ScrollingFrameRefResult1)
	end)
	ItFunction("syncs the video controller with the viewport bounds and the page scroller only while attached", function()
		-- upvalues: Callback (upval), mountFrames (upval), SignalsModule (upval), createFeed (upval), ExpectFunction (upval), List (upval)
		Callback()
		local _, MountFramesResult2 = mountFrames(1)
		local Signal, Signal2 = SignalsModule.createSignal(nil)
		local List1 = {}
		local ViewPortBounds = nil
		local Config = nil
		local _, FeedProbe2, FeedProbe3, FeedProbe4 = createFeed("FeedProbe", MountFramesResult2, {}, Signal, {
			setViewPortBounds = function(_, Value)
				-- upvalues: ViewPortBounds (ref), List1 (copy)
				ViewPortBounds = Value
				table.insert(List1, "bounds")
			end,
			setFeedScopeRef = function(_, Value)
				-- upvalues: Config (ref), List1 (copy)
				Config = Value
				table.insert(List1, "scope")
			end,
			clearFeedScopeRef = function(_, FeedScopeRef): boolean
				-- upvalues: Config (ref), List1 (copy)
				if FeedScopeRef == Config then
					Config = { current = nil }
					table.insert(List1, "clearScope")
					
					return true
				else
					return false
				end
			end,
			clearUserIntentCandidate = function()
				-- upvalues: List1 (copy)
				table.insert(List1, "clearIntent")
			end,
			reset = function(_, Text)
				-- upvalues: List1 (copy)
				table.insert(List1, "reset:" .. Text)
			end
		})
		ExpectFunction(ViewPortBounds.max).toBe(Vector2.new(1000, 800))
		local ScrollFrame = Instance.new("ScrollingFrame")
		table.insert(List, function()
			-- upvalues: ScrollFrame (copy)
			ScrollFrame:Destroy()
		end)
		Signal2(ScrollFrame)
		ExpectFunction(Config.current).toBe(ScrollFrame)
		FeedProbe3({ min = Vector2.new(0, 100), max = Vector2.new(1000, 900) })
		ExpectFunction(ViewPortBounds.min).toBe(Vector2.new(0, 100))
		FeedProbe2(false)
		table.clear(List1)
		FeedProbe3({ min = Vector2.new(0, 0), max = Vector2.new(500, 500) })
		ExpectFunction(List1).toEqual({})
		FeedProbe4()
		ExpectFunction(List1).toEqual({ "clearScope", "clearIntent", "reset:unmounted" })
		ExpectFunction(Config.current).toBeNil()
	end)
end)