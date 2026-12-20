local Parent = script:FindFirstAncestor("LayoutCore").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local BeforeAllFunction = JestGlobalsModule.beforeAll
local AfterAllFunction = JestGlobalsModule.afterAll
local AfterEach = JestGlobalsModule.afterEach
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local StepFramesModule = require(Parent.Dev.HostDev.stepFrames)
local CreateMeasureBeforeShowModule = require(script.Parent.createMeasureBeforeShow)
local LayoutTelemetryModule = require(script.Parent.Parent.Generated.LayoutTelemetry)
local ShellErrorTelemetryModule = require(Parent.TelemetryFields.Generated.ShellErrorTelemetry)
local BindableEvent = nil

local function _()
	-- upvalues: BindableEvent (ref)
	local BindableEvent1 = Instance.new("BindableEvent")
	BindableEvent = BindableEvent1
	
	return BindableEvent1
end

DescribeFunction("createMeasureBeforeShow", function()
	-- upvalues: FakeRuntimeHostsModule (copy), AfterEach (copy), BeforeAllFunction (copy), Jest (copy), BindableEvent (ref), AfterAllFunction (copy), ItFunction (copy), CreateMeasureBeforeShowModule (copy), ExpectFunction (copy), StepFramesModule (copy), ShellErrorTelemetryModule (copy), LayoutTelemetryModule (copy), SignalsModule (copy)
	local FakeRuntimeHostsModuleResult = FakeRuntimeHostsModule(AfterEach)
	
	local function reportErrorCalls(p1)
		local List = {}
		
		for _, call in p1.calls do
			if call.method == "reportError" then
				table.insert(List, call)
			end
		end
		return List
	end
	
	local GetServiceFunction = game.GetService
	BeforeAllFunction(function()
		-- upvalues: Jest (upval), BindableEvent (upval), GetServiceFunction (copy)
		Jest.spyOn(game, "GetService").mockImplementation(function(_, p2)
			-- upvalues: BindableEvent (upval), GetServiceFunction (upval)
			return if p2 == "RunService" and BindableEvent ~= nil then { PreRender = BindableEvent.Event } else GetServiceFunction(game, p2)
		end)
	end)
	AfterAllFunction(function()
		-- upvalues: Jest (upval)
		Jest.restoreAllMocks()
	end)
	ItFunction("shows the root only once a correction chain has landed, on a layout equal to its settled one", function()
		-- upvalues: BindableEvent (upval), CreateMeasureBeforeShowModule (upval), ExpectFunction (upval)
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = game:GetService("CoreGui")
		local Frame = Instance.new("Frame")
		Frame.Size = UDim2.fromScale(1, 1)
		Frame.Visible = false
		Frame.Parent = ScreenGui
		local Frame1 = Instance.new("Frame")
		Frame1.Size = UDim2.fromOffset(300, 0)
		Frame1.AutomaticSize = Enum.AutomaticSize.Y
		local ListLayout = Instance.new("UIListLayout")
		ListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		ListLayout.Parent = Frame1
		local Frame2 = Instance.new("Frame")
		Frame2.Size = UDim2.new(1, 0, 0, 25)
		Frame2.LayoutOrder = 1
		Frame2.Parent = Frame1
		local Frame3 = Instance.new("Frame")
		Frame3.Size = UDim2.new(1, 0, 0, 10)
		Frame3.LayoutOrder = 2
		Frame3.Parent = Frame1
		local Flag = false
		Frame1:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
			-- upvalues: Flag (ref), Frame2 (copy)
			if not Flag then
				Flag = true
				Frame2.Size = UDim2.new(1, 0, 0, 27)
			end
		end)
		Frame2:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
			-- upvalues: Frame3 (copy), Frame2 (copy)
			Frame3.Size = UDim2.new(1, 0, 0, Frame2.AbsoluteSize.Y)
		end)
		Frame1.Parent = Frame
		local BindableEvent1 = Instance.new("BindableEvent")
		BindableEvent = BindableEvent1
		local List = {}
		local Test = CreateMeasureBeforeShowModule({
			name = "test",
			report = function(p2)
				-- upvalues: List (copy)
				table.insert(List, p2)
			end
		})
		Test.attach(Frame)
		ExpectFunction(Test.isShown(false)).toBe(false)
		
		local function _()
			-- upvalues: BindableEvent1 (copy)
			BindableEvent1:Fire()
			task.wait()
		end
		
		local Count = 0
		while not Test.isShown(false) and Count < 10 do
			BindableEvent1:Fire()
			task.wait()
			Count += 1
		end
		local list = {
			Frame1.AbsoluteSize.Y,
			Frame2.AbsoluteSize.Y,
			Frame3.AbsoluteSize.Y
		}
		BindableEvent1:Fire()
		task.wait()
		BindableEvent1:Fire()
		task.wait()
		ExpectFunction(List).toEqual({})
		ExpectFunction(list).toEqual({ 54, 27, 27 })
		ExpectFunction({
			Frame1.AbsoluteSize.Y,
			Frame2.AbsoluteSize.Y,
			Frame3.AbsoluteSize.Y
		}).toEqual(list)
		Test.dispose()
		ScreenGui:Destroy()
	end)
	ItFunction("waits for a ScrollingFrame's canvas that is rewritten a frame after its rows lay out", function()
		-- upvalues: BindableEvent (upval), CreateMeasureBeforeShowModule (upval), ExpectFunction (upval)
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = game:GetService("CoreGui")
		local Frame = Instance.new("Frame")
		Frame.Size = UDim2.fromOffset(300, 400)
		Frame.Visible = false
		Frame.Parent = ScreenGui
		local ScrollFrame = Instance.new("ScrollingFrame")
		ScrollFrame.Size = UDim2.fromScale(1, 1)
		ScrollFrame.CanvasSize = UDim2.fromOffset(0, 2000)
		ScrollFrame.Parent = Frame
		local Frame1 = Instance.new("Frame")
		Frame1.Size = UDim2.new(1, 0, 0, 100)
		Frame1.Parent = ScrollFrame
		local BindableEvent1 = Instance.new("BindableEvent")
		local v1 = 0
		BindableEvent1.Event:Connect(function()
			-- upvalues: v1 (ref), ScrollFrame (copy), Frame1 (copy)
			if v1 == 0 then
				v1 = 1
				ScrollFrame.CanvasSize = UDim2.fromOffset(0, 1966)
				
				return
			end
			if v1 == 1 then
				v1 = 2
				Frame1.Position = UDim2.fromOffset(0, 34)
			end
		end)
		local BindableEvent2 = Instance.new("BindableEvent")
		BindableEvent = BindableEvent2
		local Test = CreateMeasureBeforeShowModule({ name = "test", report = function() end })
		Test.attach(Frame)
		Frame1.Size = UDim2.new(1, 0, 0, 80)
		local v2 = nil
		local Count = 0
		while v2 == nil and Count < 10 do
			BindableEvent2:Fire()
			task.wait()
			
			if Test.isShown(false) then
				v2 = {
					ScrollFrame.AbsoluteCanvasSize.Y,
					Frame1.AbsolutePosition.Y - ScrollFrame.AbsolutePosition.Y
				}
			end
			BindableEvent1:Fire()
			task.wait()
			Count += 1
		end
		ExpectFunction(v2).toEqual({ 1966, 34 })
		Test.dispose()
		ScreenGui:Destroy()
	end)
	ItFunction("reports a layout-child root unless the owner hides another root (shouldHideWatchedRoot = false)", function()
		-- upvalues: BindableEvent (upval), CreateMeasureBeforeShowModule (upval), ExpectFunction (upval)
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = game:GetService("CoreGui")
		local Frame = Instance.new("Frame")
		Frame.AutomaticSize = Enum.AutomaticSize.Y
		Frame.Parent = ScreenGui
		local Frame1 = Instance.new("Frame")
		Frame1.Parent = Frame
		BindableEvent = Instance.new("BindableEvent")
		local List = {}
		
		local function Report(p2)
			-- upvalues: List (copy)
			table.insert(List, p2)
		end
		
		local Child = CreateMeasureBeforeShowModule({ name = "child", report = Report })
		Child.attach(Frame1)
		Child.dispose()
		ExpectFunction(#List).toBe(1)
		ExpectFunction(List[1]).toContain("must not be a layout child")
		local Child1 = CreateMeasureBeforeShowModule({
			name = "child",
			shouldHideWatchedRoot = false,
			report = Report
		})
		Child1.attach(Frame1)
		Child1.dispose()
		ExpectFunction(#List).toBe(1)
		ScreenGui:Destroy()
	end)
	ItFunction("without a report option, a layout-child root warns and reports to the host, and never throws", function()
		-- upvalues: FakeRuntimeHostsModuleResult (copy), BindableEvent (upval), CreateMeasureBeforeShowModule (upval), ExpectFunction (upval), reportErrorCalls (copy)
		local FakeRuntimeHostsModuleResultResult = FakeRuntimeHostsModuleResult()
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = game:GetService("CoreGui")
		local Frame = Instance.new("Frame")
		Frame.AutomaticSize = Enum.AutomaticSize.Y
		Frame.Parent = ScreenGui
		local Frame1 = Instance.new("Frame")
		Frame1.Parent = Frame
		BindableEvent = Instance.new("BindableEvent")
		local Child = CreateMeasureBeforeShowModule({ name = "child" })
		ExpectFunction(function()
			-- upvalues: Child (copy), Frame1 (copy)
			Child.attach(Frame1)
		end).never.toThrow()
		Child.dispose()
		local ReportErrorCallsResult = reportErrorCalls(FakeRuntimeHostsModuleResultResult)
		ExpectFunction(#ReportErrorCallsResult).toBe(1)
		ExpectFunction(ReportErrorCallsResult[1].arguments[1]).toContain("must not be a layout child")
		ExpectFunction(FakeRuntimeHostsModuleResultResult.takeReportedErrors()).toEqual({
			"measure-before-show \"child\": the root must not be a layout child (hiding it would move its siblings)"
		})
		ScreenGui:Destroy()
	end)
	ItFunction("shows the content, warns and reports to the host when the layout does not settle within the frame limit", function()
		-- upvalues: FakeRuntimeHostsModuleResult (copy), BindableEvent (upval), CreateMeasureBeforeShowModule (upval), StepFramesModule (upval), ExpectFunction (upval), reportErrorCalls (copy)
		local FakeRuntimeHostsModuleResultResult = FakeRuntimeHostsModuleResult()
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = game:GetService("CoreGui")
		local Frame = Instance.new("Frame")
		Frame.Visible = false
		Frame.Parent = ScreenGui
		local Frame1 = Instance.new("Frame")
		Frame1.Parent = Frame
		local BindableEvent1 = Instance.new("BindableEvent")
		BindableEvent = BindableEvent1
		local Flag = false
		local HoldThenCap = CreateMeasureBeforeShowModule({
			name = "hold then cap",
			ready = function()
				-- upvalues: Flag (ref)
				return Flag
			end
		})
		HoldThenCap.attach(Frame)
		local Count = 0
		StepFramesModule(30, "a hold that waits has no cap", {
			step = function()
				-- upvalues: Count (ref), Frame1 (copy), BindableEvent1 (copy)
				Count += 1
				Frame1.Size = UDim2.fromOffset(10, Count + 100)
				BindableEvent1:Fire()
				task.wait()
			end
		})
		ExpectFunction(HoldThenCap.isShown(false)).toBe(false)
		ExpectFunction(#reportErrorCalls(FakeRuntimeHostsModuleResultResult)).toBe(0)
		Flag = true
		Count = 0
		StepFramesModule(11, "released frames count toward the cap", {
			step = function()
				-- upvalues: Count (ref), Frame1 (copy), BindableEvent1 (copy)
				Count += 1
				Frame1.Size = UDim2.fromOffset(10, Count + 200)
				BindableEvent1:Fire()
				task.wait()
			end
		})
		ExpectFunction(HoldThenCap.isShown(false)).toBe(false)
		Frame1.Size = UDim2.fromOffset(10, 300)
		BindableEvent1:Fire()
		task.wait()
		ExpectFunction(HoldThenCap.isShown(false)).toBe(true)
		local ReportErrorCallsResult = reportErrorCalls(FakeRuntimeHostsModuleResultResult)
		ExpectFunction(#ReportErrorCallsResult).toBe(1)
		ExpectFunction(ReportErrorCallsResult[1].arguments[1]).toContain("did not settle")
		ExpectFunction(ReportErrorCallsResult[1].arguments[2]).toEqual({ name = "hold then cap" })
		ExpectFunction(#FakeRuntimeHostsModuleResultResult.takeReportedErrors()).toBe(1)
		HoldThenCap.dispose()
		ScreenGui:Destroy()
	end)
	ItFunction("counts the frame limit from the last release when the hold holds again", function()
		-- upvalues: FakeRuntimeHostsModuleResult (copy), BindableEvent (upval), CreateMeasureBeforeShowModule (upval), StepFramesModule (upval), ExpectFunction (upval), reportErrorCalls (copy)
		local FakeRuntimeHostsModuleResultResult = FakeRuntimeHostsModuleResult()
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = game:GetService("CoreGui")
		local Frame = Instance.new("Frame")
		Frame.Visible = false
		Frame.Parent = ScreenGui
		local Frame1 = Instance.new("Frame")
		Frame1.Parent = Frame
		local BindableEvent1 = Instance.new("BindableEvent")
		BindableEvent = BindableEvent1
		local Flag = true
		local HoldAgain = CreateMeasureBeforeShowModule({
			name = "hold again",
			ready = function()
				-- upvalues: Flag (ref)
				return Flag
			end
		})
		HoldAgain.attach(Frame)
		local YOffset = 100
		
		local function _(p2)
			-- upvalues: StepFramesModule (upval), YOffset (ref), Frame1 (copy), BindableEvent1 (copy)
			StepFramesModule(p2, "frames with a changing size", {
				step = function()
					-- upvalues: YOffset (upval), Frame1 (upval), BindableEvent1 (upval)
					YOffset += 1
					Frame1.Size = UDim2.fromOffset(10, YOffset)
					BindableEvent1:Fire()
					task.wait()
				end
			})
		end
		
		StepFramesModule(8, "frames with a changing size", {
			step = function()
				-- upvalues: YOffset (ref), Frame1 (copy), BindableEvent1 (copy)
				YOffset += 1
				Frame1.Size = UDim2.fromOffset(10, YOffset)
				BindableEvent1:Fire()
				task.wait()
			end
		})
		Flag = false
		StepFramesModule(3, "frames with a changing size", {
			step = function()
				-- upvalues: YOffset (ref), Frame1 (copy), BindableEvent1 (copy)
				YOffset += 1
				Frame1.Size = UDim2.fromOffset(10, YOffset)
				BindableEvent1:Fire()
				task.wait()
			end
		})
		Flag = true
		StepFramesModule(11, "frames with a changing size", {
			step = function()
				-- upvalues: YOffset (ref), Frame1 (copy), BindableEvent1 (copy)
				YOffset += 1
				Frame1.Size = UDim2.fromOffset(10, YOffset)
				BindableEvent1:Fire()
				task.wait()
			end
		})
		ExpectFunction(HoldAgain.isShown(false)).toBe(false)
		ExpectFunction(#reportErrorCalls(FakeRuntimeHostsModuleResultResult)).toBe(0)
		StepFramesModule(1, "frames with a changing size", {
			step = function()
				-- upvalues: YOffset (ref), Frame1 (copy), BindableEvent1 (copy)
				YOffset += 1
				Frame1.Size = UDim2.fromOffset(10, YOffset)
				BindableEvent1:Fire()
				task.wait()
			end
		})
		ExpectFunction(HoldAgain.isShown(false)).toBe(true)
		ExpectFunction(#reportErrorCalls(FakeRuntimeHostsModuleResultResult)).toBe(1)
		ExpectFunction(#FakeRuntimeHostsModuleResultResult.takeReportedErrors()).toBe(1)
		HoldAgain.dispose()
		ScreenGui:Destroy()
	end)
	ItFunction("past the frame limit, names the node whose size changed on the last frame", function()
		-- upvalues: BindableEvent (upval), CreateMeasureBeforeShowModule (upval), StepFramesModule (upval), ExpectFunction (upval)
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = game:GetService("CoreGui")
		local Page = Instance.new("Frame")
		Page.Name = "Page"
		Page.Visible = false
		Page.Parent = ScreenGui
		local Growing = Instance.new("Frame")
		Growing.Name = "Growing"
		Growing.Parent = Page
		local BindableEvent1 = Instance.new("BindableEvent")
		BindableEvent = BindableEvent1
		local List = {}
		local PageGrowing = CreateMeasureBeforeShowModule({
			name = "page Growing",
			report = function(p2)
				-- upvalues: List (copy)
				table.insert(List, p2)
			end
		})
		PageGrowing.attach(Page)
		local Count = 0
		StepFramesModule(16, "a node that changes size every frame", {
			step = function()
				-- upvalues: Count (ref), Growing (copy), BindableEvent1 (copy)
				Count += 1
				Growing.Size = UDim2.fromOffset(10, Count + 100)
				BindableEvent1:Fire()
				task.wait()
			end
		})
		ExpectFunction(#List).toBe(1)
		ExpectFunction(List[1]).toContain(`{Growing:GetFullName()} AbsoluteSize.Y`)
		ExpectFunction(string.match(List[1], "AbsoluteSize%.Y 1%d%d %-> 1%d%d")).toBeTruthy()
		PageGrowing.dispose()
		ScreenGui:Destroy()
	end)
	ItFunction("sends the frames a page waited and, past the frame limit, the cap hit, by its route", function()
		-- upvalues: FakeRuntimeHostsModuleResult (copy), BindableEvent (upval), CreateMeasureBeforeShowModule (upval), StepFramesModule (upval), ShellErrorTelemetryModule (upval), ExpectFunction (upval), LayoutTelemetryModule (upval)
		local FakeRuntimeHostsModuleResultResult = FakeRuntimeHostsModuleResult()
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = game:GetService("CoreGui")
		local Frame = Instance.new("Frame")
		Frame.Visible = false
		Frame.Parent = ScreenGui
		local BindableEvent1 = Instance.new("BindableEvent")
		BindableEvent = BindableEvent1
		local PageCharts = CreateMeasureBeforeShowModule({ name = "page Charts", route = "Charts" })
		local Frame1 = Instance.new("Frame")
		Frame1.Parent = Frame
		PageCharts.attach(Frame)
		local Count = 0
		StepFramesModule(16, "a page that waits past the frame limit", {
			step = function()
				-- upvalues: Count (ref), Frame1 (copy), BindableEvent1 (copy)
				Count += 1
				Frame1.Size = UDim2.fromOffset(10, Count + 100)
				BindableEvent1:Fire()
				task.wait()
			end
		})
		local List = {}
		
		for _, value in FakeRuntimeHostsModuleResultResult.recorded.telemetry do
			if value.config.eventName ~= ShellErrorTelemetryModule.eventNames.LuaAppShell_Error then
				table.insert(List, {
					value.method,
					value.config.eventName,
					value.data.customFields,
					value.value
				})
			end
		end
		ExpectFunction(List).toEqual({
			{
				"LogStat",
				LayoutTelemetryModule.eventNames.LuaAppLayout_MeasureFrames,
				{ route = "Charts" },
				12
			},
			{
				"LogCounter",
				LayoutTelemetryModule.eventNames.LuaAppLayout_MeasureCapExceeded,
				{ route = "Charts" }
			}
		})
		ExpectFunction(#FakeRuntimeHostsModuleResultResult.takeReportedErrors()).toBe(1)
		PageCharts.dispose()
		ScreenGui:Destroy()
	end)
	
	local function mountWindow(Rows)
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = game:GetService("CoreGui")
		local Frame = Instance.new("Frame")
		Frame.Size = UDim2.fromOffset(300, 400)
		Frame.Visible = false
		Frame.Parent = ScreenGui
		local ScrollFrame = Instance.new("ScrollingFrame")
		ScrollFrame.Size = UDim2.fromScale(1, 1)
		ScrollFrame.CanvasSize = UDim2.new()
		ScrollFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
		Instance.new("UIListLayout").Parent = ScrollFrame
		
		for i = 1, Rows do
			local Frame1 = Instance.new("Frame")
			Frame1.Name = `Row{i}`
			Frame1.Size = UDim2.new(1, 0, 0, 40)
			Frame1.Parent = ScrollFrame
		end
		ScrollFrame.Parent = Frame
		
		return ScreenGui, Frame, ScrollFrame
	end
	
	local function settle(Extent, BindableEvent)
		local Count = 0
		while not Extent.isShown(false) and Count < 10 do
			BindableEvent:Fire()
			task.wait()
			Count += 1
		end
	end
	
	ItFunction("fit: the window is min(canvas content, maxHeight), set before the content is shown", function()
		-- upvalues: mountWindow (copy), BindableEvent (upval), CreateMeasureBeforeShowModule (upval), settle (copy), ExpectFunction (upval)
		for _, value in {
			{ rows = 2, expected = 80 },
			{ rows = 5, expected = 100 }
		} do
			local MountWindowResult, MountWindowResult2, MountWindowResult3 = mountWindow(value.rows)
			local BindableEvent1 = Instance.new("BindableEvent")
			BindableEvent = BindableEvent1
			local Fit = CreateMeasureBeforeShowModule({
				name = "fit",
				fit = {
					maxHeight = function(_): number
						return 100
					end
				}
			})
			Fit.attachCanvas(MountWindowResult3)
			Fit.attach(MountWindowResult2)
			settle(Fit, BindableEvent1)
			ExpectFunction(Fit.isShown(false)).toBe(true)
			ExpectFunction(Fit.windowHeight(false)).toBe(value.expected)
			Fit.dispose()
			MountWindowResult:Destroy()
		end
	end)
	ItFunction("fit: the window stays fixed once shown (visible content is never re-laid out)", function()
		-- upvalues: mountWindow (copy), BindableEvent (upval), CreateMeasureBeforeShowModule (upval), settle (copy), ExpectFunction (upval)
		local MountWindowResult, MountWindowResult2, MountWindowResult3 = mountWindow(1)
		local BindableEvent1 = Instance.new("BindableEvent")
		BindableEvent = BindableEvent1
		local FitFixed = CreateMeasureBeforeShowModule({
			name = "fit-fixed",
			fit = {
				maxHeight = function(_): number
					return 100
				end
			}
		})
		FitFixed.attachCanvas(MountWindowResult3)
		FitFixed.attach(MountWindowResult2)
		settle(FitFixed, BindableEvent1)
		ExpectFunction(FitFixed.windowHeight(false)).toBe(40)
		local Frame = Instance.new("Frame")
		Frame.Size = UDim2.new(1, 0, 0, 40)
		Frame.Parent = MountWindowResult3
		BindableEvent1:Fire()
		task.wait()
		ExpectFunction(FitFixed.windowHeight(false)).toBe(40)
		FitFixed.dispose()
		MountWindowResult:Destroy()
	end)
	ItFunction("extent: its height is read while hidden, settles with the root, and stays fixed once shown", function()
		-- upvalues: mountWindow (copy), BindableEvent (upval), CreateMeasureBeforeShowModule (upval), settle (copy), ExpectFunction (upval)
		local MountWindowResult, MountWindowResult2 = mountWindow(1)
		local Frame = Instance.new("Frame")
		Frame.Size = UDim2.fromOffset(100, 25)
		Frame.Parent = MountWindowResult
		local Flag = false
		Frame:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
			-- upvalues: Flag (ref), Frame (copy)
			if not Flag then
				Flag = true
				Frame.Size = UDim2.fromOffset(100, 27)
			end
		end)
		local BindableEvent1 = Instance.new("BindableEvent")
		BindableEvent = BindableEvent1
		local Extent = CreateMeasureBeforeShowModule({ name = "extent" })
		Extent.attachExtent(Frame)
		Extent.attach(MountWindowResult2)
		settle(Extent, BindableEvent1)
		ExpectFunction(Extent.isShown(false)).toBe(true)
		ExpectFunction(Extent.extentHeight(false)).toBe(27)
		Frame.Size = UDim2.fromOffset(100, 40)
		BindableEvent1:Fire()
		task.wait()
		ExpectFunction(Extent.extentHeight(false)).toBe(27)
		Extent.dispose()
		MountWindowResult:Destroy()
	end)
	
	local function _(p2, Signal)
		p2.extentMotion(true)
		Signal:Fire()
		task.wait()
		p2.extentMotion(false)
	end
	
	local function mountScrollingExtent(Parent)
		local Frame = Instance.new("Frame")
		Frame.Size = UDim2.fromOffset(100, 80)
		Frame.Parent = Parent
		local ScrollFrame = Instance.new("ScrollingFrame")
		ScrollFrame.Position = UDim2.fromOffset(0, 30)
		ScrollFrame.Size = UDim2.fromOffset(100, 50)
		ScrollFrame.CanvasSize = UDim2.new()
		ScrollFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
		ScrollFrame.Parent = Frame
		local Canvas = Instance.new("Frame")
		Canvas.Size = UDim2.fromOffset(100, 50)
		Canvas.Name = "Canvas"
		Canvas.Parent = ScrollFrame
		
		return Frame, Canvas, ScrollFrame
	end
	
	ItFunction("extent: without followsSizeAfterRest its height stays fixed after rest", function()
		-- upvalues: mountWindow (copy), mountScrollingExtent (copy), BindableEvent (upval), CreateMeasureBeforeShowModule (upval), settle (copy), ExpectFunction (upval)
		local MountWindowResult, MountWindowResult2 = mountWindow(1)
		local MountScrollingExtentResult, MountScrollingExtentResult2 = mountScrollingExtent(MountWindowResult)
		local BindableEvent1 = Instance.new("BindableEvent")
		BindableEvent = BindableEvent1
		local ExtentPlain = CreateMeasureBeforeShowModule({ name = "extent plain" })
		ExtentPlain.attachExtent(MountScrollingExtentResult)
		ExtentPlain.attach(MountWindowResult2)
		settle(ExtentPlain, BindableEvent1)
		ExtentPlain.extentMotion(true)
		BindableEvent1:Fire()
		task.wait()
		ExtentPlain.extentMotion(false)
		MountScrollingExtentResult2.Size = UDim2.fromOffset(100, 200)
		task.wait()
		ExpectFunction(ExtentPlain.extentHeight(false)).toBe(80)
		ExtentPlain.dispose()
		MountWindowResult:Destroy()
	end)
	ItFunction("extent: with followsSizeAfterRest the content's change after rest republishes it, and dispose stops it", function()
		-- upvalues: mountWindow (copy), mountScrollingExtent (copy), BindableEvent (upval), CreateMeasureBeforeShowModule (upval), settle (copy), ExpectFunction (upval)
		local MountWindowResult, MountWindowResult2 = mountWindow(1)
		local MountScrollingExtentResult, MountScrollingExtentResult2 = mountScrollingExtent(MountWindowResult)
		local BindableEvent1 = Instance.new("BindableEvent")
		BindableEvent = BindableEvent1
		local ExtentFollows = CreateMeasureBeforeShowModule({ name = "extent follows", followsSizeAfterRest = true })
		ExtentFollows.attachExtent(MountScrollingExtentResult)
		ExtentFollows.attach(MountWindowResult2)
		settle(ExtentFollows, BindableEvent1)
		ExpectFunction(ExtentFollows.extentHeight(false)).toBe(80)
		ExtentFollows.extentMotion(true)
		MountScrollingExtentResult2.Size = UDim2.fromOffset(100, 120)
		task.wait()
		ExpectFunction(ExtentFollows.extentHeight(false)).toBe(80)
		BindableEvent1:Fire()
		task.wait()
		ExpectFunction(ExtentFollows.extentHeight(false)).toBe(150)
		ExtentFollows.extentMotion(false)
		MountScrollingExtentResult.Size = UDim2.fromOffset(100, 300)
		task.wait()
		ExpectFunction(ExtentFollows.extentHeight(false)).toBe(150)
		MountScrollingExtentResult2.Size = UDim2.fromOffset(100, 200)
		task.wait()
		ExpectFunction(ExtentFollows.extentHeight(false)).toBe(230)
		ExtentFollows.extentMotion(true)
		MountScrollingExtentResult2.Size = UDim2.fromOffset(100, 220)
		BindableEvent1:Fire()
		task.wait()
		ExpectFunction(ExtentFollows.extentHeight(false)).toBe(250)
		ExtentFollows.extentMotion(false)
		MountScrollingExtentResult2.Size = UDim2.fromOffset(100, 240)
		task.wait()
		ExpectFunction(ExtentFollows.extentHeight(false)).toBe(270)
		ExtentFollows.dispose()
		MountScrollingExtentResult2.Size = UDim2.fromOffset(100, 400)
		task.wait()
		ExpectFunction(ExtentFollows.extentHeight(false)).toBe(270)
		MountWindowResult:Destroy()
	end)
	ItFunction("extent: a scroller taller than its content reads the content's height, and follows content that shrinks", function()
		-- upvalues: mountWindow (copy), mountScrollingExtent (copy), BindableEvent (upval), CreateMeasureBeforeShowModule (upval), settle (copy), ExpectFunction (upval)
		local MountWindowResult, MountWindowResult2 = mountWindow(1)
		local MountScrollingExtentResult, MountScrollingExtentResult2, MountScrollingExtentResult3 = mountScrollingExtent(MountWindowResult)
		MountScrollingExtentResult.Size = UDim2.fromOffset(100, 200)
		MountScrollingExtentResult3.Size = UDim2.fromOffset(100, 170)
		MountScrollingExtentResult2.Size = UDim2.fromOffset(100, 120)
		local BindableEvent1 = Instance.new("BindableEvent")
		BindableEvent = BindableEvent1
		local ExtentShortContent = CreateMeasureBeforeShowModule({
			name = "extent short content",
			followsSizeAfterRest = true
		})
		ExtentShortContent.attachExtent(MountScrollingExtentResult)
		ExtentShortContent.attach(MountWindowResult2)
		settle(ExtentShortContent, BindableEvent1)
		ExpectFunction(ExtentShortContent.extentHeight(false)).toBe(150)
		ExtentShortContent.extentMotion(true)
		BindableEvent1:Fire()
		task.wait()
		ExtentShortContent.extentMotion(false)
		MountScrollingExtentResult2.Size = UDim2.fromOffset(100, 60)
		task.wait()
		ExpectFunction(ExtentShortContent.extentHeight(false)).toBe(90)
		ExtentShortContent.dispose()
		MountWindowResult:Destroy()
	end)
	
	local function attachUnlaidExtent(ExtentUnlaidRetake, Parent)
		-- upvalues: mountScrollingExtent (copy)
		local MountScrollingExtentResult, MountScrollingExtentResult2, MountScrollingExtentResult3 = mountScrollingExtent(Parent)
		MountScrollingExtentResult.Size = UDim2.fromOffset(100, 48)
		MountScrollingExtentResult3.Size = UDim2.fromOffset(0, 0)
		MountScrollingExtentResult2.Size = UDim2.fromOffset(0, 0)
		task.wait()
		ExtentUnlaidRetake.attachExtent(MountScrollingExtentResult)
		
		return MountScrollingExtentResult, MountScrollingExtentResult2, MountScrollingExtentResult3
	end
	
	ItFunction("extent: attached once shown, the follow publishes nothing while its scroller is unlaid (0 wide)", function()
		-- upvalues: mountWindow (copy), mountScrollingExtent (copy), BindableEvent (upval), CreateMeasureBeforeShowModule (upval), settle (copy), ExpectFunction (upval), attachUnlaidExtent (copy)
		local MountWindowResult, MountWindowResult2 = mountWindow(1)
		local MountScrollingExtentResult = mountScrollingExtent(MountWindowResult)
		local BindableEvent1 = Instance.new("BindableEvent")
		BindableEvent = BindableEvent1
		local ExtentUnlaidSkip = CreateMeasureBeforeShowModule({ name = "extent unlaid skip", followsSizeAfterRest = true })
		ExtentUnlaidSkip.attachExtent(MountScrollingExtentResult)
		ExtentUnlaidSkip.attach(MountWindowResult2)
		settle(ExtentUnlaidSkip, BindableEvent1)
		ExtentUnlaidSkip.extentMotion(true)
		BindableEvent1:Fire()
		task.wait()
		ExtentUnlaidSkip.extentMotion(false)
		ExpectFunction(ExtentUnlaidSkip.extentHeight(false)).toBe(80)
		local _, AttachUnlaidExtentResult2 = attachUnlaidExtent(ExtentUnlaidSkip, MountWindowResult)
		AttachUnlaidExtentResult2.Size = UDim2.fromOffset(0, 10)
		task.wait()
		ExpectFunction(ExtentUnlaidSkip.extentHeight(false)).toBe(80)
		ExtentUnlaidSkip.dispose()
		MountWindowResult:Destroy()
	end)
	ItFunction("extent: attached once shown before layout, the height above the scroller is taken at its first laid-out read", function()
		-- upvalues: mountWindow (copy), mountScrollingExtent (copy), BindableEvent (upval), CreateMeasureBeforeShowModule (upval), settle (copy), attachUnlaidExtent (copy), ExpectFunction (upval)
		local MountWindowResult, MountWindowResult2 = mountWindow(1)
		local MountScrollingExtentResult = mountScrollingExtent(MountWindowResult)
		local BindableEvent1 = Instance.new("BindableEvent")
		BindableEvent = BindableEvent1
		local ExtentUnlaidRetake = CreateMeasureBeforeShowModule({
			name = "extent unlaid retake",
			followsSizeAfterRest = true
		})
		ExtentUnlaidRetake.attachExtent(MountScrollingExtentResult)
		ExtentUnlaidRetake.attach(MountWindowResult2)
		settle(ExtentUnlaidRetake, BindableEvent1)
		ExtentUnlaidRetake.extentMotion(true)
		BindableEvent1:Fire()
		task.wait()
		ExtentUnlaidRetake.extentMotion(false)
		local AttachUnlaidExtentResult, AttachUnlaidExtentResult2, AttachUnlaidExtentResult3 = attachUnlaidExtent(ExtentUnlaidRetake, MountWindowResult)
		AttachUnlaidExtentResult.Size = UDim2.fromOffset(100, 80)
		AttachUnlaidExtentResult3.Size = UDim2.fromOffset(100, 50)
		AttachUnlaidExtentResult2.Size = UDim2.fromOffset(100, 120)
		task.wait()
		ExpectFunction(ExtentUnlaidRetake.extentHeight(false)).toBe(150)
		ExtentUnlaidRetake.dispose()
		MountWindowResult:Destroy()
	end)
	ItFunction("extent: a scroller without a Canvas frame reads its canvas height and reports once", function()
		-- upvalues: mountWindow (copy), mountScrollingExtent (copy), BindableEvent (upval), CreateMeasureBeforeShowModule (upval), settle (copy), ExpectFunction (upval)
		local MountWindowResult, MountWindowResult2 = mountWindow(1)
		local MountScrollingExtentResult, Other = mountScrollingExtent(MountWindowResult)
		Other.Name = "Other"
		local BindableEvent1 = Instance.new("BindableEvent")
		BindableEvent = BindableEvent1
		local List = {}
		local ExtentNoCanvasFrame = CreateMeasureBeforeShowModule({
			name = "extent no canvas frame",
			followsSizeAfterRest = true,
			report = function(p2)
				-- upvalues: List (copy)
				table.insert(List, p2)
			end
		})
		ExtentNoCanvasFrame.attachExtent(MountScrollingExtentResult)
		ExtentNoCanvasFrame.attach(MountWindowResult2)
		settle(ExtentNoCanvasFrame, BindableEvent1)
		ExpectFunction(ExtentNoCanvasFrame.extentHeight(false)).toBe(80)
		ExpectFunction(#List).toBe(1)
		ExtentNoCanvasFrame.extentMotion(true)
		BindableEvent1:Fire()
		task.wait()
		ExtentNoCanvasFrame.extentMotion(false)
		Other.Size = UDim2.fromOffset(100, 120)
		task.wait()
		ExpectFunction(ExtentNoCanvasFrame.extentHeight(false)).toBe(150)
		ExpectFunction(#List).toBe(1)
		ExtentNoCanvasFrame.dispose()
		MountWindowResult:Destroy()
	end)
	
	local function countedExtent()
		local config = { connects = 0, live = 0 }
		local config1 = {
			AbsoluteSize = Vector2.new(100, 50),
			AbsoluteCanvasSize = Vector2.new(100, 50),
			FindFirstChild = function(_, _)
				return nil
			end,
			GetPropertyChangedSignal = function(_, _)
				-- upvalues: config (copy)
				return {
					Connect = function(_, _)
						-- upvalues: config (upval)
						local config1 = config
						config1.connects += 1
						local config2 = config
						config2.live += 1
						local Flag = true
						
						return {
							Disconnect = function()
								-- upvalues: Flag (ref), config (upval)
								if Flag then
									Flag = false
									config.live -= 1
								end
							end
						}
					end
				}
			end
		}
		
		return {
			AbsoluteSize = Vector2.new(100, 80),
			FindFirstChildWhichIsA = function(_, _, _)
				-- upvalues: config1 (copy)
				return config1
			end
		}, config
	end
	
	ItFunction("extent: without followsSizeAfterRest no connection is made, and height stays fixed after rest", function()
		-- upvalues: mountWindow (copy), countedExtent (copy), BindableEvent (upval), CreateMeasureBeforeShowModule (upval), settle (copy), ExpectFunction (upval)
		local MountWindowResult, MountWindowResult2 = mountWindow(1)
		local CountedExtentResult, CountedExtentResult2 = countedExtent()
		local BindableEvent1 = Instance.new("BindableEvent")
		BindableEvent = BindableEvent1
		local ExtentNoConnection = CreateMeasureBeforeShowModule({
			name = "extent no connection",
			report = function() end
		})
		ExtentNoConnection.attachExtent(CountedExtentResult)
		ExtentNoConnection.attach(MountWindowResult2)
		settle(ExtentNoConnection, BindableEvent1)
		ExtentNoConnection.extentMotion(true)
		BindableEvent1:Fire()
		task.wait()
		ExtentNoConnection.extentMotion(false)
		ExpectFunction(CountedExtentResult2.connects).toBe(0)
		ExpectFunction(ExtentNoConnection.extentHeight(false)).toBe(80)
		ExtentNoConnection.dispose()
		MountWindowResult:Destroy()
	end)
	ItFunction("extent: an extent attached after show follows its own scroller and releases the old one", function()
		-- upvalues: mountWindow (copy), mountScrollingExtent (copy), BindableEvent (upval), CreateMeasureBeforeShowModule (upval), settle (copy), ExpectFunction (upval)
		local MountWindowResult, MountWindowResult2 = mountWindow(1)
		local MountScrollingExtentResult, MountScrollingExtentResult2 = mountScrollingExtent(MountWindowResult)
		local MountScrollingExtentResult1, MountScrollingExtentResult2_1 = mountScrollingExtent(MountWindowResult)
		local BindableEvent1 = Instance.new("BindableEvent")
		BindableEvent = BindableEvent1
		local ExtentRemount = CreateMeasureBeforeShowModule({ name = "extent remount", followsSizeAfterRest = true })
		ExtentRemount.attachExtent(MountScrollingExtentResult)
		ExtentRemount.attach(MountWindowResult2)
		settle(ExtentRemount, BindableEvent1)
		ExtentRemount.extentMotion(true)
		BindableEvent1:Fire()
		task.wait()
		ExtentRemount.extentMotion(false)
		ExpectFunction(ExtentRemount.extentHeight(false)).toBe(80)
		ExtentRemount.attachExtent(MountScrollingExtentResult1)
		MountScrollingExtentResult2.Size = UDim2.fromOffset(100, 200)
		task.wait()
		ExpectFunction(ExtentRemount.extentHeight(false)).toBe(80)
		MountScrollingExtentResult2_1.Size = UDim2.fromOffset(100, 120)
		task.wait()
		ExpectFunction(ExtentRemount.extentHeight(false)).toBe(150)
		ExtentRemount.dispose()
		MountWindowResult:Destroy()
	end)
	ItFunction("extent: a content change between the show and the open spring's rest is read at that rest", function()
		-- upvalues: mountWindow (copy), mountScrollingExtent (copy), BindableEvent (upval), CreateMeasureBeforeShowModule (upval), settle (copy), ExpectFunction (upval)
		local MountWindowResult, MountWindowResult2 = mountWindow(1)
		local MountScrollingExtentResult, MountScrollingExtentResult2 = mountScrollingExtent(MountWindowResult)
		local BindableEvent1 = Instance.new("BindableEvent")
		BindableEvent = BindableEvent1
		local ExtentCatchUp = CreateMeasureBeforeShowModule({ name = "extent catch-up", followsSizeAfterRest = true })
		ExtentCatchUp.attachExtent(MountScrollingExtentResult)
		ExtentCatchUp.attach(MountWindowResult2)
		ExtentCatchUp.extentMotion(true)
		ExtentCatchUp.extentMotion(false)
		settle(ExtentCatchUp, BindableEvent1)
		ExpectFunction(ExtentCatchUp.isShown(false)).toBe(true)
		ExtentCatchUp.extentMotion(true)
		MountScrollingExtentResult2.Size = UDim2.fromOffset(100, 120)
		task.wait()
		ExtentCatchUp.extentMotion(false)
		ExpectFunction(ExtentCatchUp.extentHeight(false)).toBe(150)
		ExtentCatchUp.dispose()
		MountWindowResult:Destroy()
	end)
	ItFunction("extent: a rest reported after dispose follows nothing", function()
		-- upvalues: mountWindow (copy), mountScrollingExtent (copy), BindableEvent (upval), CreateMeasureBeforeShowModule (upval), settle (copy), ExpectFunction (upval)
		local MountWindowResult, MountWindowResult2 = mountWindow(1)
		local MountScrollingExtentResult, MountScrollingExtentResult2 = mountScrollingExtent(MountWindowResult)
		local BindableEvent1 = Instance.new("BindableEvent")
		BindableEvent = BindableEvent1
		local ExtentDisposed = CreateMeasureBeforeShowModule({ name = "extent disposed", followsSizeAfterRest = true })
		ExtentDisposed.attachExtent(MountScrollingExtentResult)
		ExtentDisposed.attach(MountWindowResult2)
		settle(ExtentDisposed, BindableEvent1)
		ExtentDisposed.extentMotion(true)
		ExtentDisposed.dispose()
		ExtentDisposed.extentMotion(false)
		MountScrollingExtentResult2.Size = UDim2.fromOffset(100, 200)
		task.wait()
		ExpectFunction(ExtentDisposed.extentHeight(false)).toBe(80)
		MountWindowResult:Destroy()
	end)
	ItFunction("fit of root: the window gets maxHeight less the rest of the root, read by the step", function()
		-- upvalues: BindableEvent (upval), CreateMeasureBeforeShowModule (upval), SignalsModule (upval), settle (copy), ExpectFunction (upval)
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Parent = game:GetService("CoreGui")
		local Frame = Instance.new("Frame")
		Frame.Size = UDim2.fromOffset(300, 0)
		Frame.AutomaticSize = Enum.AutomaticSize.Y
		Frame.Visible = false
		Frame.Parent = ScreenGui
		local ListLayout = Instance.new("UIListLayout")
		ListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		ListLayout.Parent = Frame
		local Frame1 = Instance.new("Frame")
		Frame1.Size = UDim2.new(1, 0, 0, 30)
		Frame1.LayoutOrder = 1
		Frame1.Parent = Frame
		local ScrollFrame = Instance.new("ScrollingFrame")
		ScrollFrame.Size = UDim2.new(1, 0, 0, 0)
		ScrollFrame.CanvasSize = UDim2.new()
		ScrollFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
		ScrollFrame.LayoutOrder = 2
		ScrollFrame.Parent = Frame
		Instance.new("UIListLayout").Parent = ScrollFrame
		
		for _ = 1, 5 do
			local Frame2 = Instance.new("Frame")
			Frame2.Size = UDim2.new(1, 0, 0, 40)
			Frame2.Parent = ScrollFrame
		end
		local Frame3 = Instance.new("Frame")
		Frame3.Size = UDim2.new(1, 0, 0, 20)
		Frame3.LayoutOrder = 3
		Frame3.Parent = Frame
		local BindableEvent1 = Instance.new("BindableEvent")
		BindableEvent = BindableEvent1
		local FitRoot = CreateMeasureBeforeShowModule({
			name = "fit-root",
			fit = {
				of = "root",
				maxHeight = function(_): number
					return 150
				end
			}
		})
		local Effect: () -> () = SignalsModule.createEffect(function(p2)
			-- upvalues: ScrollFrame (copy), FitRoot (copy)
			ScrollFrame.Size = UDim2.new(1, 0, 0, FitRoot.windowHeight(p2) or 0)
		end)
		FitRoot.attachCanvas(ScrollFrame)
		FitRoot.attach(Frame)
		settle(FitRoot, BindableEvent1)
		ExpectFunction(FitRoot.isShown(false)).toBe(true)
		ExpectFunction(FitRoot.windowHeight(false)).toBe(100)
		Effect()
		FitRoot.dispose()
		ScreenGui:Destroy()
	end)
	ItFunction("anchor: a move while hidden holds the show a frame, at the final rect; once shown the step follows it", function()
		-- upvalues: SignalsModule (upval), BindableEvent (upval), CreateMeasureBeforeShowModule (upval), ExpectFunction (upval)
		local function run(p2)
			-- upvalues: SignalsModule (upval), BindableEvent (upval), CreateMeasureBeforeShowModule (upval)
			local ScreenGui = Instance.new("ScreenGui")
			ScreenGui.Parent = game:GetService("CoreGui")
			local Frame = Instance.new("Frame")
			Frame.Size = UDim2.fromOffset(200, 100)
			Frame.Visible = false
			Frame.Parent = ScreenGui
			local Frame1 = Instance.new("Frame")
			Frame1.Position = UDim2.fromOffset(10, 30)
			Frame1.Size = UDim2.fromOffset(100, 20)
			Frame1.Parent = ScreenGui
			local Signal, Signal2 = SignalsModule.createSignal(Frame1)
			local BindableEvent1 = Instance.new("BindableEvent")
			BindableEvent = BindableEvent1
			local Anchor = CreateMeasureBeforeShowModule({ name = "anchor", anchor = Signal })
			local AnchorRectResult = nil
			local Effect: () -> () = SignalsModule.createEffect(function(p3)
				-- upvalues: Anchor (copy), AnchorRectResult (ref)
				if Anchor.isShown(p3) and AnchorRectResult == nil then
					AnchorRectResult = Anchor.anchorRect(false)
				end
			end)
			Anchor.attach(Frame)
			local Frames = 0
			while not Anchor.isShown(false) and Frames < 10 do
				BindableEvent1:Fire()
				
				if p2 and Frames == 0 then
					Frame1.Position = UDim2.fromOffset(40, 30)
				end
				task.wait()
				Frames += 1
			end
			Effect()
			
			return {
				frames = Frames,
				atShow = AnchorRectResult,
				field = Frame1,
				step = Anchor,
				gui = ScreenGui,
				setAnchor = Signal2
			}
		end
		
		local RunResult = run(false)
		ExpectFunction(RunResult.atShow).toEqual({ x = 10, y = 30, width = 100, height = 20 })
		RunResult.step.dispose()
		RunResult.gui:Destroy()
		local RunResult1 = run(true)
		ExpectFunction(RunResult1.step.isShown(false)).toBe(true)
		ExpectFunction(RunResult1.frames).toBe(RunResult.frames + 1)
		ExpectFunction(RunResult1.atShow).toEqual({ x = 40, y = 30, width = 100, height = 20 })
		RunResult1.field.Position = UDim2.fromOffset(70, 30)
		RunResult1.field.Size = UDim2.fromOffset(120, 20)
		task.wait()
		ExpectFunction(RunResult1.step.anchorRect(false)).toEqual({ x = 70, y = 30, width = 120, height = 20 })
		ExpectFunction(RunResult1.step.isShown(false)).toBe(true)
		RunResult1.setAnchor(nil)
		ExpectFunction(RunResult1.step.anchorRect(false)).toBeNil()
		RunResult1.step.dispose()
		RunResult1.gui:Destroy()
	end)
end)