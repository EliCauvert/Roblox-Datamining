local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local ReactModule = require(Parent.React)
local ChipSizeModule = require(Foundation.Enums.ChipSize)
local DividerModule = require(Foundation.Components.Divider)
local IconModule = require(Foundation.Components.Icon)
local OrientationModule = require(Foundation.Enums.Orientation)
local RatingValueModule = require(Foundation.Enums.RatingValue)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseRatingVariantsModule = require(script.Parent.useRatingVariants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local Icon = BuilderIconsModule.Icon
local IconVariant = BuilderIconsModule.IconVariant
local config = {
	Selectable = true,
	testId = "--foundation-rating",
	size = ChipSizeModule.Medium,
	value = RatingValueModule.None
}
local JsxResults = { false, false }

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), UseTokensModule (copy), UseRatingVariantsModule (copy), ReactModule (copy), RatingValueModule (copy), WithCommonPropsModule (copy), IconVariant (copy), IconModule (copy), Icon (copy), ViewModule (copy), TextModule (copy), JsxResults (copy), DividerModule (copy), OrientationModule (copy)
	local UseTokensModuleResult = nil
	local CResult = ReactCompilerRuntimeModule.c(56)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	UseTokensModuleResult = UseTokensModule()
	local UseRatingVariantsModuleResult = UseRatingVariantsModule(UseTokensModuleResult, WithDefaultsModuleResult.size)
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseTokensModuleResult (ref)
		local Floored = math.floor(UseTokensModuleResult.Stroke.Thicker)
		
		return {
			radius = UDim.new(0, UseTokensModuleResult.Radius.Circle),
			offset = Floored * 2,
			borderWidth = Floored
		}
	end, { UseTokensModuleResult })
	local IsValueMatch = WithDefaultsModuleResult.value == RatingValueModule.ThumbUp
	local IsValueMatch1 = WithDefaultsModuleResult.value == RatingValueModule.ThumbDown
	local BackgroundStyle = UseRatingVariantsModuleResult.container.backgroundStyle
	local Tag = UseRatingVariantsModuleResult.container.tag
	local CResultEntry = CResult[5]
	
	if CResult[1] ~= Ref or CResult[2] ~= WithDefaultsModuleResult or CResult[3] ~= BackgroundStyle or CResult[4] ~= Tag then
		CResultEntry = WithCommonPropsModule(WithDefaultsModuleResult, {
			tag = UseRatingVariantsModuleResult.container.tag,
			backgroundStyle = UseRatingVariantsModuleResult.container.backgroundStyle,
			ref = Ref
		})
		CResult[1] = Ref
		CResult[2] = WithDefaultsModuleResult
		CResult[3] = BackgroundStyle
		CResult[4] = Tag
		CResult[5] = CResultEntry
	end
	local Tag1 = UseRatingVariantsModuleResult.thumbUpSegment.tag
	local OnThumbUp = WithDefaultsModuleResult.onThumbUp
	local Selectable = WithDefaultsModuleResult.Selectable
	local NextSelectionUp = WithDefaultsModuleResult.NextSelectionUp
	local NextSelectionDown = WithDefaultsModuleResult.NextSelectionDown
	local NextSelectionLeft = WithDefaultsModuleResult.NextSelectionLeft
	local CResultEntry1 = CResult[10]
	
	if CResult[6] ~= NextSelectionDown or CResult[7] ~= NextSelectionLeft or CResult[8] ~= NextSelectionUp or CResult[9] ~= Selectable then
		CResultEntry1 = {
			Selectable = Selectable,
			NextSelectionUp = NextSelectionUp,
			NextSelectionDown = NextSelectionDown,
			NextSelectionLeft = NextSelectionLeft,
			NextSelectionRight = UseRefResult1
		}
		CResult[6] = NextSelectionDown
		CResult[7] = NextSelectionLeft
		CResult[8] = NextSelectionUp
		CResult[9] = Selectable
		CResult[10] = CResultEntry1
	end
	local Text = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--thumb-up"
	local Tag11 = UseRatingVariantsModuleResult.thumbUpIcon.tag
	local Filled = if IsValueMatch then IconVariant.Filled else IconVariant.Regular
	local IconSize = UseRatingVariantsModuleResult.iconSize
	local ContentStyle = UseRatingVariantsModuleResult.text.contentStyle
	local Text1 = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--thumb-up-icon"
	local _ = CResult[16]
	local CResultEntry2 = CResult[17]
	
	if CResult[11] ~= IconSize or CResult[12] ~= ContentStyle or CResult[13] ~= Tag11 or CResult[14] ~= Filled or CResult[15] ~= Text1 then
		local JsxResult = ReactCompilerRuntimeModule.jsx(IconModule, {
			name = Icon.ThumbUp,
			variant = Filled,
			size = IconSize,
			style = ContentStyle,
			testId = Text1
		})
		CResultEntry2 = ReactCompilerRuntimeModule.jsx(ViewModule, { LayoutOrder = 1, tag = Tag11 }, { Icon = JsxResult })
		CResult[11] = IconSize
		CResult[12] = ContentStyle
		CResult[13] = Tag11
		CResult[14] = Filled
		CResult[15] = Text1
		CResult[16] = JsxResult
		CResult[17] = CResultEntry2
	end
	local Text2 = WithDefaultsModuleResult.text
	local ContentStyle1 = UseRatingVariantsModuleResult.text.contentStyle
	local Tag2 = UseRatingVariantsModuleResult.text.tag
	local Text3 = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--text"
	local CResultEntry3 = CResult[22]
	
	if CResult[18] ~= Text2 or CResult[19] ~= ContentStyle1 or CResult[20] ~= Tag2 or CResult[21] ~= Text3 then
		CResultEntry3 = ReactCompilerRuntimeModule.jsx(TextModule, {
			LayoutOrder = 2,
			Text = Text2,
			textStyle = ContentStyle1,
			tag = Tag2,
			testId = Text3
		})
		CResult[18] = Text2
		CResult[19] = ContentStyle1
		CResult[20] = Tag2
		CResult[21] = Text3
		CResult[22] = CResultEntry3
	end
	local CResultEntry4 = CResult[30]
	
	if CResult[23] ~= OnThumbUp or CResult[24] ~= Tag1 or CResult[25] ~= UseMemoResult or CResult[26] ~= CResultEntry1 or CResult[27] ~= Text or CResult[28] ~= CResultEntry2 or CResult[29] ~= CResultEntry3 then
		CResultEntry4 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			LayoutOrder = 1,
			tag = Tag1,
			ref = UseRefResult,
			onActivated = OnThumbUp,
			cursor = UseMemoResult,
			selection = CResultEntry1,
			testId = Text
		}, { Icon = CResultEntry2, Text = CResultEntry3 })
		CResult[23] = OnThumbUp
		CResult[24] = Tag1
		CResult[25] = UseMemoResult
		CResult[26] = CResultEntry1
		CResult[27] = Text
		CResult[28] = CResultEntry2
		CResult[29] = CResultEntry3
		CResult[30] = CResultEntry4
	end
	local Tag3 = UseRatingVariantsModuleResult.dividerContainer.tag
	local Text4 = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--divider"
	local JsxResult = JsxResults[2]
	
	if JsxResults[1] == false then
		local JsxResult4 = ReactCompilerRuntimeModule.jsx(DividerModule, { orientation = OrientationModule.Vertical })
		JsxResult = { Line = JsxResult4 }
		JsxResults[1] = JsxResult4
		JsxResults[2] = JsxResult
	end
	local CResultEntry5 = CResult[33]
	
	if CResult[31] ~= Tag3 or CResult[32] ~= Text4 then
		CResultEntry5 = ReactCompilerRuntimeModule.jsx(ViewModule, { LayoutOrder = 2, tag = Tag3, testId = Text4 }, JsxResult)
		CResult[31] = Tag3
		CResult[32] = Text4
		CResult[33] = CResultEntry5
	end
	local Tag4 = UseRatingVariantsModuleResult.thumbDownSegment.tag
	local OnThumbDown = WithDefaultsModuleResult.onThumbDown
	local Selectable1 = WithDefaultsModuleResult.Selectable
	local NextSelectionUp1 = WithDefaultsModuleResult.NextSelectionUp
	local NextSelectionDown1 = WithDefaultsModuleResult.NextSelectionDown
	local NextSelectionRight = WithDefaultsModuleResult.NextSelectionRight
	local CResultEntry6 = CResult[38]
	
	if CResult[34] ~= NextSelectionDown1 or CResult[35] ~= NextSelectionRight or CResult[36] ~= NextSelectionUp1 or CResult[37] ~= Selectable1 then
		CResultEntry6 = {
			Selectable = Selectable1,
			NextSelectionUp = NextSelectionUp1,
			NextSelectionDown = NextSelectionDown1,
			NextSelectionLeft = UseRefResult,
			NextSelectionRight = NextSelectionRight
		}
		CResult[34] = NextSelectionDown1
		CResult[35] = NextSelectionRight
		CResult[36] = NextSelectionUp1
		CResult[37] = Selectable1
		CResult[38] = CResultEntry6
	end
	local Text5 = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--thumb-down"
	local Tag31 = UseRatingVariantsModuleResult.thumbDownIcon.tag
	local Filled1 = if IsValueMatch1 then IconVariant.Filled else IconVariant.Regular
	local IconSize1 = UseRatingVariantsModuleResult.iconSize
	local ContentStyle2 = UseRatingVariantsModuleResult.text.contentStyle
	local Text41 = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--thumb-down-icon"
	local _ = CResult[49]
	local _ = CResult[50]
	local JsxResult3 = CResult[51]
	
	if CResult[39] ~= OnThumbDown or CResult[40] ~= IconSize1 or CResult[41] ~= ContentStyle2 or CResult[42] ~= Tag31 or (CResult[43] ~= Tag4 or CResult[44] ~= UseMemoResult or CResult[45] ~= CResultEntry6 or CResult[46] ~= Text5 or CResult[47] ~= Filled1 or CResult[48] ~= Text41) then
		local JsxResult1 = ReactCompilerRuntimeModule.jsx(IconModule, {
			name = Icon.ThumbDown,
			variant = Filled1,
			size = IconSize1,
			style = ContentStyle2,
			testId = Text41
		})
		local JsxResult2 = ReactCompilerRuntimeModule.jsx(ViewModule, { LayoutOrder = 1, tag = Tag31 }, { Icon = JsxResult1 })
		JsxResult3 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			LayoutOrder = 3,
			tag = Tag4,
			ref = UseRefResult1,
			onActivated = OnThumbDown,
			cursor = UseMemoResult,
			selection = CResultEntry6,
			testId = Text5
		}, { Icon = JsxResult2 })
		CResult[39] = OnThumbDown
		CResult[40] = IconSize1
		CResult[41] = ContentStyle2
		CResult[42] = Tag31
		CResult[43] = Tag4
		CResult[44] = UseMemoResult
		CResult[45] = CResultEntry6
		CResult[46] = Text5
		CResult[47] = Filled1
		CResult[48] = Text41
		CResult[49] = JsxResult1
		CResult[50] = JsxResult2
		CResult[51] = JsxResult3
	end
	local Element = CResult[56]
	
	if CResult[52] ~= CResultEntry or CResult[53] ~= CResultEntry4 or (CResult[54] ~= CResultEntry5 or CResult[55] ~= JsxResult3) then
		Element = ReactModule.createElement(ViewModule, CResultEntry, {
			ThumbUp = CResultEntry4,
			Divider = CResultEntry5,
			ThumbDown = JsxResult3
		})
		CResult[52] = CResultEntry
		CResult[53] = CResultEntry4
		CResult[54] = CResultEntry5
		CResult[55] = JsxResult3
		CResult[56] = Element
	end
	return Element
end))