local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local BaseMenuModule = require(Foundation.Components.BaseMenu)
local PopoverModule = require(Foundation.Components.Popover)
local _ = require(Foundation.Components.Types)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local InputSizeModule = require(Foundation.Enums.InputSize)
local InputVariantModule = require(Foundation.Enums.InputVariant)
local PopoverAlignModule = require(Foundation.Enums.PopoverAlign)
local PopoverSideModule = require(Foundation.Enums.PopoverSide)
local RadiusModule = require(Foundation.Enums.Radius)
local DropdownControlModule = require(script.Parent.DropdownControl)
local MarkSelectedItemModule = require(script.Parent.markSelectedItem)
local config = {
	testId = "--foundation-dropdown",
	variant = InputVariantModule.Standard,
	width = UDim.new(0, 400),
	size = InputSizeModule.Medium
}
local Side = { offset = 5, position = PopoverSideModule.Bottom }

return ReactModule.memo(ReactModule.forwardRef(function(p1, p2)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), ReactModule (copy), MarkSelectedItemModule (copy), DropdownControlModule (copy), WithCommonPropsModule (copy), PopoverModule (copy), PopoverAlignModule (copy), Side (copy), RadiusModule (copy), BaseMenuModule (copy)
	local Gui = nil
	local Callback1 = nil
	local UseRefResult = nil
	local UseStateResult3 = nil
	local Callback = nil
	local Callback2 = nil
	local CResult = ReactCompilerRuntimeModule.c(31)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	Gui = WithDefaultsModuleResult
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	Callback1 = UseStateResult2
	UseRefResult = ReactModule.useRef(nil)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(nil)
	UseStateResult3 = UseStateResult1
	Callback = UseStateResult2_1
	local UseResult = ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult (ref), Callback (ref)
		UseRefResult.current = Current
		Callback(Current)
	end, {})
	local CResultEntry: () -> any = CResult[2]
	local CResultEntry1 = CResult[3]
	
	if CResult[1] ~= UseStateResult1 then
		CResultEntry = function()
			-- upvalues: UseStateResult3 (ref)
			return UseStateResult3
		end
		
		CResultEntry1 = { UseStateResult3 }
		CResult[1] = UseStateResult1
		CResult[2] = CResultEntry
		CResult[3] = CResultEntry1
	end
	ReactModule.useImperativeHandle(p2, CResultEntry, CResultEntry1)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(Gui.width)
	Callback2 = UseBindingResult2
	local MarkSelectedItemModuleResult, MarkSelectedItemModuleResult2 = MarkSelectedItemModule(Gui.items, Gui.value)
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: Callback1 (ref)
		Callback1(function(p3): boolean
			return not p3
		end)
	end, {})
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: Callback1 (ref)
		Callback1(false)
	end, {})
	local UseResult3 = ReactModule.useCallback(function(p3)
		-- upvalues: Callback1 (ref), Gui (ref)
		Callback1(false)
		Gui.onItemChanged(p3)
	end, { Gui.onItemChanged })
	Gui.onAbsoluteSizeChanged = ReactModule.useCallback(function(Frame)
		-- upvalues: p1 (copy), Callback2 (ref)
		if p1.onAbsoluteSizeChanged then
			p1.onAbsoluteSizeChanged(Frame)
		end
		Callback2(UDim.new(0, Frame.AbsoluteSize.X))
	end, { Callback2, p1.onAbsoluteSizeChanged })
	local CResultEntry2 = CResult[5]
	
	if CResult[4] ~= UseStateResult then
		CResultEntry2 = { isOpen = UseStateResult }
		CResult[4] = UseStateResult
		CResult[5] = CResultEntry2
	end
	local CResultEntry21 = CResult[11]
	
	if CResult[6] ~= WithDefaultsModuleResult or CResult[7] ~= UseStateResult or CResult[8] ~= UseResult or CResult[9] ~= MarkSelectedItemModuleResult2 or CResult[10] ~= UseResult1 then
		CResultEntry21 = ReactModule.createElement(DropdownControlModule, (WithCommonPropsModule(Gui, {
			variant = Gui.variant,
			onActivated = UseResult1,
			hasError = Gui.hasError,
			isDisabled = Gui.isDisabled,
			item = MarkSelectedItemModuleResult2,
			placeholder = Gui.placeholder,
			isMenuOpen = UseStateResult,
			width = Gui.width,
			size = Gui.size,
			label = Gui.label,
			hint = Gui.hint,
			inputRef = UseResult,
			Selectable = Gui.Selectable,
			NextSelectionUp = Gui.NextSelectionUp,
			NextSelectionDown = Gui.NextSelectionDown,
			NextSelectionLeft = Gui.NextSelectionLeft,
			NextSelectionRight = Gui.NextSelectionRight
		})))
		CResult[6] = WithDefaultsModuleResult
		CResult[7] = UseStateResult
		CResult[8] = UseResult
		CResult[9] = MarkSelectedItemModuleResult2
		CResult[10] = UseResult1
		CResult[11] = CResultEntry21
	end
	local CResultEntry3 = CResult[13]
	
	if CResult[12] ~= true then
		CResultEntry3 = ReactCompilerRuntimeModule.jsx(PopoverModule.Anchor, { anchorRef = UseRefResult })
		CResult[12] = true
		CResult[13] = CResultEntry3
	end
	local Selection = Gui.selection
	local SelectionGroup = Gui.selectionGroup
	local Selection1 = WithDefaultsModuleResult.selection
	local SelectionGroup1 = WithDefaultsModuleResult.selectionGroup
	local config1 = CResult[17]
	
	if CResult[14] ~= Selection1 or (CResult[15] ~= SelectionGroup1 or CResult[16] ~= UseResult2) then
		config1 = {
			hasArrow = false,
			align = PopoverAlignModule.End,
			side = Side,
			onPressedOutside = UseResult2,
			radius = RadiusModule.Medium,
			selection = Selection,
			selectionGroup = SelectionGroup
		}
		CResult[14] = Selection1
		CResult[15] = SelectionGroup1
		CResult[16] = UseResult2
		CResult[17] = config1
	end
	local Size = Gui.size
	local MaxHeight = Gui.maxHeight
	local ScrollingFrameRef = Gui.scrollingFrameRef
	local Text = ("" .. tostring(Gui.testId)) .. "--menu"
	local MaxHeight1 = WithDefaultsModuleResult.maxHeight
	local ScrollingFrameRef1 = WithDefaultsModuleResult.scrollingFrameRef
	local Size1 = WithDefaultsModuleResult.size
	local JsxResult = CResult[24]
	
	if CResult[18] ~= MaxHeight1 or (CResult[19] ~= ScrollingFrameRef1 or CResult[20] ~= Size1 or (CResult[21] ~= MarkSelectedItemModuleResult or CResult[22] ~= UseResult3 or CResult[23] ~= Text)) then
		JsxResult = ReactCompilerRuntimeModule.jsx(BaseMenuModule.Root, {
			couldGrow = true,
			size = Size,
			width = UseBindingResult,
			items = MarkSelectedItemModuleResult,
			maxHeight = MaxHeight,
			onActivated = UseResult3,
			radius = RadiusModule.Medium,
			scrollingFrameRef = ScrollingFrameRef,
			testId = Text
		})
		CResult[18] = MaxHeight1
		CResult[19] = ScrollingFrameRef1
		CResult[20] = Size1
		CResult[21] = MarkSelectedItemModuleResult
		CResult[22] = UseResult3
		CResult[23] = Text
		CResult[24] = JsxResult
	end
	local CResultEntry4 = CResult[27]
	
	if CResult[25] ~= config1 or CResult[26] ~= JsxResult then
		CResultEntry4 = ReactModule.createElement(PopoverModule.Content, config1, JsxResult)
		CResult[25] = config1
		CResult[26] = JsxResult
		CResult[27] = CResultEntry4
	end
	local Element = CResult[31]
	
	if CResult[28] ~= CResultEntry2 or (CResult[29] ~= CResultEntry21 or CResult[30] ~= CResultEntry4) then
		Element = ReactModule.createElement(PopoverModule.Root, CResultEntry2, {
			DropdownControl = CResultEntry21,
			Anchor = CResultEntry3,
			Menu = CResultEntry4
		})
		CResult[28] = CResultEntry2
		CResult[29] = CResultEntry21
		CResult[30] = CResultEntry4
		CResult[31] = Element
	end
	return Element
end))