local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local CloseAffordanceModule = require(Foundation.Components.CloseAffordance)
local CloseAffordanceVariantModule = require(Foundation.Enums.CloseAffordanceVariant)
local FlagsModule = require(Foundation.Utility.Flags)
local IconModule = require(Foundation.Components.Icon)
local InputSizeModule = require(Foundation.Enums.InputSize)
local LinkModule = require(Foundation.Components.Link)
local StateLayerAffordanceModule = require(Foundation.Enums.StateLayerAffordance)
local TextModule = require(Foundation.Components.Text)
local TextOverflowModule = require(Foundation.Enums.TextOverflow)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local EscapeRichTextModule = require(Foundation.Utility.escapeRichText)
local UseInternalNoticeLayoutModule = require(script.Parent.useInternalNoticeLayout)
local UseInternalNoticeVariantsPropsModule = require(script.Parent.useInternalNoticeVariantsProps)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local StateLayers = { false }

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), UseTokensModule (copy), UseInternalNoticeLayoutModule (copy), UseInternalNoticeVariantsPropsModule (copy), IconModule (copy), ViewModule (copy), TextModule (copy), FlagsModule (copy), TextOverflowModule (copy), LinkModule (copy), EscapeRichTextModule (copy), StateLayers (copy), StateLayerAffordanceModule (copy), CloseAffordanceModule (copy), InputSizeModule (copy), CloseAffordanceVariantModule (copy), WithCommonPropsModule (copy), ReactModule (copy)
	local CResult = ReactCompilerRuntimeModule.c(86)
	local TestId = p1.testId
	local TestId1 = if TestId then TestId else "--foundation-internal-notice"
	local Size600 = UseTokensModule().Size.Size_600
	local _UDim2 = UDim2.fromOffset(0, Size600)
	local CResultEntry = CResult[2]
	
	if CResult[1] ~= Size600 then
		CResultEntry = { MinSize = Vector2.new(0, Size600) }
		CResult[1] = Size600
		CResult[2] = CResultEntry
	end
	local UseInternalNoticeLayoutModuleResult = UseInternalNoticeLayoutModule(p1.onAbsoluteSizeChanged)
	local IsStacked = UseInternalNoticeLayoutModuleResult.isStacked
	local UseInternalNoticeVariantsPropsModuleResult = UseInternalNoticeVariantsPropsModule(p1.variantProps, IsStacked, p1.truncation == true)
	local Icon = nil
	
	if typeof(p1.icon) == "string" then
		local CResultEntry2 = CResult[4]
		
		if CResult[3] ~= p1.icon then
			CResultEntry2 = { variant = nil, name = p1.icon }
			CResult[3] = p1.icon
			CResult[4] = CResultEntry2
		end
		Icon = CResultEntry2
	else
		Icon = p1.icon
	end
	local Icon1 = nil
	if Icon then
		local Name = Icon.name
		local Variant = Icon.variant
		local Size = UseInternalNoticeVariantsPropsModuleResult.icon.size
		local Style = UseInternalNoticeVariantsPropsModuleResult.icon.style
		local Text = ("" .. tostring(TestId1)) .. "--icon"
		local CResultEntry3 = CResult[10]
		
		if CResult[5] ~= Size or CResult[6] ~= Style or CResult[7] ~= Name or CResult[8] ~= Variant or CResult[9] ~= Text then
			CResultEntry3 = ReactCompilerRuntimeModule.jsx(IconModule, {
				LayoutOrder = 1,
				name = Name,
				variant = Variant,
				size = Size,
				style = Style,
				testId = Text
			})
			CResult[5] = Size
			CResult[6] = Style
			CResult[7] = Name
			CResult[8] = Variant
			CResult[9] = Text
			CResult[10] = CResultEntry3
		end
		Icon1 = CResultEntry3
	else
		Icon1 = nil
	end
	local Icon11 = nil
	if Icon1 then
		local CResultEntry4 = CResult[13]
		
		if CResult[11] ~= _UDim2 or CResult[12] ~= Icon1 then
			CResultEntry4 = ReactCompilerRuntimeModule.jsx(ViewModule, {
				tag = "col align-y-center auto-x",
				LayoutOrder = 1,
				Size = _UDim2
			}, { Icon = Icon1 })
			CResult[11] = _UDim2
			CResult[12] = Icon1
			CResult[13] = CResultEntry4
		end
		Icon11 = CResultEntry4
	else
		Icon11 = nil
	end
	local Tag = UseInternalNoticeVariantsPropsModuleResult.message.tag
	local Padding = UseInternalNoticeVariantsPropsModuleResult.message.padding
	local Text = ("" .. tostring(TestId1)) .. "--message"
	local CResultEntry5 = CResult[18]
	
	if CResult[14] ~= p1.text or CResult[15] ~= Padding or CResult[16] ~= Tag or CResult[17] ~= Text then
		CResultEntry5 = ReactCompilerRuntimeModule.jsx(TextModule, {
			LayoutOrder = 2,
			Text = p1.text,
			tag = Tag,
			padding = Padding,
			testId = Text
		})
		CResult[14] = p1.text
		CResult[15] = Padding
		CResult[16] = Tag
		CResult[17] = Text
		CResult[18] = CResultEntry5
	end
	local LinkContainer = UseInternalNoticeVariantsPropsModuleResult.linkContainer
	local Link = nil
	
	if p1.link and FlagsModule.FoundationInternalNoticeUseLink then
		local Tag1 = if LinkContainer then LinkContainer.tag else nil
		local Padding1 = UseInternalNoticeVariantsPropsModuleResult.link.padding
		local LayoutOrder: number = if IsStacked then 3 else 2
		local MeasureInlineLink = UseInternalNoticeLayoutModuleResult.measureInlineLink
		local Size = UseInternalNoticeVariantsPropsModuleResult.link.size
		local Truncate = if IsStacked then if p1.truncation then TextOverflowModule.Truncate else TextOverflowModule.Wrap else TextOverflowModule.None
		local Text1 = ("" .. tostring(TestId1)) .. "--link"
		local _ = CResult[37]
		local CResultEntry6 = CResult[38]
		
		if CResult[28] ~= p1.link.onActivated or CResult[29] ~= p1.link.text or CResult[30] ~= MeasureInlineLink or CResult[31] ~= Padding1 or CResult[32] ~= Size or CResult[33] ~= Tag1 or CResult[34] ~= LayoutOrder or CResult[35] ~= Truncate or CResult[36] ~= Text1 then
			local JsxResult5 = ReactCompilerRuntimeModule.jsx(LinkModule, {
				hasUnderline = true,
				text = p1.link.text,
				onActivated = p1.link.onActivated,
				size = Size,
				textOverflow = Truncate,
				testId = Text1
			})
			CResultEntry6 = ReactCompilerRuntimeModule.jsx(ViewModule, {
				tag = Tag1,
				padding = Padding1,
				LayoutOrder = LayoutOrder,
				onAbsoluteSizeChanged = MeasureInlineLink
			}, { Link = JsxResult5 })
			local Text11 = p1.link.text
			CResult[28] = p1.link.onActivated
			CResult[29] = Text11
			CResult[30] = MeasureInlineLink
			CResult[31] = Padding1
			CResult[32] = Size
			CResult[33] = Tag1
			CResult[34] = LayoutOrder
			CResult[35] = Truncate
			CResult[36] = Text1
			CResult[37] = JsxResult5
			CResult[38] = CResultEntry6
		end
		Link = CResultEntry6
	else
		local v1 = nil
		if p1.link then
			local Text2 = ("<u>" .. tostring((EscapeRichTextModule(p1.link.text)))) .. "</u>"
			local Tag2 = UseInternalNoticeVariantsPropsModuleResult.link.tag
			local Padding2 = UseInternalNoticeVariantsPropsModuleResult.link.padding
			local StackedLinkConstraint = UseInternalNoticeLayoutModuleResult.stackedLinkConstraint
			local StateLayer = StateLayers[1]
			
			if StateLayer == false then
				StateLayer = { affordance = StateLayerAffordanceModule.None }
				StateLayers[1] = StateLayer
			end
			local LayoutOrder: number = if IsStacked then 3 else 2
			local Text21 = ("" .. tostring(TestId1)) .. "--link"
			local MeasureInlineLink = UseInternalNoticeLayoutModuleResult.measureInlineLink
			local JsxResult3 = CResult[27]
			
			if CResult[19] ~= p1.link.onActivated or CResult[20] ~= MeasureInlineLink or (CResult[21] ~= StackedLinkConstraint or CResult[22] ~= Padding2 or CResult[23] ~= Tag2 or CResult[24] ~= Text2 or CResult[25] ~= LayoutOrder or CResult[26] ~= Text21) then
				JsxResult3 = ReactCompilerRuntimeModule.jsx(TextModule, {
					RichText = true,
					Text = Text2,
					tag = Tag2,
					padding = Padding2,
					sizeConstraint = StackedLinkConstraint,
					stateLayer = StateLayer,
					onActivated = p1.link.onActivated,
					LayoutOrder = LayoutOrder,
					testId = Text21,
					onAbsoluteSizeChanged = MeasureInlineLink
				})
				CResult[19] = p1.link.onActivated
				CResult[20] = MeasureInlineLink
				CResult[21] = StackedLinkConstraint
				CResult[22] = Padding2
				CResult[23] = Tag2
				CResult[24] = Text2
				CResult[25] = LayoutOrder
				CResult[26] = Text21
				CResult[27] = JsxResult3
			end
			v1 = JsxResult3
		else
			v1 = nil
		end
		Link = v1
	end
	local Close = nil
	if p1.onClose then
		local Text3 = ("" .. tostring(TestId1)) .. "--close"
		local _ = CResult[42]
		local JsxResult7 = CResult[43]
		
		if CResult[39] ~= p1.onClose or (CResult[40] ~= _UDim2 or CResult[41] ~= Text3) then
			local JsxResult6 = ReactCompilerRuntimeModule.jsx(CloseAffordanceModule, {
				hasPadding = false,
				LayoutOrder = 1,
				onActivated = p1.onClose,
				size = InputSizeModule.Small,
				variant = CloseAffordanceVariantModule.Utility,
				testId = Text3
			})
			JsxResult7 = ReactCompilerRuntimeModule.jsx(ViewModule, {
				tag = "col align-y-center auto-x",
				LayoutOrder = 3,
				Size = _UDim2
			}, { Close = JsxResult6 })
			CResult[39] = p1.onClose
			CResult[40] = _UDim2
			CResult[41] = Text3
			CResult[42] = JsxResult6
			CResult[43] = JsxResult7
		end
		Close = JsxResult7
	else
		Close = nil
	end
	local Container = UseInternalNoticeVariantsPropsModuleResult.container
	local WithCommonPropsModuleResult = WithCommonPropsModule(p1, {
		tag = if Container then Container.tag else nil,
		backgroundStyle = if Container then Container.backgroundStyle else nil,
		ref = Ref
	})
	WithCommonPropsModuleResult.onAbsoluteSizeChanged = UseInternalNoticeLayoutModuleResult.onNoticeAbsoluteSizeChanged
	local Tag3 = UseInternalNoticeVariantsPropsModuleResult.content.tag
	local Padding3 = UseInternalNoticeVariantsPropsModuleResult.content.padding
	local LayoutOrder: number = if UseInternalNoticeVariantsPropsModuleResult.border then 2 else 1
	local config1 = nil
	
	if IsStacked then
		local Tag1 = UseInternalNoticeVariantsPropsModuleResult.stack.tag
		local OnStackedColumnAbsoluteSizeChanged = UseInternalNoticeLayoutModuleResult.onStackedColumnAbsoluteSizeChanged
		local Text4 = ("" .. tostring(TestId1)) .. "--stack"
		local JsxResult4 = CResult[60]
		
		if CResult[54] ~= CResultEntry or (CResult[55] ~= OnStackedColumnAbsoluteSizeChanged or CResult[56] ~= Tag1 or CResult[57] ~= CResultEntry5 or CResult[58] ~= Link or CResult[59] ~= Text4) then
			JsxResult4 = ReactCompilerRuntimeModule.jsx(ViewModule, {
				LayoutOrder = 2,
				tag = Tag1,
				sizeConstraint = CResultEntry,
				onAbsoluteSizeChanged = OnStackedColumnAbsoluteSizeChanged,
				testId = Text4
			}, { Message = CResultEntry5, Link = Link })
			CResult[54] = CResultEntry
			CResult[55] = OnStackedColumnAbsoluteSizeChanged
			CResult[56] = Tag1
			CResult[57] = CResultEntry5
			CResult[58] = Link
			CResult[59] = Text4
			CResult[60] = JsxResult4
		end
		local config = CResult[64]
		
		if CResult[61] ~= Icon11 or CResult[62] ~= Close or CResult[63] ~= JsxResult4 then
			config = { Icon = Icon11, Stack = JsxResult4, Close = Close }
			CResult[61] = Icon11
			CResult[62] = Close
			CResult[63] = JsxResult4
			CResult[64] = config
		end
		config1 = config
	else
		local Tag2 = UseInternalNoticeVariantsPropsModuleResult.leading.tag
		local Text5 = ("" .. tostring(TestId1)) .. "--leading"
		local JsxResult2 = CResult[49]
		
		if CResult[44] ~= CResultEntry or CResult[45] ~= Tag2 or CResult[46] ~= Icon11 or CResult[47] ~= CResultEntry5 or CResult[48] ~= Text5 then
			JsxResult2 = ReactCompilerRuntimeModule.jsx(ViewModule, {
				LayoutOrder = 1,
				tag = Tag2,
				sizeConstraint = CResultEntry,
				testId = Text5
			}, { Icon = Icon11, Message = CResultEntry5 })
			CResult[44] = CResultEntry
			CResult[45] = Tag2
			CResult[46] = Icon11
			CResult[47] = CResultEntry5
			CResult[48] = Text5
			CResult[49] = JsxResult2
		end
		local config = CResult[53]
		
		if CResult[50] ~= Link or (CResult[51] ~= Close or CResult[52] ~= JsxResult2) then
			config = { Leading = JsxResult2, Link = Link, Close = Close }
			CResult[50] = Link
			CResult[51] = Close
			CResult[52] = JsxResult2
			CResult[53] = config
		end
		config1 = config
	end
	local CResultEntry1 = CResult[69]
	
	if CResult[65] ~= Padding3 or CResult[66] ~= Tag3 or CResult[67] ~= LayoutOrder or CResult[68] ~= config1 then
		CResultEntry1 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = Tag3,
			padding = Padding3,
			LayoutOrder = LayoutOrder
		}, config1)
		CResult[65] = Padding3
		CResult[66] = Tag3
		CResult[67] = LayoutOrder
		CResult[68] = config1
		CResult[69] = CResultEntry1
	end
	local CResultEntry8 = nil
	if UseInternalNoticeVariantsPropsModuleResult.border then
		local Size = UseInternalNoticeVariantsPropsModuleResult.border.Size
		local BackgroundStyle = UseInternalNoticeVariantsPropsModuleResult.border.backgroundStyle
		local Text6 = ("" .. tostring(TestId1)) .. "--top-border"
		local JsxResult = CResult[75]
		
		if CResult[72] ~= Size or CResult[73] ~= BackgroundStyle or CResult[74] ~= Text6 then
			JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, {
				LayoutOrder = 1,
				Size = Size,
				backgroundStyle = BackgroundStyle,
				testId = Text6
			})
			CResult[72] = Size
			CResult[73] = BackgroundStyle
			CResult[74] = Text6
			CResult[75] = JsxResult
		end
		local Size1 = UseInternalNoticeVariantsPropsModuleResult.border.Size
		local BackgroundStyle1 = UseInternalNoticeVariantsPropsModuleResult.border.backgroundStyle
		local Text7 = ("" .. tostring(TestId1)) .. "--bottom-border"
		local JsxResult1 = CResult[79]
		
		if CResult[76] ~= Size1 or CResult[77] ~= BackgroundStyle1 or CResult[78] ~= Text7 then
			JsxResult1 = ReactCompilerRuntimeModule.jsx(ViewModule, {
				LayoutOrder = 3,
				Size = Size1,
				backgroundStyle = BackgroundStyle1,
				testId = Text7
			})
			CResult[76] = Size1
			CResult[77] = BackgroundStyle1
			CResult[78] = Text7
			CResult[79] = JsxResult1
		end
		local CResultEntry11 = CResult[83]
		
		if CResult[80] ~= CResultEntry1 or CResult[81] ~= JsxResult or CResult[82] ~= JsxResult1 then
			CResultEntry11 = {
				TopBorder = JsxResult,
				Main = CResultEntry1,
				BottomBorder = JsxResult1
			}
			CResult[80] = CResultEntry1
			CResult[81] = JsxResult
			CResult[82] = JsxResult1
			CResult[83] = CResultEntry11
		end
		CResultEntry8 = CResultEntry11
	else
		local CResultEntry7 = CResult[71]
		
		if CResult[70] ~= CResultEntry1 then
			CResultEntry7 = { Main = CResultEntry1 }
			CResult[70] = CResultEntry1
			CResult[71] = CResultEntry7
		end
		CResultEntry8 = CResultEntry7
	end
	local CResultEntry9 = CResult[86]
	
	if CResult[84] ~= WithCommonPropsModuleResult or CResult[85] ~= CResultEntry8 then
		CResultEntry9 = ReactModule.createElement(ViewModule, WithCommonPropsModuleResult, CResultEntry8)
		CResult[84] = WithCommonPropsModuleResult
		CResult[85] = CResultEntry8
		CResult[86] = CResultEntry9
	end
	return CResultEntry9
end))