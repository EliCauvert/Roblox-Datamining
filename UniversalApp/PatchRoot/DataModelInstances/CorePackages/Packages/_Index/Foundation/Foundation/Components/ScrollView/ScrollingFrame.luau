local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local ReactOtterModule = require(Parent.ReactOtter)
local _ = require(Foundation.Components.Types)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local WithGuiObjectPropsModule = require(Foundation.Utility.withGuiObjectProps)
local UseCursorModule = require(Foundation.Providers.Cursor.useCursor)
local UseStyleTagsModule = require(Foundation.Providers.Style.useStyleTags)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local VisibilityModule = require(Foundation.Enums.Visibility)
local ControlStateModule = require(Foundation.Enums.ControlState)
local config = { frequency = 2 }
local config1 = { scrollBarVisibility = "Auto" }

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config1 (copy), WithGuiObjectPropsModule (copy), UseTokensModule (copy), UseStyleTagsModule (copy), ReactModule (copy), VisibilityModule (copy), UseCursorModule (copy), ReactOtterModule (copy), config (copy), ControlStateModule (copy)
	local ScrollFrame = nil
	local UseTokensModuleResult1 = nil
	local Shift400 = nil
	local UseRefResult = nil
	local Callback1 = nil
	local Callback = nil
	local CResult = ReactCompilerRuntimeModule.c(35)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config1)
	ScrollFrame = WithDefaultsModuleResult
	local Selection = WithDefaultsModuleResult.selection
	local CResultEntry = CResult[2]
	
	if CResult[1] ~= Selection then
		CResultEntry = WithGuiObjectPropsModule({ selection = ScrollFrame.selection }, {})
		CResult[1] = Selection
		CResult[2] = CResultEntry
	end
	local UseTokensModuleResult = UseTokensModule()
	UseTokensModuleResult1 = UseTokensModuleResult
	local UseStyleTagsModuleResult = UseStyleTagsModule(p1.tag)
	Shift400 = UseTokensModuleResult1.Color.Shift.Shift_400
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: ScrollFrame (ref), VisibilityModule (upval), UseTokensModuleResult1 (ref)
		return if ScrollFrame.scrollBarVisibility == VisibilityModule.None then 0 else UseTokensModuleResult1.Size.Size_150
	end, { ScrollFrame.scrollBarVisibility })
	local UseCursorModuleResult = UseCursorModule()
	UseRefResult = ReactModule.useRef(nil)
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(1)
	Callback1 = UseAnimatedBindingResult2
	local UseResult = ReactModule.useCallback(function(p2, Delay)
		-- upvalues: UseRefResult (ref), Callback1 (ref), ReactOtterModule (upval), Shift400 (ref), config (upval)
		if UseRefResult.current then
			task.cancel(UseRefResult.current)
		end
		if p2 then
			Callback1(ReactOtterModule.spring(Shift400.Transparency, config))
		end
		if Delay ~= nil then
			UseRefResult.current = task.delay(Delay, function()
				-- upvalues: Callback1 (upval), ReactOtterModule (upval), config (upval)
				Callback1(ReactOtterModule.spring(1, config))
			end)
		end
	end, { Shift400 })
	Callback = UseResult
	ReactModule.useEffect(function()
		-- upvalues: ScrollFrame (ref), Callback (ref), ControlStateModule (upval)
		if ScrollFrame.scrollBarVisibility == "None" then
			Callback(false, 0)
			
			return
		end
		if ScrollFrame.scrollBarVisibility == "Always" then
			Callback(true)
			
			return
		else
			Callback(ScrollFrame.controlState == ControlStateModule.Hover or (ScrollFrame.controlState == ControlStateModule.Selected or ScrollFrame.controlState == ControlStateModule.Pressed), if ScrollFrame.controlState == ControlStateModule.Default then 0 else nil)
		end
	end, {
		ScrollFrame.scrollBarVisibility,
		ScrollFrame.controlState
	})
	local AutomaticCanvasSize = WithDefaultsModuleResult.AutomaticCanvasSize
	local AutomaticSize = WithDefaultsModuleResult.AutomaticSize
	local CanvasSize = WithDefaultsModuleResult.CanvasSize
	local ClipsDescendants = WithDefaultsModuleResult.ClipsDescendants
	local HorizontalScrollBarInset = WithDefaultsModuleResult.HorizontalScrollBarInset
	local ScrollingDirection = WithDefaultsModuleResult.ScrollingDirection
	local ScrollingEnabled = WithDefaultsModuleResult.ScrollingEnabled
	local VerticalScrollBarInset = WithDefaultsModuleResult.VerticalScrollBarInset
	local OnAbsoluteCanvasSizeChanged = WithDefaultsModuleResult.onAbsoluteCanvasSizeChanged
	local OnAbsoluteWindowSizeChanged = WithDefaultsModuleResult.onAbsoluteWindowSizeChanged
	local OnCanvasPositionChanged1 = WithDefaultsModuleResult.onCanvasPositionChanged
	local ScrollBarVisibility = WithDefaultsModuleResult.scrollBarVisibility
	local NextSelectionDown = CResultEntry.NextSelectionDown
	local NextSelectionLeft = CResultEntry.NextSelectionLeft
	local NextSelectionRight = CResultEntry.NextSelectionRight
	local NextSelectionUp = CResultEntry.NextSelectionUp
	local Selectable = CResultEntry.Selectable
	local SelectionImageObject = CResultEntry.SelectionImageObject
	local SelectionOrder = CResultEntry.SelectionOrder
	local ShiftColor3 = UseTokensModuleResult.Color.Shift.Shift_400.Color3
	local CResultEntry1 = CResult[29]
	
	if CResult[3] ~= Ref or CResult[4] ~= AutomaticCanvasSize or CResult[5] ~= AutomaticSize or CResult[6] ~= CanvasSize or CResult[7] ~= ClipsDescendants or CResult[8] ~= HorizontalScrollBarInset or CResult[9] ~= ScrollingDirection or CResult[10] ~= ScrollingEnabled or CResult[11] ~= VerticalScrollBarInset or CResult[12] ~= OnAbsoluteCanvasSizeChanged or CResult[13] ~= OnAbsoluteWindowSizeChanged or CResult[14] ~= OnCanvasPositionChanged1 or CResult[15] ~= ScrollBarVisibility or CResult[16] ~= NextSelectionDown or CResult[17] ~= NextSelectionLeft or CResult[18] ~= NextSelectionRight or CResult[19] ~= NextSelectionUp or CResult[20] ~= Selectable or CResult[21] ~= SelectionImageObject or CResult[22] ~= SelectionOrder or CResult[23] ~= ShiftColor3 or CResult[24] ~= UseStyleTagsModuleResult or CResult[25] ~= UseMemoResult or CResult[26] ~= UseCursorModuleResult or CResult[27] ~= UseAnimatedBindingResult or CResult[28] ~= UseResult then
		CResultEntry1 = {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			AutomaticCanvasSize = ScrollFrame.AutomaticCanvasSize,
			CanvasSize = ScrollFrame.CanvasSize,
			ClipsDescendants = ScrollFrame.ClipsDescendants,
			ScrollingDirection = ScrollFrame.ScrollingDirection,
			ScrollingEnabled = ScrollFrame.ScrollingEnabled,
			ScrollBarImageColor3 = Shift400.Color3,
			ScrollBarImageTransparency = UseAnimatedBindingResult,
			ScrollBarThickness = UseMemoResult,
			VerticalScrollBarInset = ScrollFrame.VerticalScrollBarInset,
			HorizontalScrollBarInset = ScrollFrame.HorizontalScrollBarInset,
			AutomaticSize = ScrollFrame.AutomaticSize,
			Size = UDim2.fromScale(1, 1),
			Selectable = CResultEntry.Selectable,
			NextSelectionUp = CResultEntry.NextSelectionUp,
			NextSelectionDown = CResultEntry.NextSelectionDown,
			NextSelectionLeft = CResultEntry.NextSelectionLeft,
			NextSelectionRight = CResultEntry.NextSelectionRight,
			SelectionImageObject = CResultEntry.SelectionImageObject or UseCursorModuleResult,
			SelectionOrder = CResultEntry.SelectionOrder
		}
		local OnCanvasPositionChanged = nil
		
		if ScrollFrame.scrollBarVisibility == "Auto" then
			local OnCanvasPositionChanged2 = WithDefaultsModuleResult.onCanvasPositionChanged
			local v1: (any) -> () = CResult[32]
			
			if CResult[30] ~= OnCanvasPositionChanged2 or CResult[31] ~= UseResult then
				v1 = function(p2)
					-- upvalues: Callback (ref), ScrollFrame (ref)
					Callback(true, 3)
					
					if ScrollFrame.onCanvasPositionChanged then
						ScrollFrame.onCanvasPositionChanged(p2)
					end
				end
				
				CResult[30] = OnCanvasPositionChanged2
				CResult[31] = UseResult
				CResult[32] = v1
			end
			OnCanvasPositionChanged = v1
		else
			OnCanvasPositionChanged = ScrollFrame.onCanvasPositionChanged
		end
		CResultEntry1[ReactModule.Change.CanvasPosition] = OnCanvasPositionChanged
		CResultEntry1[ReactModule.Change.AbsoluteCanvasSize] = ScrollFrame.onAbsoluteCanvasSizeChanged
		CResultEntry1[ReactModule.Change.AbsoluteWindowSize] = ScrollFrame.onAbsoluteWindowSizeChanged
		CResultEntry1.ref = Ref
		CResultEntry1[ReactModule.Tag] = UseStyleTagsModuleResult
		CResult[3] = Ref
		CResult[4] = AutomaticCanvasSize
		CResult[5] = AutomaticSize
		CResult[6] = CanvasSize
		CResult[7] = ClipsDescendants
		CResult[8] = HorizontalScrollBarInset
		CResult[9] = ScrollingDirection
		CResult[10] = ScrollingEnabled
		CResult[11] = VerticalScrollBarInset
		CResult[12] = OnAbsoluteCanvasSizeChanged
		CResult[13] = OnAbsoluteWindowSizeChanged
		CResult[14] = OnCanvasPositionChanged1
		CResult[15] = ScrollBarVisibility
		CResult[16] = NextSelectionDown
		CResult[17] = NextSelectionLeft
		CResult[18] = NextSelectionRight
		CResult[19] = NextSelectionUp
		CResult[20] = Selectable
		CResult[21] = SelectionImageObject
		CResult[22] = SelectionOrder
		CResult[23] = ShiftColor3
		CResult[24] = UseStyleTagsModuleResult
		CResult[25] = UseMemoResult
		CResult[26] = UseCursorModuleResult
		CResult[27] = UseAnimatedBindingResult
		CResult[28] = UseResult
		CResult[29] = CResultEntry1
	end
	local Children = ScrollFrame.children
	local Children1 = WithDefaultsModuleResult.children
	local ScrollingFrame = CResult[35]
	
	if CResult[33] ~= Children1 or CResult[34] ~= CResultEntry1 then
		ScrollingFrame = ReactModule.createElement("ScrollingFrame", CResultEntry1, Children)
		CResult[33] = Children1
		CResult[34] = CResultEntry1
		CResult[35] = ScrollingFrame
	end
	return ScrollingFrame
end))