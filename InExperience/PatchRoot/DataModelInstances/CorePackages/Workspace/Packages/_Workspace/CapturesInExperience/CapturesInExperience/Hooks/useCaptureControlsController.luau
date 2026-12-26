-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 14.8ms ]]

local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local CapturesCommonModule = require(Parent1.CapturesCommon)
local ReactModule = require(Parent1.React)
local ReactOtterModule = require(Parent1.ReactOtter)
local UseAnimatedBindingFunction = ReactOtterModule.useAnimatedBinding
local UseCallbackFunction = ReactModule.useCallback
local UseDeviceInsetsFunction = require(Parent1.Responsive).useDeviceInsets
local UseEffectFunction = ReactModule.useEffect
local UseGuiInsetFunction = CapturesCommonModule.Hooks.useGuiInset
local UseRefFunction = ReactModule.useRef
local UseStateFunction = ReactModule.useState
local CaptureControlsConfigurationModule = require(Parent.Utils.CaptureControlsConfiguration)
local SnapDirectionModule = require(Parent.Enums.SnapDirection)
local FFlagCapturesDragAreaExpandHorizontalModule = require(Parent.Flags.FFlagCapturesDragAreaExpandHorizontal)
local FFlagCapturesDragAreaExpandVerticalModule = require(Parent.Flags.FFlagCapturesDragAreaExpandVertical)
local FFlagCapturesEntrypointDraggedEventModule = require(Parent.Flags.FFlagCapturesEntrypointDraggedEvent)
local UIDragDetectorFixEventPositionEnabledEngineFeature = game:GetEngineFeature("UIDragDetectorFixEventPositionEnabled")
local Config = { x = 0.5, y = 0.5 }
local Config1 = { xOffset = -100, yOffset = -100 }
local _Vector2 = Vector2.new(1, 0.5)
local Right = SnapDirectionModule.Right
local Config2 = { duration = 0.4, easingStyle = { 0.19, 1, 0.22, 1 } }

local function validateRefs(List): boolean
	for _, Value in List do
		if Value.current == nil then
			return false
		elseif Value.current.AbsoluteSize.X <= 0 or Value.current.AbsoluteSize.Y <= 0 then
			return false
		end
	end
	return true
end

local function clampItemPosition(AbsolutePosition, Vector, AbsolutePosition1, Vector1, Vector3, LastRightX): Vector2
	-- upvalues: FFlagCapturesDragAreaExpandHorizontalModule (copy), FFlagCapturesDragAreaExpandVerticalModule (copy)
	local AbsolutePositionDelta = AbsolutePosition - AbsolutePosition1
	local A: number = if FFlagCapturesDragAreaExpandHorizontalModule then 8 else 50
	local MinValue: number = A
	local Y1 = if FFlagCapturesDragAreaExpandVerticalModule then 0 else Vector3.Y
	local v1: number? = nil
	
	if FFlagCapturesDragAreaExpandVerticalModule and AbsolutePositionDelta.Y < Vector3.Y then
		local Smallest = math.min(LastRightX or math.huge, Vector1.X - A)
		local IsLastRightXBelow: boolean = LastRightX ~= nil and LastRightX < AbsolutePositionDelta.X + Vector.X
		
		if Vector.X <= Smallest - Vector3.X and not IsLastRightXBelow and not (AbsolutePositionDelta.X + Vector.X < Vector3.X) then
			MinValue = math.max(MinValue, Vector3.X)
			v1 = Smallest - Vector.X
		else
			Y1 = Vector3.Y
		end
	end
	local MaxValue = v1 or Vector1.X - Vector.X - A
	
	if FFlagCapturesDragAreaExpandHorizontalModule or FFlagCapturesDragAreaExpandVerticalModule then
		MaxValue = math.max(MaxValue, MinValue)
	end
	local X: number = MinValue
	local Y: number = Y1
	
	if Vector.X < Vector1.X - MinValue then
		X = math.clamp(AbsolutePositionDelta.X, MinValue, MaxValue)
	end
	if Vector.Y < Vector1.Y - Y1 then
		Y = math.clamp(AbsolutePositionDelta.Y, Y1, Vector1.Y - Vector.Y)
	end
	return Vector2.new(X, Y)
end

local function getSnapPosition(AbsoluteSize, AnchorPoint, AbsolutePosition, AbsoluteSize1, Current, Current1, LastRightX)
	-- upvalues: clampItemPosition (copy)
	return (clampItemPosition(Vector2.new(AbsoluteSize1.X * Current.X, AbsoluteSize1.Y * Current.Y) - Vector2.new(AbsoluteSize.X * AnchorPoint.X, AbsoluteSize.Y * AnchorPoint.Y) + AbsolutePosition, AbsoluteSize, AbsolutePosition, AbsoluteSize1, Current1, LastRightX))
end

local function getSnapAnchorPoint(p1, AbsolutePosition, AbsoluteSize, Current)
	local Vector = p1 - AbsolutePosition
	local List = {
		Vector2.new(0, (math.max(Vector.Y, Current.Y))),
		Vector2.new(AbsoluteSize.X, Vector.Y),
		Vector2.new(math.max(Vector.X, Current.X), 0),
		Vector2.new(Vector.X, AbsoluteSize.Y)
	}
	table.sort(List, function(A, B): boolean
		-- upvalues: Vector (copy)
		return (A - Vector).Magnitude < (B - Vector).Magnitude
	end)
	local Item = List[1]
	
	return Item / AbsoluteSize, (Item - Vector).Magnitude
end

local function getSnapDirectionFromAnchorPoint(Current) --[[ Line: 154 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: SnapDirectionModule (copy)
	return if Current.X == 0 then SnapDirectionModule.Left elseif Current.X == 1 then SnapDirectionModule.Right elseif Current.Y == 0 then SnapDirectionModule.Top else SnapDirectionModule.Bottom
end

local function getShouldRotate(p1, Vector): boolean
	local IsXMatch: boolean = Vector.X == 0 or Vector.X == 1
	local IsYMatch: boolean = Vector.Y == 0 or Vector.Y == 1
	local Flag = false
	
	if IsXMatch and IsYMatch then
		Flag = false
		
		return Flag
	end
	if IsYMatch and not p1 then
		Flag = true
		
		return Flag
	end
	if IsXMatch and p1 then
		Flag = true
	end
	return Flag
end

return function(p1, Current, LastRightX, Callback)
	-- upvalues: UseRefFunction (copy), FFlagCapturesDragAreaExpandVerticalModule (copy), FFlagCapturesEntrypointDraggedEventModule (copy), CaptureControlsConfigurationModule (copy), UseStateFunction (copy), _Vector2 (copy), Right (copy), UseGuiInsetFunction (copy), UseDeviceInsetsFunction (copy), UseCallbackFunction (copy), UseAnimatedBindingFunction (copy), Config (copy), Config1 (copy), UseEffectFunction (copy), validateRefs (copy), SnapDirectionModule (copy), ReactOtterModule (copy), Config2 (copy), getSnapPosition (copy), clampItemPosition (copy), UIDragDetectorFixEventPositionEnabledEngineFeature (copy), getSnapAnchorPoint (copy), getSnapDirectionFromAnchorPoint (copy)
	local UseRefResult = UseRefFunction(Current)
	local UseRefResult1 = if FFlagCapturesDragAreaExpandVerticalModule then UseRefFunction({
		refreshPending = false,
		refreshPosition = nil,
		rightX = LastRightX,
		lastRightX = LastRightX
	}) else nil
	
	if UseRefResult1 then
		UseRefResult1.current.rightX = LastRightX
	end
	local UseRefResult2 = if FFlagCapturesEntrypointDraggedEventModule then UseRefFunction(false) else nil
	local UseRefResult3 = UseRefFunction(nil)
	local UseRefResult4 = UseRefFunction(nil)
	local UseRefResult5 = UseRefFunction(nil)
	local UseRefResult6 = UseRefFunction(false)
	local UseRefResult7 = UseRefFunction(nil)
	local UseRefResult8 = UseRefFunction(CaptureControlsConfigurationModule.getStoredSnapAnchorPoint())
	local UseStateResult, UseStateResult2 = UseStateFunction(_Vector2)
	local UseStateResult1, UseStateResult2_1 = UseStateFunction(false)
	local UseStateResult3, UseStateResult2_2 = UseStateFunction(false)
	local UseStateResult4, UseStateResult2_3 = UseStateFunction(Right)
	local UseGuiInsetResult = UseGuiInsetFunction()
	local UseDeviceInsetsResult = UseDeviceInsetsFunction()
	local UseCallbackResult = UseCallbackFunction(function()
		-- upvalues: UseRefResult6 (copy), UseRefResult1 (copy)
		UseRefResult6.current = false
		
		if UseRefResult1 and UseRefResult1.current.refreshPending and UseRefResult1.current.refreshPosition then
			UseRefResult1.current.refreshPending = false
			UseRefResult1.current.refreshPosition()
		end
	end, {})
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = UseAnimatedBindingFunction(Config)
	local UseAnimatedBindingResult1, UseAnimatedBindingResult2_1 = UseAnimatedBindingFunction(Config1, UseCallbackResult)
	UseEffectFunction(function()
		-- upvalues: p1 (copy), validateRefs (upval), UseRefResult5 (copy), UseRefResult3 (copy), UseRefResult (copy), Current (copy), UseRefResult1 (copy), UseRefResult8 (copy), UseStateResult2 (copy), UseStateResult2_3 (copy), SnapDirectionModule (upval), UseStateResult3 (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), Config2 (upval), UseStateResult2_2 (copy), getSnapPosition (upval), UseAnimatedBindingResult2_1 (copy), getSnapDirectionFromAnchorPoint (upval)
		if not p1 or not validateRefs({ UseRefResult5, UseRefResult3 }) then return end
		assert(UseRefResult5.current ~= nil, "dragItemRef is nil")
		assert(UseRefResult3.current ~= nil, "dragContainerRef is nil")
		UseRefResult.current = Current
		
		if UseRefResult1 then
			UseRefResult1.current.lastRightX = UseRefResult1.current.rightX
		end
		local Current1 = UseRefResult8.current
		UseStateResult2(Current1)
		UseStateResult2_3(getSnapDirectionFromAnchorPoint(Current1))
		local AbsoluteSize = UseRefResult5.current.AbsoluteSize
		local AnchorPoint = UseRefResult5.current.AnchorPoint
		local IsXMatch: boolean = Current1.X == 0 or Current1.X == 1
		local IsYMatch: boolean = Current1.Y == 0 or Current1.Y == 1
		local Flag = false
		
		if IsXMatch and IsYMatch then
			Flag = false
		elseif IsYMatch and not UseStateResult3 then
			Flag = true
		elseif IsXMatch and UseStateResult3 then
			Flag = true
		end
		if Flag then
			AbsoluteSize = Vector2.new(AbsoluteSize.Y, AbsoluteSize.X)
			AnchorPoint = Vector2.new(AnchorPoint.Y, AnchorPoint.X)
			UseAnimatedBindingResult2({
				x = ReactOtterModule.ease(AnchorPoint.X, Config2),
				y = ReactOtterModule.ease(AnchorPoint.Y, Config2)
			})
			UseStateResult2_2(not UseStateResult3)
		end
		local SnapPosition = getSnapPosition(AbsoluteSize, AnchorPoint, UseRefResult3.current.AbsolutePosition, UseRefResult3.current.AbsoluteSize, Current1, Current, if UseRefResult1 then UseRefResult1.current.rightX else nil)
		local _Vector2 = Vector2.new(AbsoluteSize.X * AnchorPoint.X, AbsoluteSize.Y * AnchorPoint.Y)
		UseAnimatedBindingResult2_1({
			xOffset = ReactOtterModule.instant(SnapPosition.X + _Vector2.X),
			yOffset = ReactOtterModule.instant(SnapPosition.Y + _Vector2.Y)
		})
	end, {
		p1,
		Current,
		UseAnimatedBindingResult2,
		UseAnimatedBindingResult2_1
	})
	local UseCallbackResult1 = UseCallbackFunction(function()
		-- upvalues: UseRefResult1 (copy), p1 (copy), UseRefResult6 (copy), UseStateResult1 (copy), validateRefs (upval), UseRefResult5 (copy), UseRefResult3 (copy), getSnapPosition (upval), UseStateResult (copy), Current (copy), LastRightX (copy), UseAnimatedBindingResult2_1 (copy), ReactOtterModule (upval)
		if UseRefResult1 and p1 and UseRefResult6.current then
			UseRefResult1.current.refreshPending = true
			
			return
		end
		if UseRefResult1 and UseStateResult1 then return end
		if p1 and not UseRefResult6.current and validateRefs({ UseRefResult5, UseRefResult3 }) then
			assert(UseRefResult5.current ~= nil, "dragItemRef is nil")
			assert(UseRefResult3.current ~= nil, "dragContainerRef is nil")
			local AbsoluteSize = UseRefResult5.current.AbsoluteSize
			local AnchorPoint = UseRefResult5.current.AnchorPoint
			local SnapPosition = getSnapPosition(AbsoluteSize, AnchorPoint, UseRefResult3.current.AbsolutePosition, UseRefResult3.current.AbsoluteSize, UseStateResult, Current, LastRightX)
			local _Vector2 = Vector2.new(AbsoluteSize.X * AnchorPoint.X, AbsoluteSize.Y * AnchorPoint.Y)
			UseAnimatedBindingResult2_1({
				xOffset = ReactOtterModule.instant(SnapPosition.X + _Vector2.X),
				yOffset = ReactOtterModule.instant(SnapPosition.Y + _Vector2.Y)
			})
		end
	end, {
		p1, Current, LastRightX, UseStateResult, UseStateResult1,
		UseAnimatedBindingResult2_1
	})
	
	if UseRefResult1 then
		UseRefResult1.current.refreshPosition = UseCallbackResult1
	end
	local UseCallbackResult11 = UseCallbackFunction(function(p2)
		-- upvalues: p1 (copy), UseStateResult1 (copy), validateRefs (upval), UseRefResult3 (copy), UseRefResult5 (copy), UseGuiInsetResult (copy), UseDeviceInsetsResult (copy), UseStateResult2_1 (copy), UseRefResult2 (copy), clampItemPosition (upval), Current (copy), LastRightX (copy), UseStateResult3 (copy), UIDragDetectorFixEventPositionEnabledEngineFeature (upval), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), UseAnimatedBindingResult2_1 (copy)
		if not p1 or UseStateResult1 or not validateRefs({ UseRefResult3, UseRefResult5 }) then return end
		assert(UseRefResult5.current ~= nil, "dragItemRef is nil")
		assert(UseRefResult3.current ~= nil, "dragContainerRef is nil")
		local v1 = p2 - Vector2.new(UseGuiInsetResult.left + UseDeviceInsetsResult.left, UseGuiInsetResult.top + UseDeviceInsetsResult.top)
		UseStateResult2_1(true)
		
		if UseRefResult2 then
			UseRefResult2.current = false
		end
		local AbsoluteSize = UseRefResult5.current.AbsoluteSize
		local AbsolutePosition = UseRefResult5.current.AbsolutePosition
		local _ = UseRefResult5.current.AnchorPoint
		local ClampItemPositionResult = clampItemPosition(AbsolutePosition, AbsoluteSize, UseRefResult3.current.AbsolutePosition, UseRefResult3.current.AbsoluteSize, Current, LastRightX)
		local _Vector2 = Vector2.new(if UseStateResult3 then ((if UIDragDetectorFixEventPositionEnabledEngineFeature then p2 else v1).X - AbsolutePosition.X) / AbsoluteSize.X else 0.5, if UseStateResult3 then 0.5 else ((if UIDragDetectorFixEventPositionEnabledEngineFeature then p2 else v1).Y - AbsolutePosition.Y) / AbsoluteSize.Y)
		UseAnimatedBindingResult2({
			x = ReactOtterModule.instant(_Vector2.X),
			y = ReactOtterModule.instant(_Vector2.Y)
		})
		local _Vector2_1 = Vector2.new(AbsoluteSize.X * _Vector2.X, AbsoluteSize.Y * _Vector2.Y)
		UseAnimatedBindingResult2_1({
			xOffset = ReactOtterModule.instant(ClampItemPositionResult.X + _Vector2_1.X),
			yOffset = ReactOtterModule.instant(ClampItemPositionResult.Y + _Vector2_1.Y)
		})
	end, {
		p1, Current, LastRightX, clampItemPosition,
		if UIDragDetectorFixEventPositionEnabledEngineFeature then nil else UseDeviceInsetsResult,
		if UIDragDetectorFixEventPositionEnabledEngineFeature then nil else UseGuiInsetResult,
		UseStateResult1, UseStateResult3, UseAnimatedBindingResult2_1,
		UseAnimatedBindingResult2
	})
	local UseCallbackResult2 = UseCallbackFunction(function(p2, p3)
		-- upvalues: validateRefs (upval), UseRefResult5 (copy), UseRefResult3 (copy), UseGuiInsetResult (copy), UseDeviceInsetsResult (copy), getSnapAnchorPoint (upval), UIDragDetectorFixEventPositionEnabledEngineFeature (upval), Current (copy), UseStateResult3 (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), UseStateResult2_2 (copy), getSnapPosition (upval), LastRightX (copy), clampItemPosition (upval), UseAnimatedBindingResult2_1 (copy), UseRefResult6 (copy), Config2 (upval), UseStateResult2 (copy), UseStateResult2_3 (copy), SnapDirectionModule (upval), CaptureControlsConfigurationModule (upval), UseRefResult8 (copy), getSnapDirectionFromAnchorPoint (upval)
		if not validateRefs({ UseRefResult5, UseRefResult3 }) then return end
		assert(UseRefResult5.current ~= nil, "dragItemRef is nil")
		assert(UseRefResult3.current ~= nil, "dragContainerRef is nil")
		local v1 = p2 - Vector2.new(UseGuiInsetResult.left + UseDeviceInsetsResult.left, UseGuiInsetResult.top + UseDeviceInsetsResult.top)
		local AbsolutePosition = UseRefResult3.current.AbsolutePosition
		local AbsoluteSize = UseRefResult3.current.AbsoluteSize
		local SnapAnchorPoint, SnapAnchorPoint2 = getSnapAnchorPoint(if UIDragDetectorFixEventPositionEnabledEngineFeature then p2 else v1, AbsolutePosition, AbsoluteSize, Current)
		local IsSnapAnchorPointBelow: boolean = SnapAnchorPoint2 < 70 or not p3
		local AbsoluteSize1 = UseRefResult5.current.AbsoluteSize
		local AnchorPoint = UseRefResult5.current.AnchorPoint
		local IsXMatch: boolean = SnapAnchorPoint.X == 0 or SnapAnchorPoint.X == 1
		local IsYMatch: boolean = SnapAnchorPoint.Y == 0 or SnapAnchorPoint.Y == 1
		local Flag = false
		
		if IsXMatch and IsYMatch then
			Flag = false
		elseif IsYMatch and not UseStateResult3 then
			Flag = true
		elseif IsXMatch and UseStateResult3 then
			Flag = true
		end
		if IsSnapAnchorPointBelow and Flag then
			AbsoluteSize1 = Vector2.new(AbsoluteSize1.Y, AbsoluteSize1.X)
			AnchorPoint = Vector2.new(AnchorPoint.Y, AnchorPoint.X)
			UseAnimatedBindingResult2({
				x = ReactOtterModule.instant(AnchorPoint.X),
				y = ReactOtterModule.instant(AnchorPoint.Y)
			})
			UseStateResult2_2(not UseStateResult3)
		end
		local _Vector2 = Vector2.new(AbsoluteSize1.X * AnchorPoint.X, AbsoluteSize1.Y * AnchorPoint.Y)
		local SnapPosition = if IsSnapAnchorPointBelow then getSnapPosition(AbsoluteSize1, AnchorPoint, AbsolutePosition, AbsoluteSize, SnapAnchorPoint, Current, LastRightX) else clampItemPosition((if UIDragDetectorFixEventPositionEnabledEngineFeature then p2 else v1) - _Vector2, AbsoluteSize1, AbsolutePosition, AbsoluteSize, Current, LastRightX)
		
		if p3 then
			UseAnimatedBindingResult2_1({
				xOffset = ReactOtterModule.instant(SnapPosition.X + _Vector2.X),
				yOffset = ReactOtterModule.instant(SnapPosition.Y + _Vector2.Y)
			})
		else
			UseRefResult6.current = true
			UseAnimatedBindingResult2_1({
				xOffset = ReactOtterModule.ease(SnapPosition.X + _Vector2.X, Config2),
				yOffset = ReactOtterModule.ease(SnapPosition.Y + _Vector2.Y, Config2)
			})
			UseStateResult2(SnapAnchorPoint)
			UseStateResult2_3(getSnapDirectionFromAnchorPoint(SnapAnchorPoint))
			CaptureControlsConfigurationModule.setStoredSnapAnchorPoint(SnapAnchorPoint)
			UseRefResult8.current = SnapAnchorPoint
		end
	end, {
		Current, LastRightX,
		if UIDragDetectorFixEventPositionEnabledEngineFeature then nil else UseDeviceInsetsResult,
		if UIDragDetectorFixEventPositionEnabledEngineFeature then nil else UseGuiInsetResult,
		UseStateResult3, UseAnimatedBindingResult2_1, UseAnimatedBindingResult2
	})
	local UseCallbackResult3 = UseCallbackFunction(function(p2)
		-- upvalues: p1 (copy), UseStateResult1 (copy), UseRefResult2 (copy), UseCallbackResult2 (copy)
		if not p1 or not UseStateResult1 then return end
		if UseRefResult2 then
			UseRefResult2.current = true
		end
		UseCallbackResult2(p2, true)
	end, { p1, UseCallbackResult2, UseStateResult1 })
	local UseCallbackResult4 = UseCallbackFunction(function(p2)
		-- upvalues: p1 (copy), UseStateResult1 (copy), UseCallbackResult2 (copy), UseStateResult2_1 (copy), UseRefResult2 (copy), Callback (copy)
		if not p1 or not UseStateResult1 then return end
		UseCallbackResult2(p2, false)
		UseStateResult2_1(false)
		
		if UseRefResult2 and UseRefResult2.current and Callback then
			UseRefResult2.current = false
			Callback()
		end
	end, {
		p1,
		UseCallbackResult2,
		UseStateResult1,
		if UseRefResult2 then Callback else nil
	})
	UseEffectFunction(function()
		-- upvalues: p1 (copy), UseRefResult (copy), Current (copy), UseCallbackResult1 (copy)
		if not p1 then return end
		if UseRefResult.current ~= Current then
			UseRefResult.current = Current
			UseCallbackResult1()
		end
	end, { p1, Current, UseCallbackResult1 })
	
	if FFlagCapturesDragAreaExpandVerticalModule then
		UseEffectFunction(function()
			-- upvalues: UseRefResult1 (copy), p1 (copy), LastRightX (copy), UseCallbackResult1 (copy)
			local Current = assert(UseRefResult1, "rowStateRef is set when vertical expansion is enabled").current
			
			if p1 and Current.lastRightX ~= LastRightX then
				Current.lastRightX = LastRightX
				UseCallbackResult1()
			end
		end, { p1, LastRightX, UseCallbackResult1 })
	end
	UseEffectFunction(function()
		-- upvalues: p1 (copy), UseRefResult4 (copy), UseCallbackResult11 (copy), UseCallbackResult3 (copy), UseCallbackResult4 (copy), UseRefResult3 (copy), UseCallbackResult1 (copy), UseRefResult5 (copy)
		if not p1 then return end
		local List = {}
		
		if UseRefResult4.current ~= nil then
			table.insert(List, UseRefResult4.current.DragStart:Connect(UseCallbackResult11))
			table.insert(List, UseRefResult4.current.DragContinue:Connect(UseCallbackResult3))
			table.insert(List, UseRefResult4.current.DragEnd:Connect(UseCallbackResult4))
		end
		if UseRefResult3.current ~= nil then
			table.insert(List, UseRefResult3.current:GetPropertyChangedSignal("AbsoluteSize"):Connect(UseCallbackResult1))
		end
		if UseRefResult5.current ~= nil then
			table.insert(List, UseRefResult5.current:GetPropertyChangedSignal("AbsoluteSize"):Connect(UseCallbackResult1))
		end
		return function()
			-- upvalues: List (copy)
			for _, Connection in List do
				Connection:Disconnect()
			end
		end
	end, {
		p1,
		UseCallbackResult11,
		UseCallbackResult3,
		UseCallbackResult4,
		UseCallbackResult1
	})
	
	return {
		dragContainerRef = UseRefResult3,
		dragDetectorRef = UseRefResult4,
		dragItemAnchorPointBinding = UseAnimatedBindingResult,
		dragItemPositionBinding = UseAnimatedBindingResult1,
		dragItemRef = UseRefResult5,
		isItemHorizontal = UseStateResult3,
		screenshotButtonRef = UseRefResult7,
		snapDirection = UseStateResult4
	}
end