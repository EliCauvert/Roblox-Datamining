-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.4ms ]]

local Parent = script.Parent
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local GamepadService = game:GetService("GamepadService")
local CoreGui = game:GetService("CoreGui")
local PlayerGui = nil
local InputModule = require(Parent.Input)
local InterfaceModule = require(Parent.Interface)
local PropertiesModule = require(Parent.Properties)
local IsCircleContainedInGuiObjectModule = require(Parent.isCircleContainedInGuiObject)
local IsSelectableGuiObjectModule = require(Parent.isSelectableGuiObject)
local RotatePointAroundObjectModule = require(Parent.RotatePointAroundObject)
local SpeedAdjustmentTarget = 1
local Flag = false
local SinFunction = math.sin
local CosFunction = math.cos
local _ = math.abs
local MaxFunction = math.max
local MinFunction = math.min
local SignFunction = math.sign
local AbsFunction = math.abs
local Tbl = {}
local v1 = nil
local v2 = nil
local A = math.huge

local function contains(Vector, Vector1, Vector3): boolean
	return Vector1.x <= Vector.x and (Vector1.y <= Vector.y and Vector.x <= Vector3.x) and Vector.y <= Vector3.y
end

local function handleScrollingFrame(ScrollFrame, Vector, Scale): boolean
	-- upvalues: Tbl (copy), InputModule (copy), PropertiesModule (copy), AbsFunction (copy), CosFunction (copy), SinFunction (copy), MaxFunction (copy), MinFunction (copy), SignFunction (copy), InterfaceModule (copy)
	if not ScrollFrame:IsA("ScrollingFrame") then
		return false
	end
	if not ScrollFrame.ScrollingEnabled then
		return false
	end
	if Tbl[ScrollFrame] then
		return false
	end
	Tbl[ScrollFrame] = true
	local Thumbstick2Vector = InputModule:GetThumbstick2Vector()
	local ScaledScrollingSpeed = PropertiesModule.ScrollingSpeed * Scale
	local ScrollingRadius = PropertiesModule.ScrollingRadius
	local AbsoluteCanvasSize = ScrollFrame.AbsoluteCanvasSize
	local AbsoluteSize = ScrollFrame.AbsoluteSize
	local ScrollingDirection = ScrollFrame.ScrollingDirection
	local IsScrollingDirectionMatch: boolean = AbsoluteSize.X < AbsoluteCanvasSize.X and (ScrollingDirection == Enum.ScrollingDirection.XY or ScrollingDirection == Enum.ScrollingDirection.X)
	local IsScrollingDirectionMatch1: boolean = AbsoluteSize.Y < AbsoluteCanvasSize.Y and (ScrollingDirection == Enum.ScrollingDirection.XY or ScrollingDirection == Enum.ScrollingDirection.Y)
	local AbsoluteSize1: number = ScrollFrame.AbsoluteSize
	local AbsolutePosition = ScrollFrame.AbsolutePosition
	local ScaledRotation = ScrollFrame.Rotation / 180 * math.pi
	local AbsResult = AbsFunction(Thumbstick2Vector.x)
	
	if PropertiesModule.ThumbstickDeadzone < AbsResult and IsScrollingDirectionMatch then
		ScrollFrame.CanvasPosition += Vector2.new(Thumbstick2Vector.x * ScaledScrollingSpeed, 0)
	end
	local AbsResult1 = AbsFunction(Thumbstick2Vector.y)
	
	if PropertiesModule.ThumbstickDeadzone < AbsResult1 and IsScrollingDirectionMatch1 then
		ScrollFrame.CanvasPosition += Vector2.new(0, Thumbstick2Vector.y * ScaledScrollingSpeed)
	end
	local _Vector2 = Vector2.new(CosFunction(ScaledRotation), (SinFunction(ScaledRotation)))
	local _Vector2_1 = Vector2.new(-SinFunction(ScaledRotation), (CosFunction(ScaledRotation)))
	local VectorDelta = Vector2.new(Vector.X, Vector.Y) - AbsolutePosition
	local DotProductDelta = VectorDelta:Dot(_Vector2) - AbsoluteSize1.X / 2
	local DotProductDelta1 = VectorDelta:Dot(_Vector2_1) - AbsoluteSize1.Y / 2
	local VectorDelta1 = Vector2.new(AbsFunction(DotProductDelta), (AbsFunction(DotProductDelta1))) - AbsoluteSize1 / 2
	local Magnitude = Vector2.new(MaxFunction(VectorDelta1.x, 0), (MaxFunction(VectorDelta1.y, 0))).Magnitude
	
	if AbsFunction(MinFunction(MaxFunction(VectorDelta1.x, VectorDelta1.y), 0) + Magnitude) < ScrollingRadius then
		if AbsFunction(VectorDelta1.x) < AbsFunction(VectorDelta1.y) and IsScrollingDirectionMatch then
			ScrollFrame.CanvasPosition += Vector2.new(SignFunction(DotProductDelta) * ScaledScrollingSpeed, 0)
			InterfaceModule:SetArrow(SignFunction(DotProductDelta), 0)
			
			return true
		end
		local AbsResult2 = AbsFunction(VectorDelta1.x)
		
		if AbsFunction(VectorDelta1.y) <= AbsResult2 and IsScrollingDirectionMatch1 then
			ScrollFrame.CanvasPosition += Vector2.new(0, SignFunction(DotProductDelta1) * ScaledScrollingSpeed)
			InterfaceModule:SetArrow(0, (SignFunction(DotProductDelta1)))
			
			return true
		end
	end
	return false
end

local function findClosestOrOccludingGuiObject(_, Frames, Position, p1)
	-- upvalues: handleScrollingFrame (copy), Flag (ref), IsSelectableGuiObjectModule (copy), v1 (ref), RotatePointAroundObjectModule (copy), A (ref), IsCircleContainedInGuiObjectModule (copy), PropertiesModule (copy), v2 (ref)
	for _, Frame in ipairs(Frames) do
		if handleScrollingFrame(Frame, Position, p1) then
			Flag = true
			break
		end
		local IsSelectableGuiObjectModule1 = IsSelectableGuiObjectModule(Frame)
		
		if IsSelectableGuiObjectModule1 and not v1 then
			v1 = Frame
		end
		if IsSelectableGuiObjectModule1 then
			local AbsolutePosition = Frame.AbsolutePosition
			local NewAbsolutePosition = Frame.AbsolutePosition + Frame.AbsoluteSize
			local SquareRoot = 0
			local Position1 = if Frame.AbsoluteRotation == 0 then Position else RotatePointAroundObjectModule(Position, Frame)
			
			if Position1.x < AbsolutePosition.x or Position1.y < AbsolutePosition.y or NewAbsolutePosition.x < Position1.x or NewAbsolutePosition.y < Position1.y then
				SquareRoot = math.sqrt(math.pow(if Position1.x < AbsolutePosition.x then AbsolutePosition.x - Position1.x elseif NewAbsolutePosition.x < Position1.x then Position1.x - NewAbsolutePosition.x else 0, 2) + math.pow(if Position1.y < AbsolutePosition.y then AbsolutePosition.y - Position1.y elseif NewAbsolutePosition.y < Position1.y then Position1.y - NewAbsolutePosition.y else 0, 2))
			end
			if SquareRoot < A then
				v1 = Frame
				A = SquareRoot
			end
		end
		if Frame.Visible and Frame.Active and Frame.Interactable and IsCircleContainedInGuiObjectModule(Position, PropertiesModule.CursorRadius * PropertiesModule.OcclusionRadiusScale, Frame) then
			v2 = Frame
			break
		end
	end
end

local function handleScrollingInAncestors(p2, Parent, Position, p3)
	-- upvalues: handleScrollingFrame (copy), Flag (ref)
	local Parent1 = p2.Parent
	while Parent1 and Parent1 ~= Parent do
		if handleScrollingFrame(Parent1, Position, p3) then
			Flag = true
			break
		end
		Parent1 = Parent1.Parent
	end
end

local function processCursorPosition(GamepadCursorPosition, SelectionRadius, p4)
	-- upvalues: Tbl (copy), v1 (ref), v2 (ref), A (ref), GuiService (copy), PlayerGui (ref), Players (copy), CoreGui (copy), Flag (ref), findClosestOrOccludingGuiObject (copy), handleScrollingInAncestors (copy)
	table.clear(Tbl)
	v1 = nil
	v2 = nil
	A = math.huge
	local GamepadCursorPositionDelta = GamepadCursorPosition - GuiService:GetGuiInset()
	
	if PlayerGui == nil then
		PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")
	end
	Flag = false
	
	for _, Value in ipairs({
		{
			CoreGui,
			(CoreGui:GetGuiObjectsInCircle(GamepadCursorPositionDelta, SelectionRadius))
		},
		{
			PlayerGui,
			if PlayerGui then PlayerGui:GetGuiObjectsInCircle(GamepadCursorPositionDelta, SelectionRadius) else {}
		}
	}) do
		local v3 = Value[1]
		findClosestOrOccludingGuiObject(v3, Value[2], GamepadCursorPositionDelta, p4)
		
		if Flag then
			return nil
		end
		if v1 then
			handleScrollingInAncestors(v1, v3, GamepadCursorPositionDelta, p4)
		end
		if Flag then
			return nil
		end
		if v2 and v2 ~= v1 then
			handleScrollingInAncestors(v2, v3, GamepadCursorPositionDelta, p4)
		end
		if Flag then
			return nil
		elseif v2 then
			return v1
		end
	end
	return v1
end

local function getMaxSpeed() --[[ Line: 237 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: GuiService (copy), PropertiesModule (copy)
	return GuiService:GetScreenResolution().Magnitude * PropertiesModule.MaxSpeedRelative
end

return function(p5, p6)
	-- upvalues: GuiService (copy), InputModule (copy), GamepadService (copy), SpeedAdjustmentTarget (ref), InterfaceModule (copy), Flag (ref), PropertiesModule (copy), processCursorPosition (copy), CoreGui (copy), PlayerGui (ref), getMaxSpeed (copy)
	local NewScreenResolution = GuiService:GetScreenResolution() + GuiService:GetGuiInset()
	local ThumbstickVector = InputModule:GetThumbstickVector()
	local GamepadCursorPosition = GamepadService:GetGamepadCursorPosition()
	local _ = Vector2.new()
	
	if p5.SelectedObject == nil then
		SpeedAdjustmentTarget = 1
		InterfaceModule:SetCursorHighlight(false)
	end
	if Flag then
		SpeedAdjustmentTarget = PropertiesModule.ScrollingSlowDown
	end
	local ScaledThumbstickVector = ThumbstickVector * getMaxSpeed() * SpeedAdjustmentTarget
	
	if ScaledThumbstickVector.Magnitude > 0 then
		local NewGamepadCursorPosition: Vector2 = GamepadCursorPosition + ScaledThumbstickVector * p6
		GamepadCursorPosition = Vector2.new(math.clamp(NewGamepadCursorPosition.x, 0, NewScreenResolution.x), (math.clamp(NewGamepadCursorPosition.y, 0, NewScreenResolution.y)))
	end
	InterfaceModule:SetCursorPosition(GamepadCursorPosition)
	GamepadService:SetGamepadCursorPosition(GamepadCursorPosition)
	p5.CursorPosition = GamepadCursorPosition
	local ProcessCursorPositionResult = processCursorPosition(GamepadCursorPosition, PropertiesModule.SelectionRadius, p6)
	
	if ProcessCursorPositionResult ~= p5.PreviouslySelectedObject then
		p5.PreviouslySelectedObject = ProcessCursorPositionResult
		InterfaceModule:SetCursorHighlight(ProcessCursorPositionResult ~= nil)
		
		if ProcessCursorPositionResult then
			if ProcessCursorPositionResult ~= p5.SelectedObject then
				p5.SelectedObject = ProcessCursorPositionResult
				SpeedAdjustmentTarget = PropertiesModule.SpeedAdjustmentTarget
			end
		else
			p5.SelectedObject = nil
			SpeedAdjustmentTarget = 1
		end
		if p5.SelectedObject == nil then
			GuiService.SelectedObject = nil
			GuiService.SelectedCoreObject = nil
			
			return
		end
		if p5.SelectedObject:IsDescendantOf(CoreGui) then
			GuiService.SelectedCoreObject = p5.SelectedObject
			GuiService.SelectedObject = nil
			
			return
		end
		if p5.SelectedObject:IsDescendantOf(PlayerGui) then
			GuiService.SelectedObject = p5.SelectedObject
			GuiService.SelectedCoreObject = nil
		end
	end
end