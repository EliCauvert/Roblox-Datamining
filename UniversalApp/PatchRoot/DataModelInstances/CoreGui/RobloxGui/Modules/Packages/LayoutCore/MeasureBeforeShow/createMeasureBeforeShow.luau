local Parent = script:FindFirstAncestor("LayoutCore").Parent
local BoundsModule = require(Parent.Geometry.Bounds)
local LayoutTelemetryModule = require(script.Parent.Parent.Generated.LayoutTelemetry)
local LayoutCoreErrorsModule = require(script.Parent.Parent.Generated.LayoutCoreErrors)
local SignalsModule = require(Parent.Signals)
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)
local MaxFramesModule = require(script.Parent.maxFrames)
local LayoutCore = require(Parent.Host.createLogger)("LayoutCore")

local function _(Frame: Frame)
	-- upvalues: BoundsModule (copy)
	return BoundsModule.fromPositionSize(Frame.AbsolutePosition, Frame.AbsoluteSize)
end

local _ = function(Frame: Frame, Enabled)
	-- upvalues: BoundsModule (copy)
	return Enabled == nil or Enabled ~= false and BoundsModule.intersects(Enabled, BoundsModule.fromPositionSize(Frame.AbsolutePosition, Frame.AbsoluteSize), "inclusive")
end

local _ = function(Frame: Frame, Enabled)
	-- upvalues: BoundsModule (copy)
	local FromPositionSizeResult = BoundsModule.fromPositionSize(Frame.AbsolutePosition, Frame.AbsoluteSize)
	
	return if Enabled == nil then FromPositionSizeResult else Enabled ~= false and (BoundsModule.intersect(Enabled, FromPositionSizeResult, "inclusive") or false)
end

local _ = function(List, Object, List1)
	if Object:IsA("ScrollingFrame") then
		table.insert(List, Object.AbsoluteCanvasSize.Y)
		
		if List1 ~= nil then
			table.insert(List1, { kind = "AbsoluteCanvasSize.Y", object = Object })
		end
	end
end

local function readHeights(Object, List)
	-- upvalues: BoundsModule (copy)
	local List1 = { Object.AbsoluteSize.Y }
	
	if List ~= nil then
		table.insert(List, { kind = "AbsoluteSize.Y", object = Object })
	end
	if Object:IsA("ScrollingFrame") then
		table.insert(List1, Object.AbsoluteCanvasSize.Y)
		
		if List ~= nil then
			table.insert(List, { kind = "AbsoluteCanvasSize.Y", object = Object })
		end
	end
	local function walk(Frame: Frame, Enabled)
		-- upvalues: BoundsModule (upval), List1 (copy), List (copy), walk (copy)
		local FromPositionSizeResult1 = nil
		if Frame.ClipsDescendants or Frame:IsA("ScrollingFrame") then
			local FromPositionSizeResult = BoundsModule.fromPositionSize(Frame.AbsolutePosition, Frame.AbsoluteSize)
			FromPositionSizeResult1 = if Enabled == nil then FromPositionSizeResult else Enabled ~= false and (BoundsModule.intersect(Enabled, FromPositionSizeResult, "inclusive") or false)
		else
			FromPositionSizeResult1 = Enabled
		end
		for _, child in Frame:GetChildren() do
			if child:IsA("GuiObject") and child.Visible and (FromPositionSizeResult1 == nil or FromPositionSizeResult1 ~= false and BoundsModule.intersects(FromPositionSizeResult1, BoundsModule.fromPositionSize(child.AbsolutePosition, child.AbsoluteSize), "inclusive")) then
				table.insert(List1, child.AbsoluteSize.Y)
				
				if List ~= nil then
					table.insert(List, { kind = "AbsoluteSize.Y", object = child })
				end
				if child:IsA("ScrollingFrame") then
					table.insert(List1, child.AbsoluteCanvasSize.Y)
					
					if List ~= nil then
						table.insert(List, { kind = "AbsoluteCanvasSize.Y", object = child })
					end
				end
				walk(child, FromPositionSizeResult1)
			end
		end
	end
	
	walk(Object, nil)
	
	return List1
end

local function describeUnsettled(Frame, p1, List, p2): string
	-- upvalues: readHeights (copy)
	local t = {}
	readHeights(Frame, t)
	local List1 = {}
	local Count = 0
	
	for i, value in List do
		if p1[i] ~= value then
			Count += 1
			
			if #List1 < 3 then
				local Entry = t[i]
				table.insert(List1, `{if Entry == nil then p2[i - #t] or `read {i}` else `{Entry.object:GetFullName()} {Entry.kind}`} {tostring(p1[i])} -> {value}`)
			end
		end
	end
	if #p1 ~= #List and Count == 0 then
		Count = 1
		table.insert(List1, `read count {#p1} -> {#List}`)
	end
	local List2 = {}
	
	if Count > 0 then
		table.insert(List2, `sizes changed: {table.concat(List1, "; ")}{if #List1 < Count then ` (+{Count - #List1} more)` else ""}`)
	end
	return table.concat(List2, "; ")
end

local function defaultReport(Name, p3)
	-- upvalues: LayoutCore (copy), LayoutCoreErrorsModule (copy)
	LayoutCore.warning(p3, { name = Name })
	LayoutCoreErrorsModule.report("measureBeforeShow", p3, { name = Name })
end

local function checkRoot(Name, p3, Callback: (any) -> ())
	local Parent = p3.Parent
	
	if Parent == nil then return end
	if Parent:FindFirstChildWhichIsA("UIGridStyleLayout") ~= nil or Parent:IsA("GuiObject") and Parent.AutomaticSize ~= Enum.AutomaticSize.None then
		Callback(`measure-before-show "{Name}": the root must not be a layout child (hiding it would move its siblings)`)
	end
end

return function(p3)
	-- upvalues: defaultReport (copy), SignalsModule (copy), TypedTutilsModule (copy), BoundsModule (copy), checkRoot (copy), MaxFramesModule (copy), LayoutTelemetryModule (copy), describeUnsettled (copy)
	local Report = p3.report or function(p4)
		-- upvalues: defaultReport (upval), p3 (copy)
		defaultReport(p3.name, p4)
	end
	local ReadyFunction = p3.ready
	local Signal, Signal2 = SignalsModule.createSignal(false)
	local Fit = p3.fit
	local Signal1, Signal2_1 = SignalsModule.createSignal(nil)
	local v1 = nil
	local Frame = nil
	local Signal3, Signal2_2 = SignalsModule.createSignal(nil)
	local Frame1 = nil
	local YDelta = nil
	local IsXMatch = false
	local Frame2 = nil
	local v2 = nil
	local AnchorFunction = p3.anchor
	
	local function sameAnchorRect(p4, p5)
		-- upvalues: TypedTutilsModule (upval)
		return p4 == p5 or p4 ~= nil and (p5 ~= nil and TypedTutilsModule.shallowEqual(p4, p5))
	end
	
	local Callback = nil
	local v3 = nil
	
	if AnchorFunction == nil then
		v3 = function()
			return nil
		end
		
		local function AnchorRect(_)
			return nil
		end
		
		Callback = function(_) end
	else
		local Signal4, Signal2_3 = SignalsModule.createSignal(nil, sameAnchorRect)
		local AnchorRect: (any) -> any = Signal4
		Callback = Signal2_3
		
		v3 = function()
			-- upvalues: Signal4 (copy)
			return Signal4(false)
		end
	end
	local function writeAnchorRect(Frame: Frame)
		-- upvalues: Callback (ref)
		local Config = if Frame == nil then nil else {
			x = Frame.AbsolutePosition.X,
			y = Frame.AbsolutePosition.Y,
			width = Frame.AbsoluteSize.X,
			height = Frame.AbsoluteSize.Y
		}
		Callback(Config)
		
		return Config
	end
	
	local function readWindow()
		-- upvalues: Fit (copy), v1 (ref), Frame (ref), Signal2_1 (copy)
		if Fit == nil or v1 == nil then
			return nil
		end
		local Frame1 = v1
		local UIGridStyleLayout = Frame1:FindFirstChildWhichIsA("UIGridStyleLayout")
		local Largest = 0
		
		if UIGridStyleLayout == nil then
			local Y = Frame1.AbsolutePosition.Y
			
			for _, Gui in Frame1:GetChildren() do
				if Gui:IsA("GuiObject") and Gui.Visible then
					Largest = math.max(Largest, Gui.AbsolutePosition.Y + Gui.AbsoluteSize.Y - Y)
				end
			end
		else
			Largest = UIGridStyleLayout.AbsoluteContentSize.Y
			local UIPadding = Frame1:FindFirstChildWhichIsA("UIPadding")
			
			if UIPadding ~= nil then
				Largest += UIPadding.PaddingTop.Offset + UIPadding.PaddingBottom.Offset
			end
		end
		local MaxHeightResult = Fit.maxHeight(false)
		
		if Fit.of == "root" and Frame ~= nil then
			MaxHeightResult -= Frame.AbsoluteSize.Y - Frame1.AbsoluteSize.Y
		end
		Signal2_1((math.max(0, (math.min(Largest, MaxHeightResult)))))
		
		return Largest
	end
	
	local Flag = false
	
	local function bindScroller(ScrollingFrame)
		-- upvalues: Frame2 (ref), v2 (ref), Flag (ref), Report (copy), p3 (copy)
		Frame2 = ScrollingFrame
		v2 = nil
		
		if ScrollingFrame == nil then return end
		local Canvas = ScrollingFrame:FindFirstChild("Canvas")
		
		if Canvas ~= nil and Canvas:IsA("GuiObject") then
			v2 = Canvas
			
			return
		end
		if not Flag then
			Flag = true
			Report(`measure-before-show "{p14.name}": the extent's scroller has no GuiObject child named "Canvas" (PageScroller's content frame); reading its canvas size, which a short page floors at the scroller's height`)
		end
	end
	
	local function _(ScrollFrame)
		-- upvalues: v2 (ref)
		local Frame = v2
		
		return if Frame == nil then ScrollFrame.AbsoluteCanvasSize.Y else Frame.AbsolutePosition.Y + Frame.AbsoluteSize.Y - (ScrollFrame.AbsolutePosition.Y - ScrollFrame.CanvasPosition.Y)
	end
	
	local function read(Frame: Frame)
		-- upvalues: BoundsModule (upval), readWindow (copy), Frame1 (ref), bindScroller (copy), YDelta (ref), Frame2 (ref), v2 (ref), Signal2_2 (copy), AnchorFunction (copy), writeAnchorRect (copy)
		local List1 = { Frame.AbsoluteSize.Y }
		
		if Frame:IsA("ScrollingFrame") then
			table.insert(List1, Frame.AbsoluteCanvasSize.Y)
		end
		local List = nil
		
		local function walk(Frame: Frame, Enabled)
			-- upvalues: BoundsModule (upval), List1 (copy), List (copy), walk (copy)
			local FromPositionSizeResult1 = nil
			if Frame.ClipsDescendants or Frame:IsA("ScrollingFrame") then
				local FromPositionSizeResult = BoundsModule.fromPositionSize(Frame.AbsolutePosition, Frame.AbsoluteSize)
				FromPositionSizeResult1 = if Enabled == nil then FromPositionSizeResult else Enabled ~= false and (BoundsModule.intersect(Enabled, FromPositionSizeResult, "inclusive") or false)
			else
				FromPositionSizeResult1 = Enabled
			end
			for _, child in Frame:GetChildren() do
				if child:IsA("GuiObject") and child.Visible and (FromPositionSizeResult1 == nil or FromPositionSizeResult1 ~= false and BoundsModule.intersects(FromPositionSizeResult1, BoundsModule.fromPositionSize(child.AbsolutePosition, child.AbsoluteSize), "inclusive")) then
					table.insert(List1, child.AbsoluteSize.Y)
					
					if List ~= nil then
						table.insert(List, { kind = "AbsoluteSize.Y", object = child })
					end
					if child:IsA("ScrollingFrame") then
						table.insert(List1, child.AbsoluteCanvasSize.Y)
						
						if List ~= nil then
							table.insert(List, { kind = "AbsoluteCanvasSize.Y", object = child })
						end
					end
					walk(child, FromPositionSizeResult1)
				end
			end
		end
		
		walk(Frame, nil)
		local Window = readWindow()
		
		if Window ~= nil then
			table.insert(List1, Window)
		end
		if Frame1 ~= nil then
			local Y = Frame1.AbsoluteSize.Y
			bindScroller(Frame1:FindFirstChildWhichIsA("ScrollingFrame", true))
			YDelta = if Frame2 == nil then nil else Y - Frame2.AbsoluteSize.Y
			local Y1 = nil
			
			if Frame2 == nil or YDelta == nil then
				Y1 = Y
			else
				local ScrollFrame = Frame2
				local Frame3 = v2
				Y1 = YDelta + (if Frame3 == nil then ScrollFrame.AbsoluteCanvasSize.Y else Frame3.AbsolutePosition.Y + Frame3.AbsoluteSize.Y - (ScrollFrame.AbsolutePosition.Y - ScrollFrame.CanvasPosition.Y))
			end
			Signal2_2(Y1)
			table.insert(List1, Y1)
		end
		if AnchorFunction ~= nil then
			local WriteAnchorRectResult = writeAnchorRect(AnchorFunction(false))
			
			if WriteAnchorRectResult ~= nil then
				table.insert(List1, WriteAnchorRectResult.x)
				table.insert(List1, WriteAnchorRectResult.y)
				table.insert(List1, WriteAnchorRectResult.width)
				table.insert(List1, WriteAnchorRectResult.height)
			end
		end
		return List1
	end
	
	local Callback1: (() -> ())? = nil
	local Tbl = {}
	
	local _ = function()
		-- upvalues: Tbl (copy)
		for _, Connection in Tbl do
			Connection:Disconnect()
		end
		table.clear(Tbl)
	end
	
	local function follow()
		-- upvalues: AnchorFunction (copy), Callback1 (ref), SignalsModule (upval), Tbl (copy), writeAnchorRect (copy)
		if AnchorFunction ~= nil and Callback1 == nil then
			local Effect = SignalsModule.createEffect(function(p4)
				-- upvalues: Tbl (upval), AnchorFunction (copy), writeAnchorRect (upval)
				for _, Connection in Tbl do
					Connection:Disconnect()
				end
				table.clear(Tbl)
				local AnchorResult = AnchorFunction(p4)
				writeAnchorRect(AnchorResult)
				
				if AnchorResult ~= nil then
					local function update()
						-- upvalues: writeAnchorRect (upval), AnchorResult (copy)
						writeAnchorRect(AnchorResult)
					end
					
					table.insert(Tbl, AnchorResult:GetPropertyChangedSignal("AbsolutePosition"):Connect(update))
					table.insert(Tbl, AnchorResult:GetPropertyChangedSignal("AbsoluteSize"):Connect(update))
				end
			end)
			
			Callback1 = function()
				-- upvalues: Effect (copy), Tbl (upval)
				Effect()
				
				for _, Connection in Tbl do
					Connection:Disconnect()
				end
				table.clear(Tbl)
			end
			
			return
		end
	end
	
	local PreRenderConnection = nil
	
	local _ = function()
		-- upvalues: PreRenderConnection (ref)
		if PreRenderConnection ~= nil then
			PreRenderConnection:Disconnect()
			PreRenderConnection = nil
		end
	end
	
	local PreRenderConnection1 = nil
	local Flag1 = false
	
	local _ = function()
		-- upvalues: PreRenderConnection1 (ref)
		if PreRenderConnection1 ~= nil then
			PreRenderConnection1:Disconnect()
			PreRenderConnection1 = nil
		end
	end
	
	local v4 = nil
	local Flag2 = false
	local Flag3 = false
	
	local _ = function(Frame)
		-- upvalues: Frame2 (ref), YDelta (ref), v2 (ref)
		local ScrollFrame = Frame2
		
		if ScrollFrame == nil or YDelta == nil then
			return Frame.AbsoluteSize.Y
		else
			local Frame1 = v2
			
			return YDelta + (if Frame1 == nil then ScrollFrame.AbsoluteCanvasSize.Y else Frame1.AbsolutePosition.Y + Frame1.AbsoluteSize.Y - (ScrollFrame.AbsolutePosition.Y - ScrollFrame.CanvasPosition.Y))
		end
	end
	
	local _ = function()
		-- upvalues: v4 (ref)
		local Tbl = v4
		
		if Tbl == nil then return end
		for _, Connection in Tbl do
			Connection:Disconnect()
		end
		table.clear(Tbl)
	end
	
	local function followExtent()
		-- upvalues: v4 (ref), Frame2 (ref), Flag3 (ref), p3 (copy), Flag2 (ref), Frame1 (ref), YDelta (ref), PreRenderConnection1 (ref), IsXMatch (ref), v2 (ref), Signal3 (copy), Flag1 (ref), Signal2_2 (copy)
		local Tbl = v4
		
		if Tbl ~= nil then
			for _, Connection in Tbl do
				Connection:Disconnect()
			end
			table.clear(Tbl)
		end
		local Frame = Frame2
		
		if Flag3 or p3.followsSizeAfterRest ~= true or not Flag2 or Frame1 == nil or Frame == nil then return end
		if YDelta == nil then return end
		local function onContentChange()
			-- upvalues: Flag3 (upval), PreRenderConnection1 (upval), Frame1 (upval), Frame (copy), IsXMatch (upval), YDelta (upval), Frame2 (upval), v2 (upval), Signal3 (upval), Flag1 (upval), Signal2_2 (upval)
			if Flag3 or PreRenderConnection1 ~= nil or Frame1 == nil then return end
			if Frame.AbsoluteSize.X == 0 then return end
			if IsXMatch then
				IsXMatch = false
				YDelta = Frame1.AbsoluteSize.Y - Frame.AbsoluteSize.Y
			end
			local Frame3 = Frame1
			local ScrollFrame = Frame2
			local Y = nil
			
			if ScrollFrame == nil or YDelta == nil then
				Y = Frame3.AbsoluteSize.Y
			else
				local Frame4 = v2
				Y = YDelta + (if Frame4 == nil then ScrollFrame.AbsoluteCanvasSize.Y else Frame4.AbsolutePosition.Y + Frame4.AbsoluteSize.Y - (ScrollFrame.AbsolutePosition.Y - ScrollFrame.CanvasPosition.Y))
			end
			if Y ~= Signal3(false) then
				Flag1 = false
				Signal2_2(Y)
				
				return
			end
		end
		
		local V62 = v4 or {}
		v4 = V62
		local Object = v2
		
		if Object == nil then
			table.insert(V62, Frame:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(onContentChange))
			table.insert(V62, Frame:GetPropertyChangedSignal("AbsoluteSize"):Connect(onContentChange))
		else
			table.insert(V62, Object:GetPropertyChangedSignal("AbsoluteSize"):Connect(onContentChange))
		end
		onContentChange()
	end
	
	return {
		isShown = Signal,
		windowHeight = Signal1,
		attach = function(Frame2: Frame)
			-- upvalues: PreRenderConnection (ref), Signal (copy), p3 (copy), checkRoot (upval), Report (copy), Frame (ref), read (copy), ReadyFunction (copy), TypedTutilsModule (upval), MaxFramesModule (upval), Signal2 (copy), follow (copy), LayoutTelemetryModule (upval), Fit (copy), v1 (ref), Frame1 (ref), v3 (ref), describeUnsettled (upval)
			if PreRenderConnection ~= nil then
				PreRenderConnection:Disconnect()
				PreRenderConnection = nil
			end
			if Frame2 == nil or Signal(false) then return end
			if p3.shouldHideWatchedRoot ~= false then
				checkRoot(p3.name, Frame2, Report)
			end
			Frame = Frame2
			local ReadResult = read(Frame2)
			local Count = 0
			PreRenderConnection = game:GetService("RunService").PreRender:Connect(function()
				-- upvalues: ReadyFunction (upval), Count (ref), read (upval), Frame2 (copy), TypedTutilsModule (upval), ReadResult (ref), MaxFramesModule (upval), PreRenderConnection (upval), Signal2 (upval), follow (upval), p3 (upval), LayoutTelemetryModule (upval), Fit (upval), v1 (upval), Frame1 (upval), v3 (upval), describeUnsettled (upval), Report (upval)
				local NoReadyFunction = ReadyFunction == nil or ReadyFunction(false)
				
				if NoReadyFunction then
					Count += 1
				else
					Count = 0
				end
				local ReadResult1 = read(Frame2)
				local ShallowEqualResult = NoReadyFunction and TypedTutilsModule.shallowEqual(ReadResult, ReadResult1)
				local ReadResult2 = ReadResult
				ReadResult = ReadResult1
				
				if ShallowEqualResult or MaxFramesModule <= Count then
					if PreRenderConnection ~= nil then
						PreRenderConnection:Disconnect()
						PreRenderConnection = nil
					end
					Signal2(true)
					follow()
					local Route = p3.route
					
					if Route ~= nil then
						LayoutTelemetryModule.sendLuaAppLayout_MeasureFrames(Count, { route = Route })
						
						if not ShallowEqualResult then
							LayoutTelemetryModule.sendLuaAppLayout_MeasureCapExceeded({ route = Route })
						end
					end
					if not ShallowEqualResult then
						local List = {}
						
						if Fit ~= nil and v1 ~= nil then
							table.insert(List, "fit content height")
						end
						if Frame1 ~= nil then
							table.insert(List, "extent height")
						end
						if v3() ~= nil then
							for _, value in { "x", "y", "width", "height" } do
								table.insert(List, `anchor {value}`)
							end
						end
						Report(`measure-before-show "{p14.name}" did not settle in {MaxFramesModule} frames after its holds released ({Frame2:GetFullName()}); shown unsettled. Last frame: {describeUnsettled(Frame2, ReadResult2, ReadResult1, List)}`)
					end
				end
			end)
		end,
		attachCanvas = function(p4)
			-- upvalues: v1 (ref)
			v1 = p4
		end,
		extentHeight = Signal3,
		attachExtent = function(Frame: Frame)
			-- upvalues: Frame1 (ref), Frame2 (ref), v2 (ref), YDelta (ref), IsXMatch (ref), Signal (copy), bindScroller (copy), followExtent (copy)
			if Frame ~= Frame1 then
				Frame2 = nil
				v2 = nil
				YDelta = nil
				IsXMatch = false
				
				if Frame ~= nil and Signal(false) then
					local ScrollingFrame = Frame:FindFirstChildWhichIsA("ScrollingFrame", true)
					
					if ScrollingFrame ~= nil then
						bindScroller(ScrollingFrame)
						YDelta = Frame.AbsoluteSize.Y - ScrollingFrame.AbsoluteSize.Y
						IsXMatch = ScrollingFrame.AbsoluteSize.X == 0
					end
				end
			end
			Frame1 = Frame
			followExtent()
		end,
		extentMotion = function(p4)
			-- upvalues: Flag3 (ref), Flag1 (ref), PreRenderConnection1 (ref), Flag2 (ref), Signal (copy), followExtent (copy), Frame1 (ref), Signal2_2 (copy), Frame2 (ref), YDelta (ref), v2 (ref)
			if Flag3 then return end
			if not p4 then
				Flag1 = true
				
				if PreRenderConnection1 ~= nil then
					PreRenderConnection1:Disconnect()
					PreRenderConnection1 = nil
				end
				if not Flag2 and Signal(false) then
					Flag2 = true
					followExtent()
				end
				return
			elseif not Flag1 and PreRenderConnection1 == nil then
				PreRenderConnection1 = game:GetService("RunService").PreRender:Connect(function()
					-- upvalues: Frame1 (upval), Signal2_2 (upval), Frame2 (upval), YDelta (upval), v2 (upval)
					if Frame1 == nil then return end
					local Frame = Frame1
					local ScrollFrame = Frame2
					local Y = nil
					
					if ScrollFrame == nil or YDelta == nil then
						Y = Frame.AbsoluteSize.Y
					else
						local Frame1 = v2
						Y = YDelta + (if Frame1 == nil then ScrollFrame.AbsoluteCanvasSize.Y else Frame1.AbsolutePosition.Y + Frame1.AbsoluteSize.Y - (ScrollFrame.AbsolutePosition.Y - ScrollFrame.CanvasPosition.Y))
					end
					Signal2_2(Y)
				end)
				
				return
			else
			end
		end,
		anchorRect = AnchorRect,
		dispose = function()
			-- upvalues: Flag3 (ref), PreRenderConnection (ref), PreRenderConnection1 (ref), v4 (ref), Callback1 (ref)
			Flag3 = true
			
			if PreRenderConnection ~= nil then
				PreRenderConnection:Disconnect()
				PreRenderConnection = nil
			end
			if PreRenderConnection1 ~= nil then
				PreRenderConnection1:Disconnect()
				PreRenderConnection1 = nil
			end
			local Tbl = v4
			
			if Tbl ~= nil then
				for _, Connection in Tbl do
					Connection:Disconnect()
				end
				table.clear(Tbl)
			end
			if Callback1 ~= nil then
				Callback1()
				Callback1 = nil
			end
		end
	}
end