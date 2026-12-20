local Parent = script:FindFirstAncestor("Impressions").Parent
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local CreatePulseModule = require(Parent.Pulse.createPulse)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local GcProbeModule = require(Parent.Dev.HostDev.TestHelpers.gcProbe)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local CreateViewportBoundsStoreModule = require(script.Parent.createViewportBoundsStore)
local AttachImpressionsModule = require(script.Parent.attachImpressions)
local ReleaseSeenLedgerFunction = require(script.Parent.getSeenLedgers).releaseSeenLedger
local ImpressionsConstantsModule = require(script.Parent.ImpressionsConstants)
local MaxFramesModule = require(Parent.LayoutCore.MeasureBeforeShow.maxFrames)
local ImpressionFramesModule = require(script.Parent.impressionFrames)
local RegisterListRowModule = require(script.Parent.registerListRow)
local GetVisualizerSwitchModule = require(script.Parent.getVisualizerSwitch)
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for _, value in List do
		value()
	end
	table.clear(List)
end)
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
local config = { min = Vector2.zero, max = Vector2.new(1000, 800) }

local function createOwner()
	-- upvalues: SignalsModule (copy)
	local List = {}
	local List1 = {}
	local Tbl = {}
	local Flag = false
	local Signal, Signal2 = SignalsModule.createSignal(true)
	
	local function run(Callback)
		-- upvalues: Tbl (copy)
		for _, value in {
			Callback({
				onDispose = function(p1)
					-- upvalues: Tbl (upval)
					table.insert(Tbl, p1)
				end
			})
		} do
			table.insert(Tbl, value)
		end
	end
	
	return {
		scope = {
			onDispose = function(p1)
				-- upvalues: List1 (copy)
				table.insert(List1, p1)
			end
		},
		whileAttached = function(p1)
			-- upvalues: List (copy), Flag (ref), run (copy)
			table.insert(List, p1)
			
			if Flag then
				run(p1)
			end
		end,
		isEntryActive = Signal
	}, {
		attach = function()
			-- upvalues: Flag (ref), List (copy), run (copy)
			Flag = true
			
			for _, value in List do
				run(value)
			end
		end,
		detach = function()
			-- upvalues: Flag (ref), Tbl (copy)
			Flag = false
			
			for _, value in Tbl do
				value()
			end
			table.clear(Tbl)
		end,
		setEntryActive = Signal2,
		dispose = function()
			-- upvalues: Flag (ref), Tbl (copy), List1 (copy)
			Flag = false
			
			for _, value in Tbl do
				value()
			end
			table.clear(Tbl)
			
			for _, value1 in List1 do
				value1()
			end
		end
	}
end

local function mountFrames()
	-- upvalues: List (copy)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.IgnoreGuiInset = true
	ScreenGui.Parent = game:GetService("CoreGui")
	table.insert(List, function()
		-- upvalues: ScreenGui (copy)
		ScreenGui:Destroy()
	end)
	local Frames = {}
	
	for i = 1, 3 do
		local Frame = Instance.new("Frame")
		Frame.Size = UDim2.fromOffset(100, 100)
		Frame.Position = UDim2.fromOffset((i - 1) * 120, 100)
		Frame.Parent = ScreenGui
		Frames[i] = Frame
	end
	return Frames
end

local function _(Tbl)
	local Copy = table.clone(Tbl)
	table.sort(Copy)
	
	return Copy
end

local _ = function()
	game:GetService("RunService").PreRender:Wait()
end

DescribeFunction("attachImpressions timing", function()
	-- upvalues: ItFunction (copy), Callback (copy), mountFrames (copy), SignalsModule (copy), CreatePulseModule (copy), createOwner (copy), List (copy), AttachImpressionsModule (copy), config (copy), ExpectFunction (copy), ImpressionFramesModule (copy)
	ItFunction("sends each visible frame once, after one layout step, and a reset refresh at the window's end", function()
		-- upvalues: Callback (upval), mountFrames (upval), SignalsModule (upval), CreatePulseModule (upval), createOwner (upval), List (upval), AttachImpressionsModule (upval), config (upval), ExpectFunction (upval), ImpressionFramesModule (upval)
		local CallbackResult = Callback()
		local MountFramesResult = mountFrames()
		local Signal, Signal2 = SignalsModule.createSignal(1)
		local PulseModule = CreatePulseModule()
		local List1 = {}
		local Owner, Owner2 = createOwner()
		table.insert(List, Owner2.dispose)
		local AttachImpressionsModuleResult = AttachImpressionsModule(Owner, {
			entryKey = "entry-1",
			debugName = "Test.carousel",
			contentBounds = SignalsModule.createSignal(config)
		}, {
			container = nil,
			scroller = "none",
			visibilityObserver = "none",
			impressionsTag = SignalsModule.createSignal("Test_CollectionCarousel_Charts_7_1"),
			dataVersion = Signal,
			isTracking = SignalsModule.createSignal(true),
			area = SignalsModule.createSignal("screen"),
			requests = PulseModule.pulse,
			send = function(_)
				-- upvalues: List1 (copy)
				return function(Tbl)
					-- upvalues: List1 (upval)
					local Copy = table.clone(Tbl)
					table.sort(Copy)
					table.insert(List1, Copy)
				end
			end
		})
		Owner2.attach()
		local StampResult = AttachImpressionsModuleResult.stamp(false)
		ExpectFunction(StampResult).never.toBeNil()
		PulseModule.emit()
		AttachImpressionsModuleResult.request()
		local Slots = {}
		
		for i, value in MountFramesResult do
			local Slot = ImpressionFramesModule.newSlot()
			ImpressionFramesModule.setInstance(Slot, value)
			ImpressionFramesModule.write(Slot, StampResult, i, true)
			Slots[i] = Slot
		end
		PulseModule.emit()
		AttachImpressionsModuleResult.request()
		ExpectFunction(List1).toEqual({})
		local Count = 0
		while #List1 == 0 and Count < 12 do
			game:GetService("RunService").PreRender:Wait()
			Count += 1
			
			if Count ~= 1 then continue end
			ExpectFunction(List1).toEqual({})
			PulseModule.emit()
		end
		ExpectFunction(Count >= 2).toBe(true)
		ExpectFunction(List1).toEqual({ { 1, 2, 3 } })
		PulseModule.emit()
		CallbackResult.advance(1)
		ExpectFunction(List1).toEqual({ { 1, 2, 3 } })
		Signal2(2)
		local StampResult1 = AttachImpressionsModuleResult.stamp(false)
		ExpectFunction(StampResult1).never.toBe(StampResult)
		PulseModule.emit()
		
		for i1, slot in Slots do
			ImpressionFramesModule.write(slot, StampResult1, i1, true)
		end
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(List1).toEqual({ { 1, 2, 3 } })
		CallbackResult.advance(1)
		ExpectFunction(List1).toEqual({ { 1, 2, 3 }, { 1, 2, 3 } })
	end)
end)
DescribeFunction("attachImpressions dispose", function()
	-- upvalues: ItFunction (copy), Callback (copy), mountFrames (copy), createOwner (copy), SignalsModule (copy), CreatePulseModule (copy), AttachImpressionsModule (copy), config (copy), ImpressionFramesModule (copy), GcProbeModule (copy)
	ItFunction("lets a disposed surface, its sources and its stamp be collected", function()
		-- upvalues: Callback (upval), mountFrames (upval), createOwner (upval), SignalsModule (upval), CreatePulseModule (upval), AttachImpressionsModule (upval), config (upval), ImpressionFramesModule (upval), GcProbeModule (upval)
		Callback()
		local MountFramesResult = mountFrames()
		local v1, v2 = (function()
			-- upvalues: createOwner (upval), SignalsModule (upval), CreatePulseModule (upval), AttachImpressionsModule (upval), config (upval), ImpressionFramesModule (upval), MountFramesResult (copy), GcProbeModule (upval)
			local Owner, Owner2 = createOwner()
			local config1 = {
				dataVersion = "static",
				container = nil,
				scroller = "none",
				visibilityObserver = "none",
				impressionsTag = SignalsModule.createSignal("Test_Dispose_1"),
				isTracking = SignalsModule.createSignal(true),
				area = SignalsModule.createSignal("screen"),
				requests = CreatePulseModule().pulse,
				send = function(_)
					return function(_) end
				end
			}
			local AttachImpressionsModuleResult = AttachImpressionsModule(Owner, {
				entryKey = nil,
				debugName = "Test.dispose",
				contentBounds = SignalsModule.createSignal(config)
			}, config1)
			Owner2.attach()
			local StampResult = AttachImpressionsModuleResult.stamp(false)
			local Slot = ImpressionFramesModule.newSlot()
			ImpressionFramesModule.setInstance(Slot, MountFramesResult[1])
			ImpressionFramesModule.write(Slot, StampResult, 1, true)
			game:GetService("RunService").PreRender:Wait()
			game:GetService("RunService").PreRender:Wait()
			local WatchResult = GcProbeModule.watch(StampResult)
			local WatchResult1 = GcProbeModule.watch(config1)
			ImpressionFramesModule.setInstance(Slot, nil)
			Owner2.dispose()
			
			return WatchResult, WatchResult1
		end)()
		game:GetService("RunService").PreRender:Wait()
		v1.waitUntilCollected()
		v2.waitUntilCollected()
	end)
end)

local function createObserverSpy()
	local DetachReasons = {}
	local Samples = {}
	local config = {
		attaches = 0,
		detachReasons = DetachReasons,
		samples = Samples,
		observer = {
			attach = function(_, _)
				return function(_) end
			end,
			sample = function(_, _) end,
			focusChanged = function(_) end
		}
	}
	config.observer = {
		attach = function(_, _)
			-- upvalues: config (copy), DetachReasons (copy)
			config.attaches += 1
			
			return function(p1)
				-- upvalues: DetachReasons (upval)
				table.insert(DetachReasons, p1 or "")
			end
		end,
		sample = function(Tbl, _)
			-- upvalues: Samples (copy)
			local Copy = table.clone(Tbl)
			table.sort(Copy)
			table.insert(Samples, Copy)
		end,
		focusChanged = function(_) end
	}
	
	return config
end

local function createSurface(p1)
	-- upvalues: SignalsModule (copy), config (copy), CreatePulseModule (copy), createOwner (copy), List (copy), CountNodesModule (copy), AttachImpressionsModule (copy)
	local P17 = p1 or {}
	local Signal, Signal2 = SignalsModule.createSignal(1)
	local TestCarousel1, TestCarousel12 = SignalsModule.createSignal("Test_Carousel_1")
	local Signal1, Signal2_1 = SignalsModule.createSignal(P17.isTracking ~= false)
	local Signal3, Signal2_2 = SignalsModule.createSignal(P17.area or "screen")
	local Screen = SignalsModule.createSignal("screen")
	local Signal4, Signal2_3 = SignalsModule.createSignal(P17.bounds or config)
	local Signal5, Signal2_4 = SignalsModule.createSignal(P17.observer)
	local PulseModule = CreatePulseModule()
	local Sent = {}
	local SentInOrder = {}
	local Owner, Owner2 = createOwner()
	table.insert(List, Owner2.dispose)
	local EntryKey = P17.entryKey or "entry-cases"
	local Signal6, Signal2_5 = SignalsModule.createSignal(P17.container)
	local Signal7 = if P17.scroller then SignalsModule.createSignal(P17.scroller) else "none"
	local Impressions = nil
	
	return {
		attachNodes = CountNodesModule(function()
			-- upvalues: EntryKey (copy), Signal4 (copy), Sent (copy), SentInOrder (copy), P17 (copy), Impressions (ref), AttachImpressionsModule (upval), Owner (copy), TestCarousel1 (copy), Signal (copy), Signal1 (copy), Signal3 (copy), Signal6 (copy), Signal7 (copy), PulseModule (copy), Signal5 (copy), Screen (copy), Owner2 (copy)
			local config = {
				debugName = "Test.cases",
				entryKey = EntryKey,
				contentBounds = Signal4
			}
			
			local function send(_)
				-- upvalues: Sent (upval), SentInOrder (upval)
				return function(Tbl)
					-- upvalues: Sent (upval), SentInOrder (upval)
					local Copy = table.clone(Tbl)
					table.sort(Copy)
					table.insert(Sent, Copy)
					table.insert(SentInOrder, table.clone(Tbl))
				end
			end
			
			Impressions = if P17.container or P17.hasContainerGetter then AttachImpressionsModule(Owner, config, {
				impressionsTag = TestCarousel1,
				dataVersion = Signal,
				isTracking = Signal1,
				area = Signal3,
				container = Signal6,
				scroller = Signal7,
				requests = PulseModule.pulse,
				send = send,
				visibilityObserver = if P17.observer then Signal5 else "none"
			}) else AttachImpressionsModule(Owner, config, {
				container = nil,
				impressionsTag = TestCarousel1,
				dataVersion = Signal,
				isTracking = Signal1,
				area = Screen,
				scroller = Signal7,
				requests = PulseModule.pulse,
				send = send,
				visibilityObserver = if P17.observer then Signal5 else "none"
			})
			Owner2.attach()
		end),
		contentBounds = Signal4,
		impressions = Impressions,
		lifecycle = Owner2,
		requests = PulseModule,
		sent = Sent,
		sentInOrder = SentInOrder,
		setVersion = Signal2,
		setTag = TestCarousel12,
		setTracking = Signal2_1,
		setArea = Signal2_2,
		setContainer = Signal2_5,
		setBounds = Signal2_3,
		setObserver = Signal2_4
	}
end

local function commitFrames(StampResult, Frames, Count, Enabled)
	-- upvalues: ImpressionFramesModule (copy)
	local Slots = {}
	
	for i, frame in Frames do
		local Slot = ImpressionFramesModule.newSlot()
		ImpressionFramesModule.setInstance(Slot, frame)
		ImpressionFramesModule.write(Slot, StampResult, (Count or 1) + i - 1, Enabled ~= false)
		Slots[i] = Slot
	end
	return Slots
end

local function layoutSteps(p1)
	for _ = 1, p1 do
		game:GetService("RunService").PreRender:Wait()
	end
end

local _ = function(Entry)
	return Entry[1].Parent
end

local function flatten(Sent)
	local List = {}
	
	for _, value in Sent do
		for _, value1 in value do
			table.insert(List, value1)
		end
	end
	local Copy = table.clone(List)
	table.sort(Copy)
	
	return Copy
end

local function mountRow(p2, XOffset, p3)
	-- upvalues: mountFrames (copy)
	local Parent = mountFrames()[1].Parent
	
	for _, child in Parent:GetChildren() do
		child:Destroy()
	end
	local Frames = {}
	
	for i = 1, p2 do
		local Frame = Instance.new("Frame")
		Frame.Size = UDim2.fromOffset(XOffset, XOffset)
		Frame.Position = UDim2.fromOffset((i - 1) * p3, 100)
		Frame.Parent = Parent
		Frames[i] = Frame
	end
	return Frames
end

local _ = function(Parent)
	local Frame = Instance.new("Frame")
	Frame.Size = UDim2.fromOffset(100, 100)
	Frame.Position = UDim2.fromOffset(5000, 0)
	Frame.Parent = Parent
	
	return Frame
end

DescribeFunction("attachImpressions cases", function()
	-- upvalues: ItFunction (copy), Callback (copy), mountFrames (copy), createSurface (copy), commitFrames (copy), ExpectFunction (copy), ImpressionFramesModule (copy), createObserverSpy (copy), mountRow (copy), ImpressionsConstantsModule (copy), GetVisualizerSwitchModule (copy), flatten (copy), List (copy), config (copy), SignalsModule (copy), RegisterListRowModule (copy), ReleaseSeenLedgerFunction (copy), CountNodesModule (copy), CreateViewportBoundsStoreModule (copy)
	ItFunction("sends the new ids of a refresh once", function()
		-- upvalues: Callback (upval), mountFrames (upval), createSurface (upval), commitFrames (upval), ExpectFunction (upval), ImpressionFramesModule (upval)
		local CallbackResult = Callback()
		local MountFramesResult = mountFrames()
		local Surface = createSurface()
		local CommitFramesResult = commitFrames(Surface.impressions.stamp(false), MountFramesResult)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(Surface.sent).toEqual({ { 1, 2, 3 } })
		Surface.setVersion(2)
		local StampResult = Surface.impressions.stamp(false)
		
		for i, value in CommitFramesResult do
			ImpressionFramesModule.write(value, StampResult, i + 3, true)
		end
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(Surface.sent).toEqual({ { 1, 2, 3 } })
		CallbackResult.advance(1)
		ExpectFunction(Surface.sent).toEqual({ { 1, 2, 3 }, { 4, 5, 6 } })
		CallbackResult.advance(5)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(#Surface.sent).toBe(2)
	end)
	ItFunction("folds every trigger between the data write and the commit", function()
		-- upvalues: Callback (upval), mountFrames (upval), createObserverSpy (upval), createSurface (upval), ExpectFunction (upval), commitFrames (upval)
		local CallbackResult = Callback()
		local MountFramesResult = mountFrames()
		local ObserverSpy = createObserverSpy()
		local Surface = createSurface({ observer = ObserverSpy.observer })
		local StampResult = Surface.impressions.stamp(false)
		Surface.requests.emit()
		Surface.impressions.request()
		Surface.setBounds({ min = Vector2.zero, max = Vector2.new(1000, 801) })
		CallbackResult.advance(2)
		Surface.requests.emit()
		ExpectFunction(#ObserverSpy.samples).toBe(0)
		ExpectFunction(Surface.sent).toEqual({})
		commitFrames(StampResult, MountFramesResult)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(Surface.sent).toEqual({ { 1, 2, 3 } })
		ExpectFunction(#ObserverSpy.samples >= 1).toBe(true)
	end)
	ItFunction("sends a later wave once after its own layout", function()
		-- upvalues: Callback (upval), mountRow (upval), createSurface (upval), commitFrames (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local MountRowResult = mountRow(6, 100, 120)
		local Surface = createSurface()
		local StampResult = Surface.impressions.stamp(false)
		commitFrames(StampResult, { MountRowResult[1], MountRowResult[2], MountRowResult[3] }, 1)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(Surface.sent).toEqual({ { 1, 2, 3 } })
		commitFrames(StampResult, { MountRowResult[4], MountRowResult[5], MountRowResult[6] }, 4)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(Surface.sent).toEqual({ { 1, 2, 3 } })
		CallbackResult.advance(1)
		ExpectFunction(Surface.sent).toEqual({ { 1, 2, 3 }, { 4, 5, 6 } })
		CallbackResult.advance(5)
		ExpectFunction(#Surface.sent).toBe(2)
	end)
	ItFunction("does nothing for a refresh at the same version", function()
		-- upvalues: Callback (upval), mountFrames (upval), createObserverSpy (upval), createSurface (upval), commitFrames (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local MountFramesResult = mountFrames()
		local ObserverSpy = createObserverSpy()
		local Surface = createSurface({ observer = ObserverSpy.observer })
		local StampResult = Surface.impressions.stamp(false)
		commitFrames(StampResult, MountFramesResult)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(Surface.sent).toEqual({ { 1, 2, 3 } })
		Surface.setVersion(1)
		Surface.requests.emit()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		CallbackResult.advance(2)
		ExpectFunction(Surface.impressions.stamp(false)).toBe(StampResult)
		ExpectFunction(Surface.sent).toEqual({ { 1, 2, 3 } })
		ExpectFunction(ObserverSpy.attaches).toBe(1)
		ExpectFunction(ObserverSpy.detachReasons).toEqual({})
	end)
	ItFunction("holds while the app is backgrounded and resumes on show", function()
		-- upvalues: Callback (upval), mountFrames (upval), createSurface (upval), commitFrames (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local MountFramesResult = mountFrames()
		CallbackResult.hide()
		local Surface = createSurface()
		commitFrames(Surface.impressions.stamp(false), MountFramesResult)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		Surface.requests.emit()
		ExpectFunction(Surface.sent).toEqual({})
		CallbackResult.show()
		ExpectFunction(Surface.sent).toEqual({ { 1, 2, 3 } })
	end)
	ItFunction("holds while an app host is in an experience and resumes on leave", function()
		-- upvalues: Callback (upval), mountFrames (upval), createSurface (upval), commitFrames (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local MountFramesResult = mountFrames()
		local Surface = createSurface()
		CallbackResult.emit("experienceJoin")
		commitFrames(Surface.impressions.stamp(false), MountFramesResult)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(Surface.sent).toEqual({})
		CallbackResult.emit("experienceLeave")
		ExpectFunction(Surface.sent).toEqual({ { 1, 2, 3 } })
	end)
	ItFunction("never counts a fresh row at its wrong pre-layout position", function()
		-- upvalues: Callback (upval), mountFrames (upval), createSurface (upval), commitFrames (upval), ExpectFunction (upval)
		Callback()
		local Parent = mountFrames()[1].Parent
		
		for _, child in Parent:GetChildren() do
			child:Destroy()
		end
		local Frame = Instance.new("Frame")
		Frame.Size = UDim2.fromOffset(1000, 1300)
		Frame.Parent = Parent
		Instance.new("UIListLayout").Parent = Frame
		local Frames = {}
		
		for i = 1, 12 do
			local Frame1 = Instance.new("Frame")
			Frame1.Size = UDim2.fromOffset(100, 100)
			Frame1.LayoutOrder = i
			Frame1.Parent = Frame
			Frames[i] = Frame1
		end
		local Surface = createSurface()
		commitFrames(Surface.impressions.stamp(false), Frames)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(Surface.sent).toEqual({
			{
				1, 2, 3, 4, 5, 6, 7, 8
			}
		})
	end)
	ItFunction("counts nothing for a pulse between the commit and the layout step", function()
		-- upvalues: Callback (upval), mountFrames (upval), createObserverSpy (upval), createSurface (upval), commitFrames (upval), ExpectFunction (upval)
		Callback()
		local MountFramesResult = mountFrames()
		local ObserverSpy = createObserverSpy()
		local Surface = createSurface({ observer = ObserverSpy.observer })
		commitFrames(Surface.impressions.stamp(false), MountFramesResult)
		Surface.requests.emit()
		ExpectFunction(#ObserverSpy.samples).toBe(0)
		game:GetService("RunService").PreRender:Wait()
		Surface.requests.emit()
		ExpectFunction(#ObserverSpy.samples).toBe(0)
		ExpectFunction(Surface.sent).toEqual({})
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(Surface.sent).toEqual({ { 1, 2, 3 } })
	end)
	ItFunction("re-sends on an isTracking rising edge and an area change only", function()
		-- upvalues: Callback (upval), mountFrames (upval), createSurface (upval), commitFrames (upval), ExpectFunction (upval), ImpressionFramesModule (upval)
		local CallbackResult = Callback()
		local MountFramesResult = mountFrames()
		local Frame = Instance.new("Frame")
		Frame.Size = UDim2.fromOffset(1000, 800)
		Frame.BackgroundTransparency = 1
		Frame.Parent = MountFramesResult[1].Parent
		local Surface = createSurface({ container = Frame })
		local StampResult = Surface.impressions.stamp(false)
		local CommitFramesResult = commitFrames(StampResult, MountFramesResult)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(Surface.sent).toEqual({ { 1, 2, 3 } })
		Surface.lifecycle.detach()
		Surface.lifecycle.attach()
		ImpressionFramesModule.setInstance(CommitFramesResult[1], nil)
		commitFrames(StampResult, { MountFramesResult[1] }, 1)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		CallbackResult.advance(2)
		ExpectFunction(#Surface.sent).toBe(1)
		Surface.setTracking(false)
		Surface.setTracking(true)
		local StampResult1 = Surface.impressions.stamp(false)
		ExpectFunction(StampResult1).never.toBe(StampResult)
		commitFrames(StampResult1, MountFramesResult)
		CallbackResult.advance(2)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(#Surface.sent).toBe(2)
		Surface.setArea("frame")
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		CallbackResult.advance(2)
		ExpectFunction(Surface.sent).toEqual({ { 1, 2, 3 }, { 1, 2, 3 }, { 1, 2, 3 } })
	end)
	ItFunction("applies a switch change to a surface that is already tracking, and restores the frames on the falling edge", function()
		-- upvalues: Callback (upval), mountFrames (upval), ImpressionsConstantsModule (upval), createSurface (upval), commitFrames (upval), ExpectFunction (upval), GetVisualizerSwitchModule (upval)
		local CallbackResult = Callback()
		local MountFramesResult = mountFrames()
		local Frame = Instance.new("Frame")
		Frame.Size = UDim2.fromOffset(1000, 800)
		Frame.BackgroundTransparency = 1
		Frame.Parent = MountFramesResult[1].Parent
		
		for i, value in MountFramesResult do
			value:SetAttribute(ImpressionsConstantsModule.ItemIndex, i)
			game:GetService("CollectionService"):AddTag(value, "Test_Carousel_1")
		end
		local BorderSizePixel = MountFramesResult[1].BorderSizePixel
		local Surface = createSurface({ container = Frame })
		commitFrames(Surface.impressions.stamp(false), MountFramesResult)
		CallbackResult.advance(2)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		CallbackResult.advance(0.1)
		ExpectFunction(MountFramesResult[1].BorderSizePixel).toBe(BorderSizePixel)
		GetVisualizerSwitchModule.get().setIsEnabled(true)
		CallbackResult.advance(0.1)
		ExpectFunction(MountFramesResult[1].BorderSizePixel).toBe(15)
		GetVisualizerSwitchModule.get().setIsEnabled(false)
		ExpectFunction(MountFramesResult[1].BorderSizePixel).toBe(BorderSizePixel)
		GetVisualizerSwitchModule.get().setIsEnabled(true)
		CallbackResult.advance(0.1)
		ExpectFunction(MountFramesResult[1].BorderSizePixel).toBe(15)
		Surface.setTracking(false)
		ExpectFunction(MountFramesResult[1].BorderSizePixel).toBe(BorderSizePixel)
	end)
	ItFunction("does not clear seen when the container binds after mount", function()
		-- upvalues: Callback (upval), mountFrames (upval), createSurface (upval), commitFrames (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local MountFramesResult = mountFrames()
		local Frame = Instance.new("Frame")
		Frame.Size = UDim2.fromOffset(1000, 800)
		Frame.BackgroundTransparency = 1
		Frame.Parent = MountFramesResult[1].Parent
		local Surface = createSurface({ hasContainerGetter = true, area = "frame" })
		commitFrames(Surface.impressions.stamp(false), MountFramesResult)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		CallbackResult.advance(2)
		local CountSent = #Surface.sent
		Surface.setContainer(Frame)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		CallbackResult.advance(2)
		ExpectFunction(#Surface.sent).toBe(CountSent)
	end)
	ItFunction("reports a forged stamp and never counts its frame", function()
		-- upvalues: Callback (upval), mountFrames (upval), createSurface (upval), commitFrames (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local MountFramesResult = mountFrames()
		local Surface = createSurface()
		local t = {}
		commitFrames(Surface.impressions.stamp(false), { MountFramesResult[1], MountFramesResult[2] }, 1)
		commitFrames(t, { MountFramesResult[3] }, 3)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(1)
		ExpectFunction(Surface.sent).toEqual({ { 1, 2 } })
	end)
	ItFunction("samples the observer per scan and closes its sessions with the right reason", function()
		-- upvalues: Callback (upval), mountFrames (upval), createObserverSpy (upval), createSurface (upval), commitFrames (upval), ExpectFunction (upval), ImpressionFramesModule (upval)
		local CallbackResult = Callback()
		local MountFramesResult = mountFrames()
		local ObserverSpy = createObserverSpy()
		local ObserverSpy1 = createObserverSpy()
		local Surface = createSurface({ observer = ObserverSpy.observer })
		local CommitFramesResult = commitFrames(Surface.impressions.stamp(false), MountFramesResult)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(ObserverSpy.samples).toEqual({ { 1, 2, 3 } })
		Surface.setVersion(2)
		local StampResult = Surface.impressions.stamp(false)
		
		for i, value in CommitFramesResult do
			ImpressionFramesModule.write(value, StampResult, i, true)
		end
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		CallbackResult.advance(1)
		ExpectFunction(ObserverSpy.samples).toEqual({ { 1, 2, 3 }, { 1, 2, 3 } })
		Surface.setObserver(ObserverSpy1.observer)
		ExpectFunction(ObserverSpy.detachReasons).toEqual({ "collectionReplaced" })
		ExpectFunction(ObserverSpy1.attaches).toBe(1)
		Surface.lifecycle.dispose()
		ExpectFunction(ObserverSpy1.detachReasons).toEqual({ "teardown" })
	end)
	ItFunction("sends every detection when more land inside one window", function()
		-- upvalues: Callback (upval), mountRow (upval), createSurface (upval), commitFrames (upval), ExpectFunction (upval), flatten (upval)
		local CallbackResult = Callback()
		local MountRowResult = mountRow(5, 100, 120)
		local Surface = createSurface()
		local StampResult = Surface.impressions.stamp(false)
		commitFrames(StampResult, { MountRowResult[1], MountRowResult[2], MountRowResult[3] }, 1)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		commitFrames(StampResult, { MountRowResult[4] }, 4)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		commitFrames(StampResult, { MountRowResult[5] }, 5)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		CallbackResult.advance(1)
		ExpectFunction((flatten(Surface.sent))).toEqual({
			1,
			2,
			3,
			4,
			5
		})
	end)
	ItFunction("sends each visible index once, in one event, for a reset after idle", function()
		-- upvalues: Callback (upval), mountFrames (upval), createSurface (upval), commitFrames (upval), ExpectFunction (upval), ImpressionFramesModule (upval)
		local CallbackResult = Callback()
		local MountFramesResult = mountFrames()
		local Surface = createSurface()
		local CommitFramesResult = commitFrames(Surface.impressions.stamp(false), MountFramesResult)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(Surface.sent).toEqual({ { 1, 2, 3 } })
		CallbackResult.advance(5)
		Surface.setVersion(2)
		local StampResult = Surface.impressions.stamp(false)
		
		for i, value in CommitFramesResult do
			ImpressionFramesModule.write(value, StampResult, i, true)
		end
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		CallbackResult.advance(5)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(Surface.sent).toEqual({ { 1, 2, 3 }, { 1, 2, 3 } })
	end)
	ItFunction("scans once per window with the scroller off screen", function()
		-- upvalues: Callback (upval), mountFrames (upval), createObserverSpy (upval), createSurface (upval), commitFrames (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local MountFramesResult = mountFrames()
		local Parent = MountFramesResult[1].Parent
		local Frame = Instance.new("Frame")
		Frame.Size = UDim2.fromOffset(100, 100)
		Frame.Position = UDim2.fromOffset(5000, 0)
		Frame.Parent = Parent
		local ObserverSpy = createObserverSpy()
		local Surface = createSurface({ observer = ObserverSpy.observer, scroller = Frame })
		commitFrames(Surface.impressions.stamp(false), MountFramesResult)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		local CountSamples = #ObserverSpy.samples
		
		for _ = 1, 10 do
			Surface.requests.emit()
			CallbackResult.advance(0.05)
		end
		ExpectFunction(#ObserverSpy.samples).toBe(CountSamples)
		CallbackResult.advance(1)
		ExpectFunction(#ObserverSpy.samples).toBe(CountSamples + 1)
		ExpectFunction(Surface.sent).toEqual({})
	end)
	ItFunction("sends at the post-layout scan after a reattach while awaiting", function()
		-- upvalues: Callback (upval), mountFrames (upval), createSurface (upval), commitFrames (upval), ExpectFunction (upval)
		Callback()
		local MountFramesResult = mountFrames()
		local Surface = createSurface()
		commitFrames(Surface.impressions.stamp(false), MountFramesResult)
		Surface.lifecycle.detach()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(Surface.sent).toEqual({})
		Surface.lifecycle.attach()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(Surface.sent).toEqual({ { 1, 2, 3 } })
	end)
	ItFunction("skips fresh frames at the cap and sends them in the next cycle", function()
		-- upvalues: Callback (upval), mountRow (upval), createSurface (upval), commitFrames (upval), List (upval), ExpectFunction (upval), flatten (upval)
		local CallbackResult = Callback()
		local MountRowResult = mountRow(20, 20, 30)
		local Surface = createSurface()
		local StampResult = Surface.impressions.stamp(false)
		local Count = 0
		local PreRenderConnection = game:GetService("RunService").PreRender:Connect(function()
			-- upvalues: Count (ref), MountRowResult (copy), commitFrames (upval), StampResult (copy)
			Count += 1
			
			if Count <= #MountRowResult then
				commitFrames(StampResult, { MountRowResult[Count] }, Count)
			end
		end)
		table.insert(List, function()
			-- upvalues: PreRenderConnection (copy)
			PreRenderConnection:Disconnect()
		end)
		
		for _ = 1, #MountRowResult + 3 do
			game:GetService("RunService").PreRender:Wait()
		end
		PreRenderConnection:Disconnect()
		CallbackResult.advance(2)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction((flatten(Surface.sent))).toEqual({
			1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20
		})
		ExpectFunction(table.find(Surface.sent[1], 11)).never.toBeNil()
		ExpectFunction(table.find(Surface.sent[1], 12)).toBeNil()
	end)
	ItFunction("stamps no window when no enabled current-stamp frame exists", function()
		-- upvalues: Callback (upval), mountFrames (upval), createSurface (upval), commitFrames (upval), ExpectFunction (upval)
		Callback()
		local MountFramesResult = mountFrames()
		local Surface = createSurface()
		local StampResult = Surface.impressions.stamp(false)
		commitFrames(StampResult, MountFramesResult, 1, false)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(Surface.sent).toEqual({})
		commitFrames(StampResult, MountFramesResult, 1, true)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(Surface.sent).toEqual({ { 1, 2, 3 } })
	end)
	ItFunction("stamps no window for bounds without area", function()
		-- upvalues: Callback (upval), mountFrames (upval), createSurface (upval), commitFrames (upval), ExpectFunction (upval), config (upval)
		Callback()
		local MountFramesResult = mountFrames()
		local Surface = createSurface({ bounds = { min = Vector2.zero, max = Vector2.zero } })
		commitFrames(Surface.impressions.stamp(false), MountFramesResult)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(Surface.sent).toEqual({})
		Surface.setBounds(config)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(Surface.sent).toEqual({ { 1, 2, 3 } })
	end)
	ItFunction("stamps a window for a scan off screen that had frames", function()
		-- upvalues: Callback (upval), mountFrames (upval), createSurface (upval), commitFrames (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local MountFramesResult = mountFrames()
		local Parent = MountFramesResult[1].Parent
		local Frame = Instance.new("Frame")
		Frame.Size = UDim2.fromOffset(100, 100)
		Frame.Position = UDim2.fromOffset(5000, 0)
		Frame.Parent = Parent
		local Surface = createSurface({ scroller = Frame })
		commitFrames(Surface.impressions.stamp(false), MountFramesResult)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(Surface.sent).toEqual({})
		Frame.Position = UDim2.fromOffset(0, 0)
		game:GetService("RunService").PreRender:Wait()
		Surface.requests.emit()
		ExpectFunction(Surface.sent).toEqual({})
		CallbackResult.advance(1)
		ExpectFunction(Surface.sent).toEqual({ { 1, 2, 3 } })
	end)
	ItFunction("resets once per rebuild for two rebuilds in a row", function()
		-- upvalues: Callback (upval), mountFrames (upval), createSurface (upval), commitFrames (upval), ImpressionFramesModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local MountFramesResult = mountFrames()
		local Surface = createSurface()
		local CommitFramesResult = commitFrames(Surface.impressions.stamp(false), MountFramesResult)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		CallbackResult.advance(2)
		
		for i = 2, 3 do
			Surface.setVersion(i)
			local StampResult = Surface.impressions.stamp(false)
			
			for i1, value in CommitFramesResult do
				ImpressionFramesModule.write(value, StampResult, i1, true)
			end
			game:GetService("RunService").PreRender:Wait()
			game:GetService("RunService").PreRender:Wait()
			game:GetService("RunService").PreRender:Wait()
			CallbackResult.advance(2)
			game:GetService("RunService").PreRender:Wait()
			game:GetService("RunService").PreRender:Wait()
		end
		ExpectFunction(Surface.sent).toEqual({ { 1, 2, 3 }, { 1, 2, 3 }, { 1, 2, 3 } })
	end)
	ItFunction("re-tags and sends on a tag change, and A, B, A sends again", function()
		-- upvalues: Callback (upval), mountFrames (upval), createSurface (upval), commitFrames (upval), ExpectFunction (upval), ImpressionFramesModule (upval)
		local CallbackResult = Callback()
		local MountFramesResult = mountFrames()
		local CollectionService = game:GetService("CollectionService")
		local Surface = createSurface()
		local StampResult = Surface.impressions.stamp(false)
		local CommitFramesResult = commitFrames(StampResult, MountFramesResult)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(Surface.sent).toEqual({ { 1, 2, 3 } })
		
		for _, Tag in { "Test_Carousel_2", "Test_Carousel_1" } do
			CallbackResult.advance(2)
			Surface.setTag(Tag)
			local StampResult1 = Surface.impressions.stamp(false)
			ExpectFunction(StampResult1).never.toBe(StampResult)
			
			for i, value in CommitFramesResult do
				ImpressionFramesModule.write(value, StampResult1, i, true)
			end
			game:GetService("RunService").PreRender:Wait()
			game:GetService("RunService").PreRender:Wait()
			game:GetService("RunService").PreRender:Wait()
			CallbackResult.advance(2)
			game:GetService("RunService").PreRender:Wait()
			game:GetService("RunService").PreRender:Wait()
			
			for _, value1 in MountFramesResult do
				ExpectFunction(CollectionService:HasTag(value1, Tag)).toBe(true)
			end
		end
		ExpectFunction(CollectionService:HasTag(MountFramesResult[1], "Test_Carousel_2")).toBe(false)
		ExpectFunction(Surface.sent).toEqual({ { 1, 2, 3 }, { 1, 2, 3 }, { 1, 2, 3 } })
	end)
	ItFunction("sends newly visible items when scrolling after a refresh and after a tag change", function()
		-- upvalues: Callback (upval), mountRow (upval), createSurface (upval), commitFrames (upval), ExpectFunction (upval), ImpressionFramesModule (upval)
		local CallbackResult = Callback()
		local MountRowResult = mountRow(6, 100, 400)
		local Surface = createSurface()
		local CommitFramesResult = commitFrames(Surface.impressions.stamp(false), MountRowResult)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(Surface.sent).toEqual({ { 1, 2, 3 } })
		
		local function scrollBy(XOffset)
			-- upvalues: MountRowResult (copy), Surface (copy), CallbackResult (copy)
			for _, value in MountRowResult do
				value.Position += UDim2.fromOffset(XOffset, 0)
			end
			game:GetService("RunService").PreRender:Wait()
			Surface.requests.emit()
			CallbackResult.advance(2)
			game:GetService("RunService").PreRender:Wait()
			game:GetService("RunService").PreRender:Wait()
		end
		
		Surface.setVersion(2)
		local StampResult = Surface.impressions.stamp(false)
		
		for i, value in CommitFramesResult do
			ImpressionFramesModule.write(value, StampResult, i, true)
		end
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		CallbackResult.advance(2)
		scrollBy(-1200)
		ExpectFunction(Surface.sent).toEqual({ { 1, 2, 3 }, { 1, 2, 3 }, { 4, 5, 6 } })
		Surface.setTag("Test_Carousel_2")
		local StampResult1 = Surface.impressions.stamp(false)
		
		for i1, value1 in CommitFramesResult do
			ImpressionFramesModule.write(value1, StampResult1, i1, true)
		end
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		CallbackResult.advance(2)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		scrollBy(1200)
		ExpectFunction(Surface.sent).toEqual({
			{ 1, 2, 3 },
			{ 1, 2, 3 },
			{ 4, 5, 6 },
			{ 4, 5, 6 },
			{ 1, 2, 3 }
		})
	end)
	ItFunction("sends and reports nothing when unmounted in the middle of a data swap", function()
		-- upvalues: Callback (upval), mountFrames (upval), createSurface (upval), commitFrames (upval), ExpectFunction (upval), ImpressionFramesModule (upval)
		local CallbackResult = Callback()
		local MountFramesResult = mountFrames()
		local Surface = createSurface()
		local CommitFramesResult = commitFrames(Surface.impressions.stamp(false), MountFramesResult)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(Surface.sent).toEqual({ { 1, 2, 3 } })
		Surface.setVersion(2)
		local StampResult = Surface.impressions.stamp(false)
		
		for i, value in CommitFramesResult do
			ImpressionFramesModule.write(value, StampResult, i, true)
		end
		for _, value1 in CommitFramesResult do
			ImpressionFramesModule.setInstance(value1, nil)
		end
		Surface.lifecycle.dispose()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		CallbackResult.advance(2)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(Surface.sent).toEqual({ { 1, 2, 3 } })
		ExpectFunction(CallbackResult.takeReportedErrors()).toEqual({})
	end)
	ItFunction("holds while covered and sends a refresh made while covered on uncover", function()
		-- upvalues: Callback (upval), mountFrames (upval), createObserverSpy (upval), createSurface (upval), commitFrames (upval), ExpectFunction (upval), ImpressionFramesModule (upval)
		local CallbackResult = Callback()
		local MountFramesResult = mountFrames()
		local ObserverSpy = createObserverSpy()
		local Surface = createSurface({ observer = ObserverSpy.observer })
		local CommitFramesResult = commitFrames(Surface.impressions.stamp(false), MountFramesResult)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(Surface.sent).toEqual({ { 1, 2, 3 } })
		CallbackResult.advance(2)
		Surface.lifecycle.setEntryActive(false)
		local CountSamples = #ObserverSpy.samples
		Surface.requests.emit()
		Surface.setVersion(2)
		local StampResult = Surface.impressions.stamp(false)
		
		for i, value in CommitFramesResult do
			ImpressionFramesModule.write(value, StampResult, i, true)
		end
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		CallbackResult.advance(2)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(#ObserverSpy.samples).toBe(CountSamples)
		ExpectFunction(Surface.sent).toEqual({ { 1, 2, 3 } })
		Surface.lifecycle.setEntryActive(true)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		CallbackResult.advance(2)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(Surface.sent).toEqual({ { 1, 2, 3 }, { 1, 2, 3 } })
	end)
	ItFunction("highlights each surface's own frames only, and none of a covered surface", function()
		-- upvalues: Callback (upval), GetVisualizerSwitchModule (upval), List (upval), mountRow (upval), createSurface (upval), commitFrames (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		GetVisualizerSwitchModule.get().setIsEnabled(true)
		table.insert(List, function()
			-- upvalues: GetVisualizerSwitchModule (upval)
			GetVisualizerSwitchModule.get().setIsEnabled(false)
		end)
		local MountRowResult = mountRow(3, 100, 120)
		local MountRowResult1 = mountRow(3, 100, 120)
		local Surface = createSurface({ entryKey = "entry-page" })
		local Surface1 = createSurface({ entryKey = "entry-sheet" })
		commitFrames(Surface.impressions.stamp(false), MountRowResult)
		commitFrames(Surface1.impressions.stamp(false), MountRowResult1)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		CallbackResult.advance(0.1)
		local BackgroundColor3 = MountRowResult[1].BackgroundColor3
		local BackgroundColor3_1 = MountRowResult1[1].BackgroundColor3
		ExpectFunction(BackgroundColor3).never.toBe(BackgroundColor3_1)
		
		for i = 1, 3 do
			ExpectFunction(MountRowResult[i].BorderSizePixel).toBe(15)
			ExpectFunction(MountRowResult[i].BackgroundColor3).toBe(BackgroundColor3)
			ExpectFunction(MountRowResult1[i].BorderSizePixel).toBe(15)
			ExpectFunction(MountRowResult1[i].BackgroundColor3).toBe(BackgroundColor3_1)
		end
		Surface1.lifecycle.setEntryActive(false)
		
		for _, value in MountRowResult1 do
			value.BorderSizePixel = 3
		end
		for _, value1 in MountRowResult do
			value1.BorderSizePixel = 3
		end
		CallbackResult.advance(0.1)
		
		for i1 = 1, 3 do
			ExpectFunction(MountRowResult1[i1].BorderSizePixel).toBe(3)
			ExpectFunction(MountRowResult[i1].BorderSizePixel).toBe(15)
		end
	end)
	ItFunction("applies a live switch change to every tracking surface, each on its own frames", function()
		-- upvalues: Callback (upval), List (upval), GetVisualizerSwitchModule (upval), mountRow (upval), createSurface (upval), commitFrames (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		table.insert(List, function()
			-- upvalues: GetVisualizerSwitchModule (upval)
			GetVisualizerSwitchModule.get().setIsEnabled(false)
		end)
		local MountRowResult = mountRow(3, 100, 120)
		local MountRowResult1 = mountRow(3, 100, 120)
		local BorderSizePixel = MountRowResult[1].BorderSizePixel
		local Surface = createSurface({ entryKey = "entry-page" })
		local Surface1 = createSurface({ entryKey = "entry-sheet" })
		commitFrames(Surface.impressions.stamp(false), MountRowResult)
		commitFrames(Surface1.impressions.stamp(false), MountRowResult1)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		CallbackResult.advance(0.1)
		ExpectFunction(MountRowResult[1].BorderSizePixel).toBe(BorderSizePixel)
		ExpectFunction(MountRowResult1[1].BorderSizePixel).toBe(BorderSizePixel)
		GetVisualizerSwitchModule.get().setIsEnabled(true)
		CallbackResult.advance(0.1)
		
		for i = 1, 3 do
			ExpectFunction(MountRowResult[i].BorderSizePixel).toBe(15)
			ExpectFunction(MountRowResult1[i].BorderSizePixel).toBe(15)
		end
		GetVisualizerSwitchModule.get().setIsEnabled(false)
		
		for i1 = 1, 3 do
			ExpectFunction(MountRowResult[i1].BorderSizePixel).toBe(BorderSizePixel)
			ExpectFunction(MountRowResult1[i1].BorderSizePixel).toBe(BorderSizePixel)
		end
	end)
	ItFunction("does not restore a highlighted frame that moved to another surface", function()
		-- upvalues: Callback (upval), GetVisualizerSwitchModule (upval), List (upval), mountRow (upval), createSurface (upval), commitFrames (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		GetVisualizerSwitchModule.get().setIsEnabled(true)
		table.insert(List, function()
			-- upvalues: GetVisualizerSwitchModule (upval)
			GetVisualizerSwitchModule.get().setIsEnabled(false)
		end)
		local MountRowResult = mountRow(3, 100, 120)
		local Surface = createSurface({ entryKey = "entry-first" })
		commitFrames(Surface.impressions.stamp(false), MountRowResult)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		CallbackResult.advance(0.1)
		ExpectFunction(MountRowResult[1].BorderSizePixel).toBe(15)
		commitFrames(createSurface({ entryKey = "entry-second" }).impressions.stamp(false), MountRowResult)
		
		for _, value in MountRowResult do
			value.BorderSizePixel = 3
		end
		Surface.setTracking(false)
		ExpectFunction(MountRowResult[1].BorderSizePixel).toBe(3)
	end)
	ItFunction("sends nothing from a surface whose entry is covered before any frame commits", function()
		-- upvalues: Callback (upval), mountFrames (upval), createSurface (upval), commitFrames (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local MountFramesResult = mountFrames()
		local Surface = createSurface()
		Surface.lifecycle.setEntryActive(false)
		commitFrames(Surface.impressions.stamp(false), MountFramesResult)
		Surface.requests.emit()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		CallbackResult.advance(3)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(Surface.sent).toEqual({})
	end)
	ItFunction("keeps a separate seen ledger per entry for two surfaces on one tag and the same indexes", function()
		-- upvalues: Callback (upval), mountRow (upval), createSurface (upval), commitFrames (upval), ExpectFunction (upval)
		Callback()
		local MountRowResult = mountRow(3, 100, 120)
		local MountRowResult1 = mountRow(3, 100, 120)
		local Surface = createSurface({ entryKey = "entry-page" })
		local Surface1 = createSurface({ entryKey = "entry-sheet" })
		commitFrames(Surface.impressions.stamp(false), MountRowResult)
		commitFrames(Surface1.impressions.stamp(false), MountRowResult1)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(Surface.sent).toEqual({ { 1, 2, 3 } })
		ExpectFunction(Surface1.sent).toEqual({ { 1, 2, 3 } })
	end)
	ItFunction("sends a pooled row's items once when it shows again after a reset refresh", function()
		-- upvalues: Callback (upval), mountFrames (upval), SignalsModule (upval), List (upval), RegisterListRowModule (upval), createSurface (upval), commitFrames (upval), ExpectFunction (upval), ImpressionFramesModule (upval)
		local CallbackResult = Callback()
		local MountFramesResult = mountFrames()
		local Frame = Instance.new("Frame")
		Frame.Size = UDim2.fromOffset(1000, 800)
		Frame.BackgroundTransparency = 1
		Frame.Parent = MountFramesResult[1].Parent
		local Frame1 = Instance.new("Frame")
		Frame1.Size = UDim2.fromOffset(1000, 800)
		Frame1.BackgroundTransparency = 1
		Frame1.Parent = Frame
		
		for _, value in MountFramesResult do
			value.Parent = Frame1
		end
		local Signal, Signal2 = SignalsModule.createSignal(true)
		table.insert(List, RegisterListRowModule("entry-cases", Frame1, Signal))
		local Surface = createSurface({ scroller = Frame })
		local CommitFramesResult = commitFrames(Surface.impressions.stamp(false), MountFramesResult)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(Surface.sent).toEqual({ { 1, 2, 3 } })
		CallbackResult.advance(2)
		Signal2(false)
		Surface.setVersion(2)
		local StampResult = Surface.impressions.stamp(false)
		
		for i, value1 in CommitFramesResult do
			ImpressionFramesModule.write(value1, StampResult, i, true)
		end
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		Surface.requests.emit()
		CallbackResult.advance(2)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(Surface.sent).toEqual({ { 1, 2, 3 } })
		Signal2(true)
		Surface.requests.emit()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		CallbackResult.advance(2)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		Surface.requests.emit()
		CallbackResult.advance(2)
		ExpectFunction(Surface.sent).toEqual({ { 1, 2, 3 }, { 1, 2, 3 } })
	end)
	ItFunction("sends again on a new entry of the same route", function()
		-- upvalues: Callback (upval), mountFrames (upval), createSurface (upval), commitFrames (upval), ExpectFunction (upval), ImpressionFramesModule (upval), ReleaseSeenLedgerFunction (upval)
		Callback()
		local MountFramesResult = mountFrames()
		local Surface = createSurface({ entryKey = "entry-visit-1" })
		local CommitFramesResult = commitFrames(Surface.impressions.stamp(false), MountFramesResult)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(Surface.sent).toEqual({ { 1, 2, 3 } })
		
		for _, value in CommitFramesResult do
			ImpressionFramesModule.setInstance(value, nil)
		end
		Surface.lifecycle.dispose()
		ReleaseSeenLedgerFunction("entry-visit-1")
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		local Surface1 = createSurface({ entryKey = "entry-visit-2" })
		commitFrames(Surface1.impressions.stamp(false), MountFramesResult)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(Surface1.sent).toEqual({ { 1, 2, 3 } })
	end)
	ItFunction("keeps a frame through a ref swap and a deps change, and removes it when its ref gets nil", function()
		-- upvalues: Callback (upval), mountFrames (upval), createSurface (upval), commitFrames (upval), ImpressionFramesModule (upval), ExpectFunction (upval), ImpressionsConstantsModule (upval)
		Callback()
		local MountFramesResult = mountFrames()
		local StampResult = createSurface().impressions.stamp(false)
		local CommitFramesResultEntry = commitFrames(StampResult, { MountFramesResult[1] })[1]
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		local CollectionService = game:GetService("CollectionService")
		local OwnerOf = ImpressionFramesModule.tables().ownerOf
		local OwnerOfEntry = OwnerOf[MountFramesResult[1]]
		ExpectFunction(CollectionService:HasTag(MountFramesResult[1], "Test_Carousel_1")).toBe(true)
		CommitFramesResultEntry.ref(nil)
		CommitFramesResultEntry.ref(MountFramesResult[1])
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(OwnerOf[MountFramesResult[1]]).toBe(OwnerOfEntry)
		ExpectFunction(CollectionService:HasTag(MountFramesResult[1], "Test_Carousel_1")).toBe(true)
		ImpressionFramesModule.write(CommitFramesResultEntry, StampResult, 5, true)
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(OwnerOf[MountFramesResult[1]]).toBe(OwnerOfEntry)
		ExpectFunction(MountFramesResult[1]:GetAttribute(ImpressionsConstantsModule.ItemIndex)).toBe(5)
		CommitFramesResultEntry.ref(nil)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(OwnerOf[MountFramesResult[1]]).toBeNil()
		ExpectFunction(CollectionService:HasTag(MountFramesResult[1], "Test_Carousel_1")).toBe(false)
		ExpectFunction(MountFramesResult[1]:GetAttribute(ImpressionsConstantsModule.ItemIndex)).toBeNil()
	end)
	ItFunction("holds one effect while not tracking, and builds the rest on the rising edge", function()
		-- upvalues: Callback (upval), mountFrames (upval), createSurface (upval), ExpectFunction (upval), CountNodesModule (upval)
		Callback()
		local MountFramesResult = mountFrames()
		local Frame = Instance.new("Frame")
		Frame.Size = UDim2.fromOffset(1000, 800)
		Frame.BackgroundTransparency = 1
		Frame.Parent = MountFramesResult[1].Parent
		createSurface({ area = "frame", container = Frame })
		local Surface = createSurface({ area = "frame", container = Frame })
		local Surface1 = createSurface({ area = "frame", isTracking = false, container = Frame })
		ExpectFunction(Surface1.attachNodes).toEqual({ signals = 0, computeds = 0, effects = 1 })
		ExpectFunction(Surface1.impressions.stamp(false)).toBeNil()
		local CountNodesModuleResult = CountNodesModule(function()
			-- upvalues: Surface1 (copy)
			Surface1.setTracking(true)
		end)
		ExpectFunction(CountNodesModuleResult).toEqual({ signals = 2, computeds = 2, effects = 6 })
		ExpectFunction({
			signals = Surface.attachNodes.signals - CountNodesModuleResult.signals,
			computeds = Surface.attachNodes.computeds - CountNodesModuleResult.computeds,
			effects = Surface.attachNodes.effects - CountNodesModuleResult.effects
		}).toEqual({ signals = 0, computeds = 0, effects = 1 })
		Surface1.setTracking(false)
		ExpectFunction(Surface1.impressions.stamp(false)).toBeNil()
		ExpectFunction((CountNodesModule(function()
			-- upvalues: Surface1 (copy)
			Surface1.setTracking(true)
		end))).toEqual({ signals = 2, computeds = 1, effects = 6 })
	end)
	ItFunction("keeps the shared bounds across tracking edges and drops them when the entry is disposed", function()
		-- upvalues: Callback (upval), createSurface (upval), CreateViewportBoundsStoreModule (upval), List (upval), ExpectFunction (upval)
		Callback()
		local Surface = createSurface({ isTracking = false })
		Surface.setTracking(true)
		local ViewportBoundsStoreModule = CreateViewportBoundsStoreModule(Surface.contentBounds)
		table.insert(List, ViewportBoundsStoreModule.destroy)
		Surface.setTracking(false)
		local ViewportBoundsStoreModule1 = CreateViewportBoundsStoreModule(Surface.contentBounds)
		table.insert(List, ViewportBoundsStoreModule1.destroy)
		ExpectFunction(ViewportBoundsStoreModule1.getBounds).toBe(ViewportBoundsStoreModule.getBounds)
		Surface.lifecycle.dispose()
		ViewportBoundsStoreModule.release()
		ViewportBoundsStoreModule1.release()
		local ViewportBoundsStoreModule2 = CreateViewportBoundsStoreModule(Surface.contentBounds)
		table.insert(List, ViewportBoundsStoreModule2.destroy)
		table.insert(List, ViewportBoundsStoreModule2.release)
		ExpectFunction(ViewportBoundsStoreModule2.getBounds).never.toBe(ViewportBoundsStoreModule.getBounds)
	end)
	ItFunction("builds the bounds store per area kind", function()
		-- upvalues: Callback (upval), mountFrames (upval), createSurface (upval), CountNodesModule (upval), ExpectFunction (upval)
		Callback()
		local MountFramesResult = mountFrames()
		local Frame = Instance.new("Frame")
		Frame.Size = UDim2.fromOffset(1000, 800)
		Frame.BackgroundTransparency = 1
		Frame.Parent = MountFramesResult[1].Parent
		local t = {}
		
		for _, Area in { "screen", "frame", "frameClipped" } do
			createSurface({ container = Frame, area = Area })
			local Surface = createSurface({ isTracking = false, container = Frame, area = Area })
			t[Area] = CountNodesModule(function()
				-- upvalues: Surface (copy)
				Surface.setTracking(true)
			end)
		end
		ExpectFunction(t).toEqual({
			screen = { signals = 1, computeds = 1, effects = 4 },
			frame = { signals = 2, computeds = 2, effects = 6 },
			frameClipped = { signals = 3, computeds = 2, effects = 6 }
		})
	end)
	ItFunction("sends at the first scan after layout when tracking starts after the commit", function()
		-- upvalues: Callback (upval), mountFrames (upval), createSurface (upval), commitFrames (upval), ExpectFunction (upval), ImpressionFramesModule (upval)
		Callback()
		local MountFramesResult = mountFrames()
		local Surface = createSurface({ isTracking = false })
		local CommitFramesResult = commitFrames(Surface.impressions.stamp(false), MountFramesResult)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		Surface.setTracking(true)
		local StampResult = Surface.impressions.stamp(false)
		ExpectFunction(StampResult).never.toBeNil()
		
		for i, value in CommitFramesResult do
			ImpressionFramesModule.write(value, StampResult, i, true)
		end
		ExpectFunction(Surface.sent).toEqual({})
		local Count = 0
		while #Surface.sent == 0 and Count < 12 do
			game:GetService("RunService").PreRender:Wait()
			Count += 1
		end
		ExpectFunction(Count >= 2).toBe(true)
		ExpectFunction(Surface.sent).toEqual({ { 1, 2, 3 } })
	end)
	ItFunction("re-sends everything on a flip after not tracking, and a drop tears down what the flip built", function()
		-- upvalues: Callback (upval), mountFrames (upval), createObserverSpy (upval), createSurface (upval), commitFrames (upval), ExpectFunction (upval), ImpressionFramesModule (upval)
		local CallbackResult = Callback()
		local MountFramesResult = mountFrames()
		local ObserverSpy = createObserverSpy()
		local Surface = createSurface({ observer = ObserverSpy.observer })
		local CommitFramesResult = commitFrames(Surface.impressions.stamp(false), MountFramesResult)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(Surface.sent).toEqual({ { 1, 2, 3 } })
		ExpectFunction(ObserverSpy.attaches).toBe(1)
		Surface.setTracking(false)
		ExpectFunction(ObserverSpy.detachReasons).toEqual({ "teardown" })
		ExpectFunction(Surface.impressions.stamp(false)).toBeNil()
		local CountSamples = #ObserverSpy.samples
		
		for i, value in CommitFramesResult do
			ImpressionFramesModule.write(value, nil, i, true)
		end
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		Surface.requests.emit()
		CallbackResult.advance(2)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(#ObserverSpy.samples).toBe(CountSamples)
		ExpectFunction(Surface.sent).toEqual({ { 1, 2, 3 } })
		Surface.setTracking(true)
		ExpectFunction(ObserverSpy.attaches).toBe(2)
		local StampResult = Surface.impressions.stamp(false)
		
		for i1, value1 in CommitFramesResult do
			ImpressionFramesModule.write(value1, StampResult, i1, true)
		end
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(Surface.sent).toEqual({ { 1, 2, 3 }, { 1, 2, 3 } })
	end)
end)
local list = {
	3, 1, 5, 2, 4, 8, 6, 7
}

local function commitInMountOrder(StampResult, p4)
	-- upvalues: list (copy), commitFrames (copy)
	local t = {}
	
	for i, value in list do
		t[i] = commitFrames(StampResult, { p4[i] }, value)[1]
	end
	return t
end

local function refreshInReverse(Surface, p5, p6)
	-- upvalues: ImpressionFramesModule (copy)
	Surface.setVersion(2)
	local StampResult = Surface.impressions.stamp(false)
	
	for i = #p5, 1, -1 do
		ImpressionFramesModule.write(p5[i], StampResult, p6[i], true)
	end
end

DescribeFunction("attachImpressions mount order", function()
	-- upvalues: ItFunction (copy), Callback (copy), mountRow (copy), createSurface (copy), commitInMountOrder (copy), ExpectFunction (copy), list (copy), refreshInReverse (copy), ImpressionFramesModule (copy), commitFrames (copy)
	ItFunction("sends the indexes of one event in mount order, and again after a data version change", function()
		-- upvalues: Callback (upval), mountRow (upval), createSurface (upval), commitInMountOrder (upval), ExpectFunction (upval), list (upval), refreshInReverse (upval)
		local CallbackResult = Callback()
		local MountRowResult = mountRow(8, 100, 110)
		local Surface = createSurface()
		local CommitInMountOrderResult = commitInMountOrder(Surface.impressions.stamp(false), MountRowResult)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ExpectFunction(Surface.sentInOrder).toEqual({ list })
		CallbackResult.advance(2)
		refreshInReverse(Surface, CommitInMountOrderResult, list)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		CallbackResult.advance(1)
		ExpectFunction(Surface.sentInOrder).toEqual({ list, list })
	end)
	ItFunction("keeps the order of the rest after a release, and a frame mounted later comes last", function()
		-- upvalues: Callback (upval), mountRow (upval), createSurface (upval), commitInMountOrder (upval), ImpressionFramesModule (upval), commitFrames (upval), refreshInReverse (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local MountRowResult = mountRow(9, 100, 110)
		local Surface = createSurface()
		local StampResult = Surface.impressions.stamp(false)
		local CommitInMountOrderResult = commitInMountOrder(StampResult, MountRowResult)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ImpressionFramesModule.setInstance(CommitInMountOrderResult[3], nil)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		local CommitFramesResultEntry = commitFrames(StampResult, { MountRowResult[9] }, 9)[1]
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		CallbackResult.advance(2)
		local list = {
			CommitInMountOrderResult[1], CommitInMountOrderResult[2],
			CommitInMountOrderResult[4], CommitInMountOrderResult[5],
			CommitInMountOrderResult[6], CommitInMountOrderResult[7],
			CommitInMountOrderResult[8], CommitFramesResultEntry
		}
		local list1 = {
			3, 1, 2, 4, 8, 6, 7, 9
		}
		refreshInReverse(Surface, list, list1)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		CallbackResult.advance(1)
		ExpectFunction(Surface.sentInOrder[#Surface.sentInOrder]).toEqual(list1)
	end)
	ItFunction("sends a re-enabled frame last", function()
		-- upvalues: Callback (upval), mountRow (upval), createSurface (upval), commitInMountOrder (upval), ImpressionFramesModule (upval), refreshInReverse (upval), list (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local MountRowResult = mountRow(8, 100, 110)
		local Surface = createSurface()
		local StampResult = Surface.impressions.stamp(false)
		local CommitInMountOrderResult = commitInMountOrder(StampResult, MountRowResult)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ImpressionFramesModule.write(CommitInMountOrderResult[1], StampResult, 3, false)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		ImpressionFramesModule.write(CommitInMountOrderResult[1], StampResult, 3, true)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		CallbackResult.advance(2)
		refreshInReverse(Surface, CommitInMountOrderResult, list)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		CallbackResult.advance(1)
		ExpectFunction(Surface.sentInOrder[#Surface.sentInOrder]).toEqual({
			1, 5, 2, 4, 8, 6, 7, 3
		})
	end)
end)

local function ownedObjects(Key, p7)
	local t = {}
	local config = { tables = 0, functions = 0 }
	
	local function walk(Key)
		-- upvalues: p7 (copy), t (copy), config (copy), walk (copy)
		if p7[Key] or t[Key] then return end
		if typeof(Key) == "function" then
			t[Key] = true
			config.functions += 1
			
			return
		end
		if typeof(Key) == "table" then
			t[Key] = true
			config.tables += 1
			
			for i, value in Key do
				walk(i)
				walk(value)
			end
		end
	end
	
	walk(Key)
	
	return config
end

DescribeFunction("attachImpressions per-item and per-step cost", function()
	-- upvalues: ItFunction (copy), Callback (copy), mountFrames (copy), createSurface (copy), commitFrames (copy), ImpressionFramesModule (copy), ExpectFunction (copy), ownedObjects (copy), CountNodesModule (copy), mountRow (copy), layoutSteps (copy), MaxFramesModule (copy), List (copy)
	ItFunction("keeps two tables and one closure per tracked frame, and nothing in the Signals graph", function()
		-- upvalues: Callback (upval), mountFrames (upval), createSurface (upval), commitFrames (upval), ImpressionFramesModule (upval), ExpectFunction (upval), ownedObjects (upval), CountNodesModule (upval), mountRow (upval)
		Callback()
		local MountFramesResult = mountFrames()
		local StampResult = createSurface().impressions.stamp(false)
		local CommitFramesResultEntry = commitFrames(StampResult, MountFramesResult)[2]
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		local OwnerOfEntry = ImpressionFramesModule.tables().ownerOf[MountFramesResult[2]]
		ExpectFunction(OwnerOfEntry).never.toBeNil()
		local OwnerOfEntry1 = ImpressionFramesModule.tables().ownerOf[MountFramesResult[1]]
		local OwnerOfEntry2 = ImpressionFramesModule.tables().ownerOf[MountFramesResult[3]]
		ExpectFunction(OwnerOfEntry.surface.first).toBe(OwnerOfEntry1)
		ExpectFunction(OwnerOfEntry.previous).toBe(OwnerOfEntry1)
		ExpectFunction(OwnerOfEntry.next).toBe(OwnerOfEntry2)
		ExpectFunction(OwnerOfEntry.surface.last).toBe(OwnerOfEntry2)
		local OwnedObjectsResult = ownedObjects(CommitFramesResultEntry, {
			[OwnerOfEntry.surface] = true,
			[StampResult] = true,
			[OwnerOfEntry.effectFire] = true,
			[OwnerOfEntry1] = true,
			[OwnerOfEntry2] = true
		})
		ExpectFunction(OwnedObjectsResult.tables).toBeLessThanOrEqual(2)
		ExpectFunction(OwnedObjectsResult.functions).toBeLessThanOrEqual(1)
		ExpectFunction((CountNodesModule(function()
			-- upvalues: commitFrames (upval), StampResult (copy), mountRow (upval)
			commitFrames(StampResult, { mountRow(1, 100, 120)[1] }, 4)
			game:GetService("RunService").PreRender:Wait()
			game:GetService("RunService").PreRender:Wait()
			game:GetService("RunService").PreRender:Wait()
		end))).toEqual({ signals = 0, computeds = 0, effects = 0 })
	end)
	ItFunction("runs no effect and builds no node on a scroll event of a tracking surface", function()
		-- upvalues: Callback (upval), mountFrames (upval), createSurface (upval), commitFrames (upval), CountNodesModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local MountFramesResult = mountFrames()
		local Surface = createSurface()
		commitFrames(Surface.impressions.stamp(false), MountFramesResult)
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		game:GetService("RunService").PreRender:Wait()
		CallbackResult.advance(2)
		ExpectFunction((CountNodesModule(function()
			-- upvalues: Surface (copy)
			Surface.requests.emit()
			Surface.requests.emit()
			Surface.requests.emit()
			Surface.requests.emit()
			Surface.requests.emit()
		end))).toEqual({ signals = 0, computeds = 0, effects = 0 })
	end)
	ItFunction("fires the layout step only in a cycle: none idle, two for a commit, the cap at worst", function()
		-- upvalues: Callback (upval), mountRow (upval), createSurface (upval), commitFrames (upval), ImpressionFramesModule (upval), layoutSteps (upval), ExpectFunction (upval), MaxFramesModule (upval), List (upval)
		local CallbackResult = Callback()
		local MountRowResult = mountRow(20, 20, 30)
		local StampResult = createSurface().impressions.stamp(false)
		commitFrames(StampResult, { MountRowResult[1] })
		local Surface = ImpressionFramesModule.tables().ownerOf[MountRowResult[1]].surface
		local Fires = Surface.fires
		layoutSteps(10)
		local FiresDelta = Surface.fires - Fires
		ExpectFunction(FiresDelta).toBeGreaterThan(0)
		ExpectFunction(FiresDelta).toBeLessThanOrEqual(2)
		CallbackResult.advance(2)
		layoutSteps(10)
		ExpectFunction(Surface.fires - Fires).toBe(FiresDelta)
		local Count = 0
		local PreRenderConnection = game:GetService("RunService").PreRender:Connect(function()
			-- upvalues: Count (ref), MaxFramesModule (upval), commitFrames (upval), StampResult (copy), MountRowResult (copy)
			Count += 1
			
			if Count < MaxFramesModule then
				commitFrames(StampResult, { MountRowResult[Count + 1] }, Count + 1)
			end
		end)
		table.insert(List, function()
			-- upvalues: PreRenderConnection (copy)
			PreRenderConnection:Disconnect()
		end)
		local Fires1 = Surface.fires
		
		for _ = 1, MaxFramesModule + 5 do
			game:GetService("RunService").PreRender:Wait()
		end
		ExpectFunction(Surface.fires - Fires1).toBeLessThanOrEqual(MaxFramesModule)
		PreRenderConnection:Disconnect()
	end)
end)