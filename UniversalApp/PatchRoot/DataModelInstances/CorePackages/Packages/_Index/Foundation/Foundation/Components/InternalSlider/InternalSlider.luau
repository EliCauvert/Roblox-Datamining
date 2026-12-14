local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local ConstantsModule = require(Foundation.Constants)
local FlagsModule = require(Foundation.Utility.Flags)
local InputModeModule = require(Foundation.Utility.Input.InputMode)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseLastInputModeModule = require(Foundation.Utility.Input.useLastInputMode)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local CursorTypeModule = require(Foundation.Enums.CursorType)
local InputSizeModule = require(Foundation.Enums.InputSize)
local OrientationModule = require(Foundation.Enums.Orientation)
local StateLayerAffordanceModule = require(Foundation.Enums.StateLayerAffordance)
local VisibilityModule = require(Foundation.Enums.Visibility)
local CursorComponentModule = require(Foundation.Providers.Cursor.CursorComponent)
local PresentationContextModule = require(Foundation.Providers.Style.PresentationContext)
local GetKnobSizeModule = require(Foundation.Components.Knob.getKnobSize)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local SizeAnchorModule = require(script.Parent.SizeAnchor)
local SliderThumbModule = require(script.Parent.SliderThumb)
local GetKnobVisibilityModule = require(script.Parent.getKnobVisibility)
local UseSliderCaptureModule = require(script.Parent.useSliderCapture)
local UseSliderPointerDragModule = require(script.Parent.useSliderPointerDrag)
local UseSliderThumbsModule = require(script.Parent.useSliderThumbs)
local config = {
	isDisabled = false,
	isContained = false,
	testId = "--foundation-internal-slider",
	range = NumberRange.new(0, 1),
	size = InputSizeModule.Medium,
	width = UDim.new(1, 0),
	orientation = OrientationModule.Horizontal,
	knobVisibility = VisibilityModule.Auto
}
local SelectionGroup = {
	SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
	SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
	SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
	SelectionBehaviorDown = Enum.SelectionBehavior.Stop
}
local config1 = {
	SelectionBehaviorLeft = Enum.SelectionBehavior.Escape,
	SelectionBehaviorRight = Enum.SelectionBehavior.Escape,
	SelectionBehaviorUp = Enum.SelectionBehavior.Escape,
	SelectionBehaviorDown = Enum.SelectionBehavior.Escape
}
local _Vector2 = Vector2.new(0.5, 0.5)

local function noop() end

local function getFullBounds()
	return 0, 1
end

local Elements = {
	false,
	false,
	function(Vector): UDim2
		return UDim2.fromScale(Vector.X, Vector.Y)
	end,
	{ Selectable = true }
}

return ReactModule.forwardRef(function(p1, p2)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), OrientationModule (copy), UseTokensModule (copy), PresentationContextModule (copy), UseLastInputModeModule (copy), ReactModule (copy), GetKnobSizeModule (copy), UseSliderThumbsModule (copy), UseSliderCaptureModule (copy), UseSliderPointerDragModule (copy), InputModeModule (copy), GetKnobVisibilityModule (copy), Elements (copy), StateLayerAffordanceModule (copy), CursorTypeModule (copy), FlagsModule (copy), SizeAnchorModule (copy), ViewModule (copy), _Vector2 (copy), SelectionGroup (copy), noop (copy), CursorComponentModule (copy), SliderThumbModule (copy), getFullBounds (copy), ConstantsModule (copy), config1 (copy), WithCommonPropsModule (copy)
	local WithDefaultsModuleResult = nil
	local UseRefResult = nil
	local UseRefResult1 = nil
	local UseResult = nil
	local Callback = nil
	local UseResult1 = nil
	local UseSliderThumbsModuleResult = nil
	local UseSliderPointerDragModuleResult = nil
	local CResult = ReactCompilerRuntimeModule.c(2)
	WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	local IsOrientationMatch = WithDefaultsModuleResult.orientation == OrientationModule.Vertical
	local UseTokensModuleResult = UseTokensModule()
	local UsePresentationContextResult = PresentationContextModule.usePresentationContext()
	local UseLastInputModeModuleResult = UseLastInputModeModule()
	UseRefResult = ReactModule.useRef(nil)
	ReactModule.useImperativeHandle(p2, function()
		-- upvalues: UseRefResult (ref)
		return UseRefResult.current
	end, {})
	local KnobSizeModule = GetKnobSizeModule(UseTokensModuleResult, WithDefaultsModuleResult.size)
	UseRefResult1 = ReactModule.useRef(Vector2.new(KnobSizeModule.X.Offset, KnobSizeModule.Y.Offset))
	UseResult = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (ref), UseRefResult1 (ref)
		local Current = UseRefResult.current
		
		return if Current and Current.AbsoluteSize.X > 0 and Current.AbsoluteSize.Y > 0 then UseRefResult1.current / Current.AbsoluteSize else Vector2.zero
	end, {})
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(Vector2.zero)
	Callback = UseBindingResult2
	UseResult1 = ReactModule.useCallback(function()
		-- upvalues: Callback (ref), UseResult (ref)
		Callback(UseResult())
	end, { UseResult })
	local UseResult2 = ReactModule.useCallback(function(Frame)
		-- upvalues: UseRefResult1 (ref), UseResult1 (ref)
		UseRefResult1.current = Frame.AbsoluteSize
		UseResult1()
	end, { UseResult1 })
	local UseResult3 = ReactModule.useCallback(function(p3)
		-- upvalues: UseResult1 (ref), WithDefaultsModuleResult (ref)
		UseResult1()
		
		if WithDefaultsModuleResult.onAbsoluteSizeChanged then
			WithDefaultsModuleResult.onAbsoluteSizeChanged(p3)
		end
	end, {
		UseResult1,
		WithDefaultsModuleResult.onAbsoluteSizeChanged
	})
	UseSliderThumbsModuleResult = UseSliderThumbsModule({
		thumbs = WithDefaultsModuleResult.thumbs,
		range = WithDefaultsModuleResult.range,
		step = WithDefaultsModuleResult.step,
		onValueChanged = WithDefaultsModuleResult.onValueChanged,
		knobScale = UseBindingResult,
		getKnobScale = UseResult,
		isVertical = IsOrientationMatch,
		isContained = WithDefaultsModuleResult.isContained
	})
	local UseSliderCaptureModuleResult = UseSliderCaptureModule({
		thumbs = WithDefaultsModuleResult.thumbs,
		rootRef = UseRefResult,
		range = WithDefaultsModuleResult.range,
		step = WithDefaultsModuleResult.step,
		isVertical = IsOrientationMatch,
		isDisabled = WithDefaultsModuleResult.isDisabled,
		lastInputMode = UseLastInputModeModuleResult,
		updateThumbValue = UseSliderThumbsModuleResult.updateThumbValue,
		clampToNeighbors = UseSliderThumbsModuleResult.clampToNeighbors,
		onCaptureStarted = WithDefaultsModuleResult.onDragStarted,
		onCaptureEnded = WithDefaultsModuleResult.onDragEnded
	})
	UseSliderPointerDragModuleResult = UseSliderPointerDragModule({
		thumbs = WithDefaultsModuleResult.thumbs,
		rootRef = UseRefResult,
		isVertical = IsOrientationMatch,
		getThumbTrackFraction = UseSliderThumbsModuleResult.getThumbTrackFraction,
		seekThumbToTrackFraction = UseSliderThumbsModuleResult.seekThumbToTrackFraction,
		setActiveIndex = UseSliderCaptureModuleResult.setActiveIndex,
		onDragStarted = WithDefaultsModuleResult.onDragStarted,
		onDragEnded = WithDefaultsModuleResult.onDragEnded
	})
	local IsSelected = UseLastInputModeModuleResult == InputModeModule.Directional and UseSliderCaptureModuleResult.isSelected
	local IsNotUseLastInputModeModuleResultMatch = UseLastInputModeModuleResult ~= InputModeModule.Directional
	local KnobVisibilityModule = GetKnobVisibilityModule({
		knobVisibility = WithDefaultsModuleResult.knobVisibility,
		controlState = UseSliderCaptureModuleResult.controlState,
		isDisabled = WithDefaultsModuleResult.isDisabled,
		isSelected = UseSliderCaptureModuleResult.isSelected,
		isDragging = UseSliderPointerDragModuleResult.draggedIndex ~= nil
	})
	local _UDim = UDim.new(0, KnobSizeModule.X.Offset)
	local _UDim2: UDim2 = if IsOrientationMatch then UDim2.new(_UDim, WithDefaultsModuleResult.width) else UDim2.new(WithDefaultsModuleResult.width, _UDim)
	local Element = Elements[1]
	
	if Element == false then
		Element = { affordance = StateLayerAffordanceModule.None }
		Elements[1] = Element
	end
	local config2 = {
		Size = UDim2.fromScale(1, 1),
		stateLayer = Element,
		cursor = if UseSliderCaptureModuleResult.isCaptured then CursorTypeModule.Invisible else nil,
		onStateChanged = UseSliderCaptureModuleResult.onStateChanged,
		isDisabled = WithDefaultsModuleResult.isDisabled,
		ref = UseSliderCaptureModuleResult.focusTargetRef,
		ZIndex = 0,
		testId = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--focus-target"
	}
	local UIDragDetector = if IsSelected then nil else ReactCompilerRuntimeModule.jsx("UIDragDetector", {
		DragStyle = Enum.UIDragDetectorDragStyle.Scriptable,
		[ReactModule.Event.DragStart] = UseSliderPointerDragModuleResult.onTrackDragStarted,
		[ReactModule.Event.DragContinue] = UseSliderPointerDragModuleResult.onTrackDrag,
		[ReactModule.Event.DragEnd] = UseSliderPointerDragModuleResult.onTrackDragEnded,
		SelectionModeDragSpeed = UDim2.new(),
		Enabled = not WithDefaultsModuleResult.isDisabled
	})
	local SizeAnchor = nil
	
	if FlagsModule.FoundationSliderAutoSizeFix then
		local Element1 = Elements[2]
		
		if Element1 == false then
			Element1 = ReactModule.createElement(SizeAnchorModule, nil)
			Elements[2] = Element1
		end
		SizeAnchor = Element1
	else
		SizeAnchor = nil
	end
	local JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, config2, { DragDetector = UIDragDetector, SizeAnchor = SizeAnchor })
	local Element2 = ReactModule.createElement(ReactModule.Fragment, nil, if WithDefaultsModuleResult.renderTrack then WithDefaultsModuleResult.renderTrack(UseSliderThumbsModuleResult.span) else WithDefaultsModuleResult.children)
	local JsxResult1 = nil
	
	if UseSliderCaptureModuleResult.isCaptured then
		local CResultEntry = CResult[2]
		
		if CResult[1] ~= true then
			CResultEntry = UseBindingResult.map(UseBindingResult, Elements[3])
			CResult[1] = true
			CResult[2] = CResultEntry
		end
		JsxResult1 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			ZIndex = 3,
			Size = CResultEntry,
			AnchorPoint = _Vector2,
			Position = UseSliderThumbsModuleResult.positions[UseSliderCaptureModuleResult.activeThumbIndex],
			selection = Elements[4],
			selectionGroup = SelectionGroup,
			cursor = CursorTypeModule.Invisible,
			onStateChanged = noop,
			ref = UseSliderCaptureModuleResult.captureTargetRef,
			testId = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--selection-cursor"
		}, {
			Cursor = ReactCompilerRuntimeModule.jsx(CursorComponentModule, {
				isVisible = true,
				cornerRadius = UDim.new(0.5, 0),
				offset = UseTokensModuleResult.Padding.XSmall,
				borderWidth = UseTokensModuleResult.Stroke.Thicker,
				colorNamespace = UsePresentationContextResult.colorNamespace
			})
		})
	else
		JsxResult1 = nil
	end
	local config3 = {
		FocusTarget = JsxResult,
		Track = Element2,
		SelectionCursor = JsxResult1
	}
	
	for i, thumb in WithDefaultsModuleResult.thumbs do
		config3["Thumb" .. tostring(i)] = ReactCompilerRuntimeModule.jsx(SliderThumbModule, {
			trackRef = UseRefResult,
			fraction = UseSliderThumbsModuleResult.trackFractions[i],
			isVertical = IsOrientationMatch,
			AnchorPoint = _Vector2,
			Position = UseSliderThumbsModuleResult.positions[i],
			Visible = KnobVisibilityModule,
			isDisabled = WithDefaultsModuleResult.isDisabled,
			isDragEnabled = IsNotUseLastInputModeModuleResultMatch,
			knob = WithDefaultsModuleResult.renderThumb(i, {
				isVisible = KnobVisibilityModule,
				isDragging = UseSliderPointerDragModuleResult.draggedIndex == i
			}),
			onSeek = function(p3)
				-- upvalues: UseSliderThumbsModuleResult (ref), i (copy)
				UseSliderThumbsModuleResult.seekThumbToTrackFraction(i, p3)
			end,
			getBounds = getFullBounds,
			onDragStarted = function()
				-- upvalues: UseSliderPointerDragModuleResult (ref), i (copy)
				UseSliderPointerDragModuleResult.onThumbDragStarted(i)
			end,
			onDragEnded = UseSliderPointerDragModuleResult.onThumbDragEnded,
			onAbsoluteSizeChanged = UseResult2,
			testId = thumb.testId
		})
	end
	local WithCommonPropsModuleResult = WithCommonPropsModule(WithDefaultsModuleResult, {
		Size = _UDim2,
		GroupTransparency = if WithDefaultsModuleResult.isDisabled then ConstantsModule.DISABLED_TRANSPARENCY else nil,
		selectionGroup = if UseSliderCaptureModuleResult.isCaptured then SelectionGroup else config1,
		ref = UseRefResult
	})
	WithCommonPropsModuleResult.onAbsoluteSizeChanged = UseResult3
	
	return ReactModule.createElement(ViewModule, WithCommonPropsModuleResult, config3)
end)