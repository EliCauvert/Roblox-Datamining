local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local IconVariant = require(Parent.BuilderIcons).IconVariant
local ConstantsModule = require(Foundation.Constants)
local FlagsModule = require(Foundation.Utility.Flags)
local PresentationContextModule = require(Foundation.Providers.Style.PresentationContext)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local AccessoryModule = require(script.Parent.Accessory)
local IconPositionModule = require(Foundation.Enums.IconPosition)
local ColorNamespaceModule = require(Foundation.Enums.ColorNamespace)
local StateLayerModeModule = require(Foundation.Enums.StateLayerMode)
local _ = require(Foundation.Enums.CursorType)
local ChipSizeModule = require(Foundation.Enums.ChipSize)
local ChipVariantModule = require(Foundation.Enums.ChipVariant)
local UseChipVariantsModule = require(script.Parent.useChipVariants)
local config = {
	isChecked = false,
	Selectable = true,
	isDisabled = false,
	testId = "--foundation-chip",
	size = ChipSizeModule.Medium,
	variant = ChipVariantModule.Standard
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), UseTokensModule (copy), IconPositionModule (copy), IconVariant (copy), ReactModule (copy), FlagsModule (copy), UseChipVariantsModule (copy), ColorNamespaceModule (copy), StateLayerModeModule (copy), ConstantsModule (copy), WithCommonPropsModule (copy), AccessoryModule (copy), TextModule (copy), PresentationContextModule (copy), ViewModule (copy)
	local Gui = nil
	local CResult = ReactCompilerRuntimeModule.c(52)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	Gui = WithDefaultsModuleResult
	local UseTokensModuleResult = UseTokensModule()
	local UseMemoResult, UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: Gui (ref), IconPositionModule (upval), IconVariant (upval)
		local Leading = Gui.leading
		local Trailing = Gui.trailing
		
		if Gui.icon ~= nil then
			if typeof(Gui.icon) == "string" then
				Leading = { iconName = Gui.icon }
			else
				local config = { iconName = Gui.icon.name }
				
				if Gui.icon.position == IconPositionModule.Left then
					Leading = config
				else
					Trailing = config
				end
			end
		end
		if typeof(Leading) == "table" and Leading.isCircular then
			Leading.iconVariant = IconVariant.Filled
		end
		if typeof(Trailing) == "table" and Trailing.isCircular then
			Trailing.iconVariant = IconVariant.Filled
		end
		return Leading, Trailing
	end, { Gui.leading, Gui.icon, Gui.trailing })
	local IsNotTextMatch: boolean = Gui.text ~= nil and Gui.text ~= ""
	local IsIconOnly = if FlagsModule.FoundationFixChipAccessoryLayout then not IsNotTextMatch and UseMemoResult == nil ~= (UseMemoResult2 == nil) else nil
	local UseChipVariantsModuleResult = UseChipVariantsModule(UseTokensModuleResult, Gui.size, Gui.variant, Gui.isChecked, UseMemoResult ~= nil, UseMemoResult2 ~= nil)
	local Floored = math.floor(UseTokensModuleResult.Stroke.Thicker)
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: Gui (ref), ColorNamespaceModule (upval)
		return {
			isIconSize = true,
			colorNamespace = if Gui.isChecked then ColorNamespaceModule.Inverse else ColorNamespaceModule.Color
		}
	end, { Gui.isChecked })
	local Circle = UseTokensModuleResult.Radius.Circle
	local BackgroundStyle = UseChipVariantsModuleResult.chip.backgroundStyle
	local Padding = UseChipVariantsModuleResult.chip.padding
	local Tag = UseChipVariantsModuleResult.chip.tag
	local CResultEntry = CResult[8]
	
	if CResult[1] ~= Ref or CResult[2] ~= WithDefaultsModuleResult or CResult[3] ~= Circle or CResult[4] ~= BackgroundStyle or CResult[5] ~= Padding or CResult[6] ~= Tag or CResult[7] ~= Floored then
		local IsDisabled = Gui.isDisabled
		local Selectable = not Gui.isDisabled and Gui.Selectable
		local NextSelectionUp = Gui.NextSelectionUp
		local NextSelectionDown = Gui.NextSelectionDown
		local NextSelectionLeft = Gui.NextSelectionLeft
		local NextSelectionRight = Gui.NextSelectionRight
		local NextSelectionDown1 = WithDefaultsModuleResult.NextSelectionDown
		local NextSelectionLeft1 = WithDefaultsModuleResult.NextSelectionLeft
		local NextSelectionRight1 = WithDefaultsModuleResult.NextSelectionRight
		local NextSelectionUp1 = WithDefaultsModuleResult.NextSelectionUp
		local CResultEntry1 = CResult[14]
		
		if CResult[9] ~= NextSelectionDown1 or CResult[10] ~= NextSelectionLeft1 or CResult[11] ~= NextSelectionRight1 or CResult[12] ~= NextSelectionUp1 or CResult[13] ~= Selectable then
			CResultEntry1 = {
				Selectable = Selectable,
				NextSelectionUp = NextSelectionUp,
				NextSelectionDown = NextSelectionDown,
				NextSelectionLeft = NextSelectionLeft,
				NextSelectionRight = NextSelectionRight
			}
			CResult[9] = NextSelectionDown1
			CResult[10] = NextSelectionLeft1
			CResult[11] = NextSelectionRight1
			CResult[12] = NextSelectionUp1
			CResult[13] = Selectable
			CResult[14] = CResultEntry1
		end
		local OnActivated = Gui.onActivated
		local StateLayer = nil
		
		if Gui.isChecked then
			local CResultEntry3 = CResult[16]
			
			if CResult[15] ~= true then
				CResultEntry3 = { mode = StateLayerModeModule.Inverse }
				CResult[15] = true
				CResult[16] = CResultEntry3
			end
			StateLayer = CResultEntry3
		else
			StateLayer = nil
		end
		local BackgroundStyle1 = UseChipVariantsModuleResult.chip.backgroundStyle
		local Padding1 = UseChipVariantsModuleResult.chip.padding
		local _UDim = UDim.new(0, UseTokensModuleResult.Radius.Circle)
		local ScaledFloored = Floored * 2
		local CResultEntry4 = CResult[20]
		
		if CResult[17] ~= Floored or CResult[18] ~= _UDim or CResult[19] ~= ScaledFloored then
			CResultEntry4 = {
				radius = _UDim,
				offset = ScaledFloored,
				borderWidth = Floored
			}
			CResult[17] = Floored
			CResult[18] = _UDim
			CResult[19] = ScaledFloored
			CResult[20] = CResultEntry4
		end
		CResultEntry = WithCommonPropsModule(Gui, {
			isDisabled = IsDisabled,
			selection = CResultEntry1,
			onActivated = OnActivated,
			stateLayer = StateLayer,
			backgroundStyle = BackgroundStyle1,
			padding = Padding1,
			cursor = CResultEntry4,
			tag = UseChipVariantsModuleResult.chip.tag,
			ref = Ref,
			GroupTransparency = if Gui.isDisabled then ConstantsModule.DISABLED_TRANSPARENCY else 0
		})
		CResult[1] = Ref
		CResult[2] = WithDefaultsModuleResult
		CResult[3] = Circle
		CResult[4] = BackgroundStyle
		CResult[5] = Padding
		CResult[6] = Tag
		CResult[7] = Floored
		CResult[8] = CResultEntry
	end
	local CResultEntry2 = CResult[22]
	
	if CResult[21] ~= UseMemoResult1 then
		CResultEntry2 = { value = UseMemoResult1 }
		CResult[21] = UseMemoResult1
		CResult[22] = CResultEntry2
	end
	local Leading = nil
	if UseMemoResult then
		local Size2 = Gui.size
		local BackgroundStyle2 = UseChipVariantsModuleResult.chip.backgroundStyle
		local ContentStyle = UseChipVariantsModuleResult.text.contentStyle
		local IsDisabled2 = Gui.isDisabled
		local Text = ("" .. tostring(Gui.testId)) .. "--leading-accessory"
		local IsDisabled3 = WithDefaultsModuleResult.isDisabled
		local Size3 = WithDefaultsModuleResult.size
		local CResultEntry5 = CResult[30]
		
		if CResult[23] ~= IsDisabled3 or CResult[24] ~= Size3 or CResult[25] ~= UseMemoResult or CResult[26] ~= IsIconOnly or CResult[27] ~= BackgroundStyle2 or CResult[28] ~= ContentStyle or CResult[29] ~= Text then
			CResultEntry5 = ReactCompilerRuntimeModule.jsx(AccessoryModule, {
				isLeading = true,
				config = UseMemoResult,
				size = Size2,
				chipBackgroundStyle = BackgroundStyle2,
				contentStyle = ContentStyle,
				isDisabled = IsDisabled2,
				isIconOnly = IsIconOnly,
				testId = Text
			})
			CResult[23] = IsDisabled3
			CResult[24] = Size3
			CResult[25] = UseMemoResult
			CResult[26] = IsIconOnly
			CResult[27] = BackgroundStyle2
			CResult[28] = ContentStyle
			CResult[29] = Text
			CResult[30] = CResultEntry5
		end
		Leading = CResultEntry5
	else
		Leading = nil
	end
	local Text3 = nil
	if IsNotTextMatch then
		local Text = Gui.text
		local ContentStyle = UseChipVariantsModuleResult.text.contentStyle
		local Tag1 = UseChipVariantsModuleResult.text.tag
		local Padding2 = UseChipVariantsModuleResult.text.padding
		local Text1 = ("" .. tostring(Gui.testId)) .. "--text"
		local Text2 = WithDefaultsModuleResult.text
		local CResultEntry6 = CResult[36]
		
		if CResult[31] ~= Text2 or CResult[32] ~= ContentStyle or CResult[33] ~= Padding2 or CResult[34] ~= Tag1 or CResult[35] ~= Text1 then
			CResultEntry6 = ReactCompilerRuntimeModule.jsx(TextModule, {
				LayoutOrder = 2,
				Text = Text,
				textStyle = ContentStyle,
				tag = Tag1,
				padding = Padding2,
				testId = Text1
			})
			CResult[31] = Text2
			CResult[32] = ContentStyle
			CResult[33] = Padding2
			CResult[34] = Tag1
			CResult[35] = Text1
			CResult[36] = CResultEntry6
		end
		Text3 = CResultEntry6
	else
		Text3 = nil
	end
	local Trailing = nil
	if UseMemoResult2 then
		local Size = Gui.size
		local BackgroundStyle3 = UseChipVariantsModuleResult.chip.backgroundStyle
		local ContentStyle = UseChipVariantsModuleResult.text.contentStyle
		local IsDisabled = Gui.isDisabled
		local Text = ("" .. tostring(Gui.testId)) .. "--trailing-accessory"
		local IsDisabled1 = WithDefaultsModuleResult.isDisabled
		local Size1 = WithDefaultsModuleResult.size
		local JsxResult = CResult[44]
		
		if CResult[37] ~= IsDisabled1 or CResult[38] ~= Size1 or CResult[39] ~= UseMemoResult2 or CResult[40] ~= IsIconOnly or CResult[41] ~= BackgroundStyle3 or CResult[42] ~= ContentStyle or CResult[43] ~= Text then
			JsxResult = ReactCompilerRuntimeModule.jsx(AccessoryModule, {
				isLeading = false,
				config = UseMemoResult2,
				size = Size,
				chipBackgroundStyle = BackgroundStyle3,
				contentStyle = ContentStyle,
				isDisabled = IsDisabled,
				isIconOnly = IsIconOnly,
				testId = Text
			})
			CResult[37] = IsDisabled1
			CResult[38] = Size1
			CResult[39] = UseMemoResult2
			CResult[40] = IsIconOnly
			CResult[41] = BackgroundStyle3
			CResult[42] = ContentStyle
			CResult[43] = Text
			CResult[44] = JsxResult
		end
		Trailing = JsxResult
	else
		Trailing = nil
	end
	local Element = CResult[49]
	
	if CResult[45] ~= CResultEntry2 or CResult[46] ~= Leading or (CResult[47] ~= Text3 or CResult[48] ~= Trailing) then
		Element = ReactModule.createElement(PresentationContextModule.Provider, CResultEntry2, { Leading = Leading, Text = Text3, Trailing = Trailing })
		CResult[45] = CResultEntry2
		CResult[46] = Leading
		CResult[47] = Text3
		CResult[48] = Trailing
		CResult[49] = Element
	end
	local CResultEntry7 = CResult[52]
	
	if CResult[50] ~= CResultEntry or CResult[51] ~= Element then
		CResultEntry7 = ReactModule.createElement(ViewModule, CResultEntry, Element)
		CResult[50] = CResultEntry
		CResult[51] = Element
		CResult[52] = CResultEntry7
	end
	return CResultEntry7
end))