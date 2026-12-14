local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local ConstantsModule = require(Foundation.Constants)
local FlagsModule = require(Foundation.Utility.Flags)
local HeaderBarContextModule = require(Foundation.Components.HeaderBar.HeaderBarContext)
local HeaderBarSlotModule = require(Foundation.Enums.HeaderBarSlot)
local ViewModule = require(Foundation.Components.View)
local ConstantsModule1 = require(Foundation.Components.HeaderBar.constants)
local UseHeaderBarContextModule = require(Foundation.Components.HeaderBar.useHeaderBarContext)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)

local function HeaderBarContent(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), HeaderBarContent (copy), UseHeaderBarContextModule (copy), FlagsModule (copy), UseTokensModule (copy), ConstantsModule (copy), ViewModule (copy), ReactModule (copy), ConstantsModule1 (copy), HeaderBarContextModule (copy), HeaderBarSlotModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(23, HeaderBarContent)
	local UseHeaderBarContextModuleResult = UseHeaderBarContextModule()
	
	if FlagsModule.FoundationHeaderBarSlotSizing then
		local UseTokensModuleResult = UseTokensModule()
		local LeadingWidth = UseHeaderBarContextModuleResult.leadingWidth or 0
		local TrailingWidth = UseHeaderBarContextModuleResult.trailingWidth or 0
		local NewLeadingWidth = if LeadingWidth > 0 then LeadingWidth + UseTokensModuleResult.Gap.Small else 0
		local NewTrailingWidth = if TrailingWidth > 0 then TrailingWidth + UseTokensModuleResult.Gap.Small else 0
		local XSmall: number = UseTokensModuleResult.Padding.XSmall
		local Value = NewTrailingWidth - NewLeadingWidth
		local TestId = UseHeaderBarContextModuleResult.testId
		local LeadingWidth1 = UseHeaderBarContextModuleResult.leadingWidth
		local TrailingWidth1 = UseHeaderBarContextModuleResult.trailingWidth
		local OnSideWidthChanged = UseHeaderBarContextModuleResult.onSideWidthChanged
		local Text = ("" .. tostring(UseHeaderBarContextModuleResult.testId)) .. "--content"
		local _UDim2 = UDim2.fromOffset(NewLeadingWidth - XSmall, 0)
		local _UDim2_1 = UDim2.new(1, 2 * XSmall - NewLeadingWidth - NewTrailingWidth, 1, 0)
		local TestId1 = UseHeaderBarContextModuleResult.testId
		local Text1 = ("" .. tostring(TestId1)) .. "--content--content"
		local _UDim2_2 = UDim2.fromOffset(math.abs(Value), 0)
		local MINLAYOUTORDER = if Value > 0 then ConstantsModule.MIN_LAYOUT_ORDER else ConstantsModule.MAX_LAYOUT_ORDER - 1
		local CgResultEntry = CgResult[8]
		
		if CgResult[6] ~= _UDim2_2 or CgResult[7] ~= MINLAYOUTORDER then
			CgResultEntry = ReactCompilerRuntimeModule.jsx(ViewModule, {
				tag = "shrink",
				Size = _UDim2_2,
				LayoutOrder = MINLAYOUTORDER
			})
			CgResult[6] = _UDim2_2
			CgResult[7] = MINLAYOUTORDER
			CgResult[8] = CgResultEntry
		end
		local CgResultEntry2 = CgResult[10]
		
		if CgResult[9] ~= p1.children then
			CgResultEntry2 = ReactModule.createElement(ReactModule.Fragment, nil, p1.children)
			CgResult[9] = p1.children
			CgResult[10] = CgResultEntry2
		end
		local _ = CgResult[21]
		local _ = CgResult[22]
		local CgResultEntry3 = CgResult[23]
		
		if CgResult[11] ~= LeadingWidth1 or CgResult[12] ~= OnSideWidthChanged or CgResult[13] ~= TestId1 or CgResult[14] ~= TrailingWidth1 or CgResult[15] ~= Text or CgResult[16] ~= _UDim2 or CgResult[17] ~= _UDim2_1 or CgResult[18] ~= Text1 or CgResult[19] ~= CgResultEntry or CgResult[20] ~= CgResultEntry2 then
			local JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, {
				tag = "row align-x-center align-y-center padding-x-xsmall clip",
				LayoutOrder = 1,
				Position = _UDim2,
				Size = _UDim2_1,
				testId = Text1
			}, {
				CenteringSpacer = CgResultEntry,
				Children = CgResultEntry2
			})
			local JsxResult1 = ReactCompilerRuntimeModule.jsx(ViewModule, {
				tag = "size-full",
				ZIndex = 1,
				LayoutOrder = ConstantsModule1.CONTENT_LAYOUT_ORDER,
				testId = Text
			}, { Content = JsxResult })
			CgResultEntry3 = ReactCompilerRuntimeModule.jsx(HeaderBarContextModule.Provider, {
				testId = TestId,
				slot = HeaderBarSlotModule.Content,
				leadingWidth = LeadingWidth1,
				trailingWidth = TrailingWidth1,
				onSideWidthChanged = OnSideWidthChanged
			}, JsxResult1)
			CgResult[11] = LeadingWidth1
			CgResult[12] = OnSideWidthChanged
			CgResult[13] = TestId1
			CgResult[14] = TrailingWidth1
			CgResult[15] = Text
			CgResult[16] = _UDim2
			CgResult[17] = _UDim2_1
			CgResult[18] = Text1
			CgResult[19] = CgResultEntry
			CgResult[20] = CgResultEntry2
			CgResult[21] = JsxResult
			CgResult[22] = JsxResult1
			CgResult[23] = CgResultEntry3
		end
		return CgResultEntry3
	else
		local TestId2 = UseHeaderBarContextModuleResult.testId
		local TestId3 = UseHeaderBarContextModuleResult.testId
		local Text2 = ("" .. tostring(TestId3)) .. "--content"
		local _ = CgResult[4]
		local CgResultEntry1 = CgResult[5]
		
		if CgResult[1] ~= p1.children or CgResult[2] ~= TestId3 or CgResult[3] ~= Text2 then
			local JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, {
				tag = "align-y-center grow size-0-full auto-x",
				LayoutOrder = ConstantsModule1.CONTENT_LAYOUT_ORDER,
				testId = Text2
			}, p1.children)
			CgResultEntry1 = ReactCompilerRuntimeModule.jsx(HeaderBarContextModule.Provider, { testId = TestId2, slot = HeaderBarSlotModule.Content }, JsxResult)
			CgResult[1] = p1.children
			CgResult[2] = TestId3
			CgResult[3] = Text2
			CgResult[4] = JsxResult
			CgResult[5] = CgResultEntry1
		end
		return CgResultEntry1
	end
end

return HeaderBarContent