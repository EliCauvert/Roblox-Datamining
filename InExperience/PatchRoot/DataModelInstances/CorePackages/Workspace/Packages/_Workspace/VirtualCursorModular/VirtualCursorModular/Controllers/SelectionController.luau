-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 11.5ms ]]

local Parent = script.Parent.Parent
local GuiService = game:GetService("GuiService")
local GamepadService = game:GetService("GamepadService")
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local SharedFlagsModule = require(script:FindFirstAncestor("VirtualCursorModular").Parent.SharedFlags)
local FFlagEnableVirtualCursorMoveAssist = SharedFlagsModule.FFlagEnableVirtualCursorMoveAssist
local FIntVirtualCursorMoveAssistLevel = SharedFlagsModule.FIntVirtualCursorMoveAssistLevel
local FIntVirtualCursorMoveAssistHoverSpeed = SharedFlagsModule.FIntVirtualCursorMoveAssistHoverSpeed
local FFlagVirtualCursorInputSink = SharedFlagsModule.FFlagVirtualCursorInputSink
local FIntVirtualCursorMoveAssistSpeedSizeMinScale = SharedFlagsModule.FIntVirtualCursorMoveAssistSpeedSizeMinScale
local FIntVirtualCursorMoveAssistSpeedSizeMaxScale = SharedFlagsModule.FIntVirtualCursorMoveAssistSpeedSizeMaxScale
local FIntVirtualCursorMoveAssistSpeedSmoothingTimeMs = SharedFlagsModule.FIntVirtualCursorMoveAssistSpeedSmoothingTimeMs
local PropertiesModule = require(Parent.Properties)
local UtilModule = require(Parent.Util)
local GetMaxSpeedFunction = UtilModule.GetMaxSpeed
local GetUsesInputSinkFunction = UtilModule.GetUsesInputSink
local IsCircleContainedInGuiObjectFunction = UtilModule.IsCircleContainedInGuiObject
local IsScreenSpaceGuiObjectFunction = UtilModule.IsScreenSpaceGuiObject
local IsSelectableGuiObjectFunction = UtilModule.IsSelectableGuiObject
local IsSinkingGuiObjectFunction = UtilModule.IsSinkingGuiObject
local GetPointRotatedAroundObjectFunction = UtilModule.GetPointRotatedAroundObject
local CosFunction = math.cos
local SinFunction = math.sin
local AbsFunction = math.abs
local MaxFunction = math.max
local MinFunction = math.min
local SignFunction = math.sign
local Module = {}
Module.__index = Module

function Module.new(_inputController, _cursorController, _moveAssistController)
	-- upvalues: PropertiesModule (copy), Module (copy)
	return (setmetatable({
		_isScrolling = false,
		_selectedObject = nil,
		_hoverSlowdown = 1,
		_inputController = _inputController,
		_cursorController = _cursorController,
		_moveAssistController = _moveAssistController,
		_selectionRadius = PropertiesModule.SelectionRadius,
		_scrolled = {}
	}, Module))
end

function Module:processScrolling(ScrollFrame, Vector, Scale): boolean
	-- upvalues: PropertiesModule (copy), AbsFunction (copy), CosFunction (copy), SinFunction (copy), MaxFunction (copy), MinFunction (copy), SignFunction (copy)
	if not ScrollFrame:IsA("ScrollingFrame") then
		return false
	end
	if not ScrollFrame.ScrollingEnabled then
		return false
	end
	if self._scrolled[ScrollFrame] then
		return false
	end
	self._scrolled[ScrollFrame] = true
	local ScrollVector = self._inputController:GetScrollVector()
	local ScaledScrollingSpeed = PropertiesModule.ScrollingSpeed * Scale
	local ScrollingRadius = PropertiesModule.ScrollingRadius
	local AbsoluteCanvasSize = ScrollFrame.AbsoluteCanvasSize
	local AbsoluteSize: number = ScrollFrame.AbsoluteSize
	local ScrollingDirection = ScrollFrame.ScrollingDirection
	local IsScrollingDirectionMatch: boolean = AbsoluteSize.X < AbsoluteCanvasSize.X and (ScrollingDirection == Enum.ScrollingDirection.XY or ScrollingDirection == Enum.ScrollingDirection.X)
	local IsScrollingDirectionMatch1: boolean = AbsoluteSize.Y < AbsoluteCanvasSize.Y and (ScrollingDirection == Enum.ScrollingDirection.XY or ScrollingDirection == Enum.ScrollingDirection.Y)
	local AbsolutePosition = ScrollFrame.AbsolutePosition
	local ScaledRotation = ScrollFrame.Rotation / 180 * math.pi
	local AbsResult = AbsFunction(ScrollVector.x)
	
	if PropertiesModule.ThumbstickDeadzone < AbsResult and IsScrollingDirectionMatch then
		ScrollFrame.CanvasPosition += Vector2.new(ScrollVector.x * ScaledScrollingSpeed, 0)
	end
	local AbsResult1 = AbsFunction(ScrollVector.y)
	
	if PropertiesModule.ThumbstickDeadzone < AbsResult1 and IsScrollingDirectionMatch1 then
		ScrollFrame.CanvasPosition += Vector2.new(0, ScrollVector.y * ScaledScrollingSpeed)
	end
	local _Vector2 = Vector2.new(CosFunction(ScaledRotation), (SinFunction(ScaledRotation)))
	local _Vector2_1 = Vector2.new(-SinFunction(ScaledRotation), (CosFunction(ScaledRotation)))
	local VectorDelta = Vector2.new(Vector.X, Vector.Y) - AbsolutePosition
	local DotProductDelta = VectorDelta:Dot(_Vector2) - AbsoluteSize.X / 2
	local DotProductDelta1 = VectorDelta:Dot(_Vector2_1) - AbsoluteSize.Y / 2
	local VectorDelta1 = Vector2.new(AbsFunction(DotProductDelta), (AbsFunction(DotProductDelta1))) - AbsoluteSize / 2
	local Magnitude = Vector2.new(MaxFunction(VectorDelta1.X, 0), (MaxFunction(VectorDelta1.Y, 0))).Magnitude
	
	if AbsFunction(MinFunction(MaxFunction(VectorDelta1.X, VectorDelta1.Y), 0) + Magnitude) < ScrollingRadius then
		if AbsFunction(VectorDelta1.X) < AbsFunction(VectorDelta1.Y) and IsScrollingDirectionMatch then
			ScrollFrame.CanvasPosition += Vector2.new(SignFunction(DotProductDelta) * ScaledScrollingSpeed, 0)
			self._cursorController:SetArrow(SignFunction(DotProductDelta), 0)
			
			return true
		end
		local AbsResult2 = AbsFunction(VectorDelta1.X)
		
		if AbsFunction(VectorDelta1.Y) <= AbsResult2 and IsScrollingDirectionMatch1 then
			ScrollFrame.CanvasPosition += Vector2.new(0, SignFunction(DotProductDelta1) * ScaledScrollingSpeed)
			self._cursorController:SetArrow(0, (SignFunction(DotProductDelta1)))
			
			return true
		end
	end
	return false
end

function Module:getClosestCandidate(Frames, p1, _, p2, p3, CoreGui)
	-- upvalues: FFlagVirtualCursorInputSink (copy), GetUsesInputSinkFunction (copy), IsSelectableGuiObjectFunction (copy), GetPointRotatedAroundObjectFunction (copy), IsSinkingGuiObjectFunction (copy), IsCircleContainedInGuiObjectFunction (copy), PropertiesModule (copy)
	local ClosestCandidate = nil
	local OccludingCandidate = nil
	local ClosestDistance = math.huge
	
	if p3 then
		ClosestCandidate = p3.closestCandidate
		OccludingCandidate = p3.occludingCandidate
		ClosestDistance = p3.closestDistance
	end
	local IsCoreGui = CoreGui ~= nil and CoreGui:IsA("CoreGui")
	
	for _, Frame in Frames do
		if self:processScrolling(Frame, p1, p2) then
			self._isScrolling = true
			
			return ClosestCandidate, OccludingCandidate, ClosestDistance
		end
		local UsesInputSink = if FFlagVirtualCursorInputSink and CoreGui ~= nil then GetUsesInputSinkFunction(Frame, IsCoreGui) else false
		
		if IsSelectableGuiObjectFunction(Frame, if FFlagVirtualCursorInputSink then UsesInputSink else nil) then
			local AbsolutePosition = Frame.AbsolutePosition
			local NewAbsolutePosition = Frame.AbsolutePosition + Frame.AbsoluteSize
			local SquareRoot = 0
			local PointRotatedAroundObject = if Frame.AbsoluteRotation == 0 then p1 else GetPointRotatedAroundObjectFunction(p1, Frame)
			
			if PointRotatedAroundObject.X < AbsolutePosition.X or PointRotatedAroundObject.Y < AbsolutePosition.Y or NewAbsolutePosition.X < PointRotatedAroundObject.X or NewAbsolutePosition.Y < PointRotatedAroundObject.Y then
				SquareRoot = math.sqrt(math.pow(if PointRotatedAroundObject.X < AbsolutePosition.X then AbsolutePosition.X - PointRotatedAroundObject.X elseif NewAbsolutePosition.X < PointRotatedAroundObject.X then PointRotatedAroundObject.X - NewAbsolutePosition.X else 0, 2) + math.pow(if PointRotatedAroundObject.Y < AbsolutePosition.Y then AbsolutePosition.Y - PointRotatedAroundObject.Y elseif NewAbsolutePosition.Y < PointRotatedAroundObject.Y then PointRotatedAroundObject.Y - NewAbsolutePosition.Y else 0, 2))
			end
			if SquareRoot < ClosestDistance or ClosestCandidate == nil then
				ClosestCandidate = Frame
				ClosestDistance = SquareRoot
			end
		end
		if IsSinkingGuiObjectFunction(Frame, if FFlagVirtualCursorInputSink then UsesInputSink else nil) and IsCircleContainedInGuiObjectFunction(p1, PropertiesModule.CursorRadius * PropertiesModule.OcclusionRadiusScale, Frame) then
			OccludingCandidate = Frame
			
			return ClosestCandidate, OccludingCandidate, ClosestDistance
		end
	end
	return ClosestCandidate, OccludingCandidate, ClosestDistance
end

function Module:getSizeAdaptiveHoverSpeed(Frame: Frame, SpeedAdjustmentTarget: number, p4, p5): number
	-- upvalues: PropertiesModule (copy), MinFunction (copy)
	local MinResultRatio = MinFunction(Frame.AbsoluteSize.X, Frame.AbsoluteSize.Y) / (PropertiesModule.CursorRadius * 2)
	local A = p5 - p4
	
	return SpeedAdjustmentTarget + (1 - SpeedAdjustmentTarget) * (if A > 0 then math.clamp((MinResultRatio - p4) / A, 0, 1) else 1)
end

function Module:processMoving(p4)
	-- upvalues: GuiService (copy), GamepadService (copy), FFlagEnableVirtualCursorMoveAssist (copy), FIntVirtualCursorMoveAssistLevel (copy), PropertiesModule (copy), GetMaxSpeedFunction (copy), FIntVirtualCursorMoveAssistHoverSpeed (copy), FIntVirtualCursorMoveAssistSpeedSizeMinScale (copy), FIntVirtualCursorMoveAssistSpeedSizeMaxScale (copy), IsScreenSpaceGuiObjectFunction (copy), FIntVirtualCursorMoveAssistSpeedSmoothingTimeMs (copy)
	local NewScreenResolution = GuiService:GetScreenResolution() + GuiService:GetGuiInset()
	local MoveVector = self._inputController:GetMoveVector()
	local GamepadCursorPosition = GamepadService:GetGamepadCursorPosition()
	local IsFIntVirtualCursorMoveAssistLevelAbove: boolean = FFlagEnableVirtualCursorMoveAssist and FIntVirtualCursorMoveAssistLevel > 0
	
	if IsFIntVirtualCursorMoveAssistLevelAbove and not self._isScrolling and PropertiesModule.MoveAssistMinInputMagnitude <= MoveVector.Magnitude then
		MoveVector = self._moveAssistController:applyMoveAssist(MoveVector, {
			cursorPosition = GamepadCursorPosition + self._cursorController:GetCursorScreenGuiOffset(),
			strengthMultiplier = FIntVirtualCursorMoveAssistLevel / 100,
			candidates = self:getAssistCandidateList(GamepadCursorPosition, PropertiesModule.MoveAssistRadius)
		})
	elseif FFlagEnableVirtualCursorMoveAssist then
		self._moveAssistController:clearDebugSnapshot()
	end
	local ScaledMoveVector = MoveVector * GetMaxSpeedFunction()
	local SelectedObject = self._selectedObject
	local ScaledScaledMoveVector = nil
	
	if IsFIntVirtualCursorMoveAssistLevelAbove then
		local FIntVirtualCursorMoveAssistHoverSpeedRatio = if FIntVirtualCursorMoveAssistHoverSpeed > 0 then FIntVirtualCursorMoveAssistHoverSpeed / 100 else PropertiesModule.SpeedAdjustmentTarget
		local FIntVirtualCursorMoveAssistSpeedSizeMinScaleRatio = FIntVirtualCursorMoveAssistSpeedSizeMinScale / 100
		local FIntVirtualCursorMoveAssistSpeedSizeMaxScaleRatio = FIntVirtualCursorMoveAssistSpeedSizeMaxScale / 100
		
		if FIntVirtualCursorMoveAssistSpeedSizeMinScaleRatio < FIntVirtualCursorMoveAssistSpeedSizeMaxScaleRatio and SelectedObject ~= nil and not self._isScrolling and IsScreenSpaceGuiObjectFunction(SelectedObject) then
			FIntVirtualCursorMoveAssistHoverSpeedRatio = self:getSizeAdaptiveHoverSpeed(SelectedObject, FIntVirtualCursorMoveAssistHoverSpeedRatio, FIntVirtualCursorMoveAssistSpeedSizeMinScaleRatio, FIntVirtualCursorMoveAssistSpeedSizeMaxScaleRatio)
		end
		local ScrollingSlowDown = if SelectedObject == nil then 1 elseif self._isScrolling then PropertiesModule.ScrollingSlowDown else FIntVirtualCursorMoveAssistHoverSpeedRatio
		local FIntVirtualCursorMoveAssistSpeedSmoothingTimeMsRatio = FIntVirtualCursorMoveAssistSpeedSmoothingTimeMs / 1000
		
		if FIntVirtualCursorMoveAssistSpeedSmoothingTimeMsRatio > 0 then
			self._hoverSlowdown += (ScrollingSlowDown - self._hoverSlowdown) * (1 - math.exp(-p4 / FIntVirtualCursorMoveAssistSpeedSmoothingTimeMsRatio))
			ScaledScaledMoveVector = ScaledMoveVector * self._hoverSlowdown
		else
			ScaledScaledMoveVector = ScaledMoveVector * ScrollingSlowDown
		end
	else
		ScaledScaledMoveVector = ScaledMoveVector * (if SelectedObject == nil then 1 elseif self._isScrolling then PropertiesModule.ScrollingSlowDown else PropertiesModule.SpeedAdjustmentTarget)
	end
	if ScaledScaledMoveVector.Magnitude > 0 then
		local NewGamepadCursorPosition: Vector2 = GamepadCursorPosition + ScaledScaledMoveVector * p4
		GamepadCursorPosition = Vector2.new(math.clamp(NewGamepadCursorPosition.X, 0, NewScreenResolution.X), (math.clamp(NewGamepadCursorPosition.Y, 0, NewScreenResolution.Y)))
	end
	self._cursorController:SetPosition(GamepadCursorPosition)
	GamepadService:SetGamepadCursorPosition(GamepadCursorPosition)
end

function Module:getCandidates(Position, Radius)
	-- upvalues: Players (copy), CoreGui (copy)
	local LocalPlayer = Players.LocalPlayer
	local PlayerGui = if LocalPlayer then LocalPlayer:FindFirstChildOfClass("PlayerGui") else nil
	
	return {
		{
			CoreGui,
			(CoreGui:GetGuiObjectsInCircle(Position, Radius))
		},
		{
			PlayerGui,
			if PlayerGui then PlayerGui:GetGuiObjectsInCircle(Position, Radius) else {}
		}
	}
end

function Module:processAncestors(ClosestCandidate, Parent, p4, p5)
	local Parent1 = ClosestCandidate.Parent
	while Parent1 and Parent1 ~= Parent do
		if self:processScrolling(Parent1, p4, p5) then
			self._isScrolling = true
			break
		end
		Parent1 = Parent1.Parent
	end
end

function Module:processCandidates(GamepadCursorPosition, SelectionRadius, p6)
	-- upvalues: GuiService (copy), FFlagVirtualCursorInputSink (copy)
	local GamepadCursorPositionDelta = GamepadCursorPosition - GuiService:GetGuiInset()
	local Candidates = self:getCandidates(GamepadCursorPositionDelta, SelectionRadius)
	local ClosestCandidate = nil
	local OccludingCandidate = nil
	local ClosestDistance = math.huge
	self._scrolled = {}
	self._isScrolling = false
	
	for _, Candidate in ipairs(Candidates) do
		local v1 = Candidate[1]
		ClosestCandidate, OccludingCandidate, ClosestDistance = self:getClosestCandidate(Candidate[2], GamepadCursorPositionDelta, SelectionRadius, p6, {
			closestCandidate = ClosestCandidate,
			occludingCandidate = OccludingCandidate,
			closestDistance = ClosestDistance
		}, if FFlagVirtualCursorInputSink then v1 else nil)
		
		if self._isScrolling then
			return nil, math.huge
		end
		if ClosestCandidate then
			self:processAncestors(ClosestCandidate, v1, GamepadCursorPositionDelta, p6)
		end
		if self._isScrolling then
			return nil, math.huge
		end
		if OccludingCandidate and OccludingCandidate ~= ClosestCandidate then
			self:processAncestors(OccludingCandidate, v1, GamepadCursorPositionDelta, p6)
		end
		if self._isScrolling then
			return nil, math.huge
		elseif OccludingCandidate then
			return ClosestCandidate, ClosestDistance
		end
	end
	return ClosestCandidate, ClosestDistance
end

function Module:getAssistCandidateList(GamepadCursorPosition, MoveAssistRadius)
	-- upvalues: GuiService (copy), CoreGui (copy), FFlagVirtualCursorInputSink (copy)
	local T = {}
	local Guis = {}
	
	for _, Candidate in self:getCandidates(GamepadCursorPosition - GuiService:GetGuiInset(), MoveAssistRadius) do
		for _, Gui in Candidate[2] do
			if Gui:IsA("GuiObject") then
				if Candidate[1] == CoreGui then
					table.insert(if FFlagVirtualCursorInputSink then T else Guis, Gui)
				else
					table.insert(Guis, Gui)
				end
			end
		end
	end
	if FFlagVirtualCursorInputSink then
		return self:filterAssistCandidates(T, Guis)
	else
		return self:DEPRECATED_filterAssistCandidates(Guis)
	end
end

function Module:filterAssistCandidates(p7, Guis)
	-- upvalues: PropertiesModule (copy), GetUsesInputSinkFunction (copy), IsSelectableGuiObjectFunction (copy), IsCircleContainedInGuiObjectFunction (copy), IsSinkingGuiObjectFunction (copy)
	local Frames = {}
	local Frames1 = {}
	local ScaledCursorRadius = PropertiesModule.CursorRadius * PropertiesModule.OcclusionRadiusScale
	local Flag = nil
	
	for _, Value in { p7, Guis } do
		for _, Frame in Value do
			local UsesInputSink = GetUsesInputSinkFunction(Frame, Value == p7)
			
			if IsSelectableGuiObjectFunction(Frame, UsesInputSink) then
				local NewAbsolutePosition = Frame.AbsolutePosition + Frame.AbsoluteSize * 0.5
				Flag = false
				
				for _, Value1 in Frames1 do
					if Value1 ~= Frame and IsCircleContainedInGuiObjectFunction(NewAbsolutePosition, ScaledCursorRadius, Value1) then
						Flag = true
						break
					end
				end
				if not Flag then
					table.insert(Frames, Frame)
				end
			end
			if IsSinkingGuiObjectFunction(Frame, UsesInputSink) then
				table.insert(Frames1, Frame)
			end
		end
	end
	return Frames
end

function Module:DEPRECATED_filterAssistCandidates(Guis)
	-- upvalues: PropertiesModule (copy), IsSelectableGuiObjectFunction (copy), IsCircleContainedInGuiObjectFunction (copy), IsSinkingGuiObjectFunction (copy)
	local Frames = {}
	local Frames1 = {}
	local ScaledCursorRadius = PropertiesModule.CursorRadius * PropertiesModule.OcclusionRadiusScale
	local Flag = nil
	
	for _, Gui in Guis do
		if IsSelectableGuiObjectFunction(Gui) then
			local NewAbsolutePosition = Gui.AbsolutePosition + Gui.AbsoluteSize * 0.5
			Flag = false
			
			for _, Value in Frames1 do
				if Value ~= Gui and IsCircleContainedInGuiObjectFunction(NewAbsolutePosition, ScaledCursorRadius, Value) then
					Flag = true
					break
				end
			end
			if not Flag then
				table.insert(Frames, Gui)
			end
		end
		if IsSinkingGuiObjectFunction(Gui) then
			table.insert(Frames1, Gui)
		end
	end
	return Frames
end

function Module:onRenderStep(p8)
	-- upvalues: GamepadService (copy), Players (copy), CoreGui (copy), GuiService (copy)
	self:processMoving(p8)
	local ProcessCandidatesResult = self:processCandidates(GamepadService:GetGamepadCursorPosition(), self._selectionRadius, p8)
	
	if ProcessCandidatesResult ~= self._selectedObject then
		local LocalPlayer = Players.LocalPlayer
		local PlayerGui = if LocalPlayer then LocalPlayer:FindFirstChildOfClass("PlayerGui") else nil
		
		if ProcessCandidatesResult then
			self._cursorController:SetHighlight(true)
			
			if ProcessCandidatesResult:IsDescendantOf(CoreGui) then
				GuiService.SelectedCoreObject = ProcessCandidatesResult
				GuiService.SelectedObject = nil
			elseif PlayerGui and ProcessCandidatesResult:IsDescendantOf(PlayerGui) then
				GuiService.SelectedObject = ProcessCandidatesResult
				GuiService.SelectedCoreObject = nil
			end
		else
			self._cursorController:SetHighlight(false)
			GuiService.SelectedObject = nil
			GuiService.SelectedCoreObject = nil
		end
		self._selectedObject = ProcessCandidatesResult
	end
end

return Module