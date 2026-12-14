local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseChipVariantsModule = require(Foundation.Components.Chip.useChipVariants)
local ChipSizeModule = require(Foundation.Enums.ChipSize)
local ChipVariantModule = require(Foundation.Enums.ChipVariant)
local ColorNamespaceModule = require(Foundation.Enums.ColorNamespace)
local PaginationSizeModule = require(Foundation.Enums.PaginationSize)
local PresentationContextModule = require(Foundation.Providers.Style.PresentationContext)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local PaginationUtilsModule = require(script.Parent.Parent.paginationUtils)

local function PageNumberText(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), PageNumberText (copy), TextModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(8, PageNumberText)
	local Text = tostring(p1.page)
	local Text1 = ("" .. tostring(p1.testId)) .. "--text"
	local CgResultEntry = CgResult[8]
	
	if CgResult[3] ~= p1.padding or CgResult[4] ~= p1.textStyle or CgResult[5] ~= p1.textTag or CgResult[6] ~= Text or CgResult[7] ~= Text1 then
		CgResultEntry = ReactCompilerRuntimeModule.jsx(TextModule, {
			LayoutOrder = 1,
			Text = Text,
			textStyle = p1.textStyle,
			tag = p1.textTag,
			padding = p1.padding,
			testId = Text1
		})
		local TextStyle = p1.textStyle
		local TextTag = p1.textTag
		CgResult[3] = p1.padding
		CgResult[4] = TextStyle
		CgResult[5] = TextTag
		CgResult[6] = Text
		CgResult[7] = Text1
		CgResult[8] = CgResultEntry
	end
	return CgResultEntry
end

ReactCompilerRuntimeModule.am(PageNumberText, {
	"padding",
	"page",
	"testId",
	"textStyle",
	"textTag"
})
local config = {
	isIconSize = true,
	colorNamespace = ColorNamespaceModule.Color
}
local config1 = {
	[PaginationSizeModule.Small] = "size-0-600",
	[PaginationSizeModule.Medium] = "size-0-800"
}
local list = { false }

return ReactModule.memo(ReactModule.forwardRef(function(Frame: Frame, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), UseTokensModule (copy), PaginationUtilsModule (copy), PaginationSizeModule (copy), ChipSizeModule (copy), UseChipVariantsModule (copy), ChipVariantModule (copy), config1 (copy), ReactModule (copy), WithCommonPropsModule (copy), list (copy), config (copy), PageNumberText (copy), PresentationContextModule (copy), ViewModule (copy)
	local CResult = ReactCompilerRuntimeModule.c(9)
	local UseTokensModuleResult = UseTokensModule()
	local NoIsChecked = not Frame.isChecked
	local NeedsWidePageSlotResult = PaginationUtilsModule.needsWidePageSlot(Frame.page)
	local Small = if Frame.slotSize == PaginationSizeModule.Small then ChipSizeModule.Small else ChipSizeModule.Medium
	local UseChipVariantsModuleResult = UseChipVariantsModule(UseTokensModuleResult, Small, ChipVariantModule.Utility, true, false, false)
	local UseChipVariantsModuleResult1 = UseChipVariantsModule(UseTokensModuleResult, Small, ChipVariantModule.Utility, false, false, false)
	local Text = "row align-x-center align-y-center auto-x radius-circle " .. tostring(config1[Frame.slotSize])
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: Frame (copy)
		Frame.onPageActivated(Frame.page)
	end, { Frame.onPageActivated, Frame.page })
	local Selection = {
		Selectable = NoIsChecked and Frame.Selectable ~= false,
		NextSelectionLeft = Frame.NextSelectionLeft,
		NextSelectionRight = Frame.NextSelectionRight,
		NextSelectionUp = Frame.NextSelectionUp,
		NextSelectionDown = Frame.NextSelectionDown
	}
	
	if not NeedsWidePageSlotResult then
		return ReactModule.createElement(ViewModule, WithCommonPropsModule({ LayoutOrder = Frame.LayoutOrder, testId = Frame.testId }, {
			backgroundStyle = {
				Transparency = 1,
				Color3 = UseTokensModuleResult.Color.Surface.Surface_0.Color3
			},
			cursor = if NoIsChecked then PaginationUtilsModule.getSlotCursor(UseTokensModuleResult) else nil,
			onActivated = if NoIsChecked then UseResult else nil,
			ref = Ref,
			selection = if NoIsChecked then Selection else { Selectable = false },
			tag = PaginationUtilsModule.getCircularSlotTag(Frame.slotSize)
		}), {
			Text = ReactCompilerRuntimeModule.jsx(PageNumberText, {
				page = Frame.page,
				textStyle = if Frame.isChecked then UseChipVariantsModuleResult.text.contentStyle else UseTokensModuleResult.Color.Content.Default,
				textTag = PaginationUtilsModule.getPageLabelTextTag(Frame.slotSize),
				padding = nil,
				testId = Frame.testId
			})
		})
	end
	if not NoIsChecked then
		return ReactModule.createElement(ViewModule, WithCommonPropsModule({ LayoutOrder = Frame.LayoutOrder, testId = Frame.testId }, {
			backgroundStyle = UseChipVariantsModuleResult.chip.backgroundStyle,
			padding = UseChipVariantsModuleResult.chip.padding,
			ref = Ref,
			selection = { Selectable = false },
			tag = Text
		}), {
			Text = ReactCompilerRuntimeModule.jsx(PageNumberText, {
				page = Frame.page,
				textStyle = UseChipVariantsModuleResult.text.contentStyle,
				textTag = UseChipVariantsModuleResult.text.tag,
				padding = UseChipVariantsModuleResult.text.padding,
				testId = Frame.testId
			})
		})
	end
	local WithCommonPropsModuleResult = WithCommonPropsModule({ LayoutOrder = Frame.LayoutOrder, testId = Frame.testId }, {
		backgroundStyle = UseChipVariantsModuleResult1.chip.backgroundStyle,
		padding = UseChipVariantsModuleResult1.chip.padding,
		cursor = PaginationUtilsModule.getSlotCursor(UseTokensModuleResult),
		onActivated = UseResult,
		ref = Ref,
		selection = Selection,
		tag = Text
	})
	local Entry = list[1]
	
	if Entry == false then
		Entry = { value = config }
		list[1] = Entry
	end
	local Page = Frame.page
	local ContentStyle = UseChipVariantsModuleResult1.text.contentStyle
	local Tag = UseChipVariantsModuleResult1.text.tag
	local Padding = UseChipVariantsModuleResult1.text.padding
	local TestId = Frame.testId
	local _ = CResult[7]
	local _ = CResult[8]
	local CResultEntry = CResult[9]
	
	if CResult[1] ~= Frame.page or CResult[2] ~= Frame.testId or CResult[3] ~= ContentStyle or CResult[4] ~= Padding or CResult[5] ~= Tag or CResult[6] ~= WithCommonPropsModuleResult then
		local JsxResult = ReactCompilerRuntimeModule.jsx(PageNumberText, {
			page = Page,
			textStyle = ContentStyle,
			textTag = Tag,
			padding = Padding,
			testId = TestId
		})
		local Element = ReactModule.createElement(PresentationContextModule.Provider, Entry, { Text = JsxResult })
		CResultEntry = ReactModule.createElement(ViewModule, WithCommonPropsModuleResult, { Label = Element })
		local TestId1 = Frame.testId
		CResult[1] = Frame.page
		CResult[2] = TestId1
		CResult[3] = ContentStyle
		CResult[4] = Padding
		CResult[5] = Tag
		CResult[6] = WithCommonPropsModuleResult
		CResult[7] = JsxResult
		CResult[8] = Element
		CResult[9] = CResultEntry
	end
	return CResultEntry
end))