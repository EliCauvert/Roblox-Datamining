local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local _ = require(Foundation.Components.Types)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local KnobModule = require(Foundation.Components.Knob)
local ViewModule = require(Foundation.Components.View)
local ColorNamespaceModule = require(Foundation.Enums.ColorNamespace)
local PresentationContextModule = require(Foundation.Providers.Style.PresentationContext)
local _ = require(Foundation.Enums.InputSize)
local CalculateSliderFractionModule = require(script.Parent.calculateSliderFraction)
local GetGuiInputPositionModule = require(script.Parent.getGuiInputPosition)
local config = { colorNamespace = ColorNamespaceModule.Inverse }
local list = { false }

return function(Frame: Frame)
	-- upvalues: ReactCompilerRuntimeModule (copy), ReactModule (copy), CalculateSliderFractionModule (copy), GetGuiInputPositionModule (copy), KnobModule (copy), WithCommonPropsModule (copy), ViewModule (copy), list (copy), config (copy), PresentationContextModule (copy)
	local UseRefResult = nil
	local CResult = ReactCompilerRuntimeModule.c(54)
	local Fraction = Frame.fraction
	UseRefResult = ReactModule.useRef(Fraction.getValue(Fraction))
	local CResultEntry: () -> () = CResult[3]
	
	if CResult[1] ~= Frame.fraction or CResult[2] ~= Frame.onDragStarted then
		CResultEntry = function()
			-- upvalues: UseRefResult (ref), Frame (copy)
			UseRefResult.current = Frame.fraction:getValue()
			
			if Frame.onDragStarted then
				Frame.onDragStarted()
			end
		end
		
		local OnDragStarted = Frame.onDragStarted
		CResult[1] = Frame.fraction
		CResult[2] = OnDragStarted
		CResult[3] = CResultEntry
	end
	local CResultEntry1: (any, any) -> () = CResult[8]
	
	if CResult[4] ~= Frame.getBounds or CResult[5] ~= Frame.isVertical or CResult[6] ~= Frame.onSeek or CResult[7] ~= Frame.trackRef then
		CResultEntry1 = function(_, p1)
			-- upvalues: Frame (copy), CalculateSliderFractionModule (upval), GetGuiInputPositionModule (upval), UseRefResult (ref)
			local Current = Frame.trackRef.current
			
			if not Current then return end
			local SliderFractionModule: number = CalculateSliderFractionModule(GetGuiInputPositionModule(p1, Current), Current, Frame.isVertical)
			local Bounds, Bounds2 = Frame.getBounds()
			local ClampedValue = math.clamp(SliderFractionModule, Bounds, Bounds2)
			
			if ClampedValue ~= UseRefResult.current then
				UseRefResult.current = ClampedValue
				Frame.onSeek(ClampedValue)
			end
		end
		
		local IsVertical = Frame.isVertical
		local OnSeek = Frame.onSeek
		local TrackRef = Frame.trackRef
		CResult[4] = Frame.getBounds
		CResult[5] = IsVertical
		CResult[6] = OnSeek
		CResult[7] = TrackRef
		CResult[8] = CResultEntry1
	end
	local CResultEntry2: () -> () = CResult[10]
	
	if CResult[9] ~= Frame.onDragEnded then
		CResultEntry2 = function()
			-- upvalues: Frame (copy)
			if Frame.onDragEnded then
				Frame.onDragEnded()
			end
		end
		
		CResult[9] = Frame.onDragEnded
		CResult[10] = CResultEntry2
	end
	local Fraction1 = Frame.fraction
	local CResultEntry3 = CResult[13]
	
	if CResult[11] ~= Frame.fraction or CResult[12] ~= Frame.isVertical then
		local MapFunction = Fraction1.map
		local CResultEntry4: (number) -> UDim2 = CResult[15]
		
		if CResult[14] ~= Frame.isVertical then
			CResultEntry4 = function(XScale: number): UDim2
				-- upvalues: Frame (copy)
				return if Frame.isVertical then UDim2.fromScale(0.5, 1 - XScale) else UDim2.fromScale(XScale, 0.5)
			end
			
			CResult[14] = Frame.isVertical
			CResult[15] = CResultEntry4
		end
		CResultEntry3 = MapFunction(Fraction1, CResultEntry4)
		local IsVertical = Frame.isVertical
		CResult[11] = Frame.fraction
		CResult[12] = IsVertical
		CResult[13] = CResultEntry3
	end
	local _Vector2 = nil
	if Frame.isContained then
		local Fraction2 = Frame.fraction
		local CResultEntry5 = CResult[18]
		
		if CResult[16] ~= Frame.fraction or CResult[17] ~= Frame.isVertical then
			local MapFunction1 = Fraction2.map
			local CResultEntry6: (number) -> Vector2 = CResult[20]
			
			if CResult[19] ~= Frame.isVertical then
				CResultEntry6 = function(X: number): Vector2
					-- upvalues: Frame (copy)
					return if Frame.isVertical then Vector2.new(0.5, 1 - X) else Vector2.new(X, 0.5)
				end
				
				CResult[19] = Frame.isVertical
				CResult[20] = CResultEntry6
			end
			CResultEntry5 = MapFunction1(Fraction2, CResultEntry6)
			local IsVertical = Frame.isVertical
			CResult[16] = Frame.fraction
			CResult[17] = IsVertical
			CResult[18] = CResultEntry5
		end
		_Vector2 = CResultEntry5
	else
		_Vector2 = Vector2.new(0.5, 0.5)
	end
	local Knob = nil
	if Frame.knobAppearance then
		local Size = Frame.knobAppearance.size
		local Style = Frame.knobAppearance.style
		local Stroke = Frame.knobAppearance.stroke
		local HasShadow = Frame.knobAppearance.hasShadow
		local Text = ("" .. tostring(Frame.testId)) .. "--knob"
		local HasShadow1 = Frame.knobAppearance.hasShadow
		local Size1 = Frame.knobAppearance.size
		local Stroke1 = Frame.knobAppearance.stroke
		local Style1 = Frame.knobAppearance.style
		local CResultEntry7 = CResult[26]
		
		if CResult[21] ~= HasShadow1 or CResult[22] ~= Size1 or CResult[23] ~= Stroke1 or CResult[24] ~= Style1 or CResult[25] ~= Text then
			CResultEntry7 = ReactCompilerRuntimeModule.jsx(KnobModule, {
				size = Size,
				style = Style,
				stroke = Stroke,
				hasShadow = HasShadow,
				testId = Text
			})
			CResult[21] = HasShadow1
			CResult[22] = Size1
			CResult[23] = Stroke1
			CResult[24] = Style1
			CResult[25] = Text
			CResult[26] = CResultEntry7
		end
		Knob = CResultEntry7
	else
		Knob = nil
	end
	local AnchorPoint = Frame.AnchorPoint or _Vector2
	local Position = Frame.Position or CResultEntry3
	local ZIndex = Frame.ZIndex or 2
	local Visible = Frame.Visible
	local LayoutOrder = Frame.LayoutOrder
	local OnAbsoluteSizeChanged = Frame.onAbsoluteSizeChanged
	local OnAbsolutePositionChanged = Frame.onAbsolutePositionChanged
	local TestId = Frame.testId
	local CResultEntry8 = CResult[35]
	
	if CResult[27] ~= Frame.LayoutOrder or CResult[28] ~= Frame.Visible or CResult[29] ~= Frame.onAbsolutePositionChanged or CResult[30] ~= Frame.onAbsoluteSizeChanged or CResult[31] ~= Frame.testId or CResult[32] ~= AnchorPoint or CResult[33] ~= Position or CResult[34] ~= ZIndex then
		CResultEntry8 = {
			AnchorPoint = AnchorPoint,
			Position = Position,
			ZIndex = ZIndex,
			Visible = Visible,
			LayoutOrder = LayoutOrder,
			onAbsoluteSizeChanged = OnAbsoluteSizeChanged,
			onAbsolutePositionChanged = OnAbsolutePositionChanged,
			testId = TestId
		}
		local Visible1 = Frame.Visible
		local OnAbsolutePositionChanged1 = Frame.onAbsolutePositionChanged
		local OnAbsoluteSizeChanged1 = Frame.onAbsoluteSizeChanged
		local TestId1 = Frame.testId
		CResult[27] = Frame.LayoutOrder
		CResult[28] = Visible1
		CResult[29] = OnAbsolutePositionChanged1
		CResult[30] = OnAbsoluteSizeChanged1
		CResult[31] = TestId1
		CResult[32] = AnchorPoint
		CResult[33] = Position
		CResult[34] = ZIndex
		CResult[35] = CResultEntry8
	end
	local CResultEntry9 = CResult[37]
	
	if CResult[36] ~= CResultEntry8 then
		CResultEntry9 = WithCommonPropsModule(CResultEntry8, { tag = "size-0-0 auto-xy" })
		CResult[36] = CResultEntry8
		CResult[37] = CResultEntry9
	end
	local Text = ("" .. tostring(Frame.testId)) .. "--drag-target"
	local DragDetector = nil
	
	if Frame.isDragEnabled == false then
		DragDetector = nil
	else
		local CResultEntry10 = CResult[42]
		
		if CResult[38] ~= Frame.isDisabled or CResult[39] ~= CResultEntry or CResult[40] ~= CResultEntry1 or CResult[41] ~= CResultEntry2 then
			CResultEntry10 = ReactCompilerRuntimeModule.jsx("UIDragDetector", {
				DragStyle = Enum.UIDragDetectorDragStyle.Scriptable,
				[ReactModule.Event.DragStart] = CResultEntry,
				[ReactModule.Event.DragContinue] = CResultEntry1,
				[ReactModule.Event.DragEnd] = CResultEntry2,
				Enabled = not Frame.isDisabled
			})
			CResult[38] = Frame.isDisabled
			CResult[39] = CResultEntry
			CResult[40] = CResultEntry1
			CResult[41] = CResultEntry2
			CResult[42] = CResultEntry10
		end
		DragDetector = CResultEntry10
	end
	local CResultEntry11 = CResult[45]
	
	if CResult[43] ~= Text or CResult[44] ~= DragDetector then
		CResultEntry11 = ReactCompilerRuntimeModule.jsx(ViewModule, { tag = "size-full", ZIndex = 2, testId = Text }, { DragDetector = DragDetector })
		CResult[43] = Text
		CResult[44] = DragDetector
		CResult[45] = CResultEntry11
	end
	local Knob2 = nil
	if Frame.knob then
		local Text1 = ("" .. tostring(Frame.testId)) .. "--custom-knob"
		local Knob1 = Frame.knob
		local CResultEntry12 = CResult[50]
		
		if CResult[48] ~= Frame.knob or CResult[49] ~= Text1 then
			CResultEntry12 = ReactCompilerRuntimeModule.jsx(ViewModule, { tag = "size-0-0 auto-xy", testId = Text1 }, Knob1)
			CResult[48] = Frame.knob
			CResult[49] = Text1
			CResult[50] = CResultEntry12
		end
		Knob2 = CResultEntry12
	else
		local Entry = list[1]
		
		if Entry == false then
			Entry = { value = config }
			list[1] = Entry
		end
		local CResultEntry12 = CResult[47]
		
		if CResult[46] ~= Knob then
			CResultEntry12 = ReactModule.createElement(PresentationContextModule.Provider, Entry, { Knob = Knob })
			CResult[46] = Knob
			CResult[47] = CResultEntry12
		end
		Knob2 = CResultEntry12
	end
	local CResultEntry13 = CResult[54]
	
	if CResult[51] ~= CResultEntry9 or CResult[52] ~= CResultEntry11 or CResult[53] ~= Knob2 then
		CResultEntry13 = ReactModule.createElement(ViewModule, CResultEntry9, { DragTarget = CResultEntry11, Knob = Knob2 })
		CResult[51] = CResultEntry9
		CResult[52] = CResultEntry11
		CResult[53] = Knob2
		CResult[54] = CResultEntry13
	end
	return CResultEntry13
end