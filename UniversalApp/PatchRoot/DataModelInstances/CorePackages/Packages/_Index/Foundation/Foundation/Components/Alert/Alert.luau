local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local ReactModule = require(Parent.React)
local AlertConstantsModule = require(Foundation.Components.AlertActions.AlertConstants)
local AlertSeverityModule = require(Foundation.Enums.AlertSeverity)
local AlertVariantModule = require(Foundation.Enums.AlertVariant)
local BreakpointModule = require(Foundation.Enums.Breakpoint)
local BreakpointConfigModule = require(Foundation.Utility.Responsive.BreakpointConfig)
local ButtonGroupModule = require(Foundation.Components.ButtonGroup)
local ButtonVariantModule = require(Foundation.Enums.ButtonVariant)
local CloseAffordanceModule = require(Foundation.Components.CloseAffordance)
local CloseAffordanceVariantModule = require(Foundation.Enums.CloseAffordanceVariant)
local FlagsModule = require(Foundation.Utility.Flags)
local IconModule = require(Foundation.Components.Icon)
local IconSizeModule = require(Foundation.Enums.IconSize)
local InputSizeModule = require(Foundation.Enums.InputSize)
local LinkModule = require(Foundation.Components.Link)
local StateLayerAffordanceModule = require(Foundation.Enums.StateLayerAffordance)
local TextModule = require(Foundation.Components.Text)
local TextOverflowModule = require(Foundation.Enums.TextOverflow)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local EscapeRichTextModule = require(Foundation.Utility.escapeRichText)
local IsBuilderIconModule = require(Foundation.Utility.isBuilderIcon)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local UseAlertVariantsModule = require(script.Parent.useAlertVariants)
local IconVariant = BuilderIconsModule.IconVariant
local config = {
	testId = "--foundation-alert",
	variant = AlertVariantModule.Feedback,
	severity = AlertSeverityModule.Info
}
local config1 = {
	[AlertVariantModule.Standard] = AlertVariantModule.Feedback,
	[AlertVariantModule.Emphasis] = AlertVariantModule.Feedback
}
local Width = BreakpointConfigModule.widths[BreakpointModule.XSmall]

local function _(p1, p2)
	return if p1 then p1.text elseif p2 then `{p2.primary.text}|{if p2.secondary then p2.secondary.text else ""}` else ""
end

local function WrappingRichText(Frame: Frame)
	-- upvalues: ReactCompilerRuntimeModule (copy), ReactModule (copy), TextModule (copy), ViewModule (copy)
	local Callback = nil
	local AlertWidth = nil
	local CResult = ReactCompilerRuntimeModule.c(24)
	local UseStateResult, UseStateResult2 = ReactModule.useState(0)
	Callback = UseStateResult2
	AlertWidth = Frame.alertWidth
	local CResultEntry: (any) -> () = CResult[2]
	
	if CResult[1] ~= Frame.alertWidth then
		CResultEntry = function(Frame)
			-- upvalues: AlertWidth (ref), Callback (ref)
			local X = Frame.AbsoluteSize.X
			
			if AlertWidth <= 0 or X <= AlertWidth then
				Callback(X)
			end
		end
		
		CResult[1] = Frame.alertWidth
		CResult[2] = CResultEntry
	end
	local Padding = Frame.slot.padding
	local Tag = Frame.slot.tag
	local CResultEntry1 = CResult[12]
	
	if CResult[3] ~= Frame.LayoutOrder or CResult[4] ~= Frame.onActivated or CResult[5] ~= Padding or CResult[6] ~= Tag or CResult[7] ~= Frame.stateLayer or CResult[8] ~= Frame.testId or CResult[9] ~= Frame.text or CResult[10] ~= UseStateResult or CResult[11] ~= CResultEntry then
		local JsxResults = {}
		local Text = "Label-" .. tostring((math.floor(UseStateResult)))
		local Tag1 = Frame.slot.tag
		local CResultEntry2 = CResult[14]
		
		if CResult[13] ~= Tag1 then
			CResultEntry2 = { ["size-full-0"] = true, [Frame.slot.tag] = true }
			CResult[13] = Tag1
			CResult[14] = CResultEntry2
		end
		local SizeConstraint = nil
		if UseStateResult > 0 then
			local _Vector2 = Vector2.new(UseStateResult, 1e999)
			local CResultEntry3 = CResult[16]
			
			if CResult[15] ~= _Vector2 then
				CResultEntry3 = { MaxSize = _Vector2 }
				CResult[15] = _Vector2
				CResult[16] = CResultEntry3
			end
			SizeConstraint = CResultEntry3
		else
			SizeConstraint = nil
		end
		local CResultEntry4 = CResult[24]
		
		if CResult[17] ~= Frame.onActivated or CResult[18] ~= Frame.slot.padding or CResult[19] ~= Frame.stateLayer or CResult[20] ~= Frame.testId or CResult[21] ~= Frame.text or CResult[22] ~= CResultEntry2 or CResult[23] ~= SizeConstraint then
			CResultEntry4 = ReactCompilerRuntimeModule.jsx(TextModule, {
				RichText = true,
				Text = Frame.text,
				tag = CResultEntry2,
				padding = Frame.slot.padding,
				sizeConstraint = SizeConstraint,
				stateLayer = Frame.stateLayer,
				onActivated = Frame.onActivated,
				testId = Frame.testId
			})
			local Padding1 = Frame.slot.padding
			local StateLayer = Frame.stateLayer
			local TestId = Frame.testId
			local Text1 = Frame.text
			CResult[17] = Frame.onActivated
			CResult[18] = Padding1
			CResult[19] = StateLayer
			CResult[20] = TestId
			CResult[21] = Text1
			CResult[22] = CResultEntry2
			CResult[23] = SizeConstraint
			CResult[24] = CResultEntry4
		end
		JsxResults[Text] = CResultEntry4
		CResultEntry1 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = Frame.slot.tag,
			LayoutOrder = Frame.LayoutOrder,
			onAbsoluteSizeChanged = CResultEntry
		}, JsxResults)
		local OnActivated = Frame.onActivated
		local StateLayer = Frame.stateLayer
		local TestId = Frame.testId
		local Text2 = Frame.text
		CResult[3] = Frame.LayoutOrder
		CResult[4] = OnActivated
		CResult[5] = Padding
		CResult[6] = Tag
		CResult[7] = StateLayer
		CResult[8] = TestId
		CResult[9] = Text2
		CResult[10] = UseStateResult
		CResult[11] = CResultEntry
		CResult[12] = CResultEntry1
	end
	return CResultEntry1
end

ReactCompilerRuntimeModule.am(WrappingRichText, {
	"LayoutOrder", "alertWidth", "onActivated", "slot", "stateLayer", "testId",
	"text"
})
local StateLayers = {
	function(p3, p4)
		return if p3 then p3.text elseif p4 then `{p4.primary.text}|{if p4.secondary then p4.secondary.text else ""}` else ""
	end,
	false,
	false
}

return ReactModule.memo(ReactModule.forwardRef(function(p5, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), UseTokensModule (copy), config1 (copy), ReactModule (copy), StateLayers (copy), Width (copy), UseAlertVariantsModule (copy), ButtonVariantModule (copy), AlertConstantsModule (copy), IconVariant (copy), AlertSeverityModule (copy), IsBuilderIconModule (copy), IconModule (copy), IconSizeModule (copy), ViewModule (copy), WrappingRichText (copy), TextModule (copy), FlagsModule (copy), TextOverflowModule (copy), LinkModule (copy), EscapeRichTextModule (copy), StateLayerAffordanceModule (copy), ButtonGroupModule (copy), InputSizeModule (copy), CloseAffordanceModule (copy), CloseAffordanceVariantModule (copy), WithCommonPropsModule (copy), AlertVariantModule (copy)
	local WithDefaultsModuleResult1 = nil
	local Callback = nil
	local Callback1 = nil
	local UseRefResult = nil
	local CResult = ReactCompilerRuntimeModule.c(54)
	local WithDefaultsModuleResult = WithDefaultsModule(p5, config)
	WithDefaultsModuleResult1 = WithDefaultsModuleResult
	local UseTokensModuleResult = UseTokensModule()
	local Entry = config1[WithDefaultsModuleResult1.variant] or WithDefaultsModuleResult1.variant
	local UseStateResult, UseStateResult2 = ReactModule.useState(Vector2.zero)
	Callback = UseStateResult2
	local UseResult = ReactModule.useCallback(function(Frame)
		-- upvalues: Callback (ref), WithDefaultsModuleResult1 (ref)
		Callback(Frame.AbsoluteSize)
		
		if WithDefaultsModuleResult1.onAbsoluteSizeChanged then
			WithDefaultsModuleResult1.onAbsoluteSizeChanged(Frame)
		end
	end, { WithDefaultsModuleResult1.onAbsoluteSizeChanged })
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(0)
	Callback1 = UseStateResult2_1
	local UseResult1 = ReactModule.useCallback(function(Frame)
		-- upvalues: Callback1 (ref)
		Callback1(Frame.AbsoluteSize.X)
	end, {})
	local Actions = WithDefaultsModuleResult.actions
	local Link = WithDefaultsModuleResult.link
	local CResultEntry = CResult[3]
	
	if CResult[1] ~= Actions or CResult[2] ~= Link then
		CResultEntry = StateLayers[1](WithDefaultsModuleResult1.link, WithDefaultsModuleResult1.actions)
		CResult[1] = Actions
		CResult[2] = Link
		CResult[3] = CResultEntry
	end
	UseRefResult = ReactModule.useRef(false)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (ref), Callback1 (ref)
		if UseRefResult.current then
			Callback1(0)
		end
		UseRefResult.current = true
	end, { CResultEntry })
	local IsXBelow: boolean = UseStateResult.X > 0 and UseStateResult.X <= Width
	local ScaledX = UseStateResult.X * 0.3
	local IsXBelow1: boolean = if IsXBelow then IsXBelow else ScaledX > 0 and ScaledX < UseStateResult1
	local UseAlertVariantsModuleResult = UseAlertVariantsModule(UseTokensModuleResult, WithDefaultsModuleResult1.severity, Entry, IsXBelow1)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: WithDefaultsModuleResult1 (ref), ButtonVariantModule (upval)
		if not WithDefaultsModuleResult1.actions then
			return nil
		end
		local List = {
			{
				text = WithDefaultsModuleResult1.actions.primary.text,
				onActivated = WithDefaultsModuleResult1.actions.primary.onActivated,
				variant = ButtonVariantModule.Standard
			}
		}
		
		if WithDefaultsModuleResult1.actions.secondary then
			table.insert(List, {
				text = WithDefaultsModuleResult1.actions.secondary.text,
				onActivated = WithDefaultsModuleResult1.actions.secondary.onActivated,
				variant = ButtonVariantModule.Utility
			})
		end
		return List
	end, { WithDefaultsModuleResult1.actions })
	local SEVERITYTOICONEntry = AlertConstantsModule.SEVERITY_TO_ICON[WithDefaultsModuleResult1.severity]
	local Filled = IconVariant.Filled
	local IconBackplate = UseAlertVariantsModuleResult.iconBackplate
	local Icon = WithDefaultsModuleResult1.icon
	local Name = nil
	local Variant = nil
	local IconBackplate1 = nil
	
	if Icon ~= nil and WithDefaultsModuleResult1.severity == AlertSeverityModule.Info then
		local Icon1 = if typeof(Icon) == "string" then Icon else Icon.name
		local Name1 = nil
		local v1 = nil
		local Variant2 = nil
		
		if IsBuilderIconModule(Icon1) then
			local Variant1 = typeof(Icon) == "table" and Icon.variant
			Name1 = Icon1
			Variant2 = if Variant1 then Icon.variant else IconVariant.Filled
			v1 = nil
		else
			Name1 = SEVERITYTOICONEntry
			Variant2 = Filled
			v1 = IconBackplate
		end
		Name = Name1
		Variant = Variant2
		IconBackplate1 = v1
	else
		Name = SEVERITYTOICONEntry
		Variant = Filled
		IconBackplate1 = IconBackplate
	end
	local JsxResult6 = ReactCompilerRuntimeModule.jsx(IconModule, {
		LayoutOrder = 2,
		ZIndex = 2,
		name = Name,
		size = IconSizeModule.Medium,
		variant = Variant,
		style = UseAlertVariantsModuleResult.icon.style,
		testId = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--icon"
	})
	local JsxResult7 = ReactCompilerRuntimeModule.jsx(ViewModule, {
		tag = "align-y-center size-0-800 auto-x",
		LayoutOrder = 1
	}, {
		Content = if IconBackplate1 then ReactCompilerRuntimeModule.jsx(ViewModule, {
			LayoutOrder = 1,
			Size = UseAlertVariantsModuleResult.iconFrame.Size
		}, {
			Backplate = ReactCompilerRuntimeModule.jsx(ViewModule, {
				LayoutOrder = 1,
				ZIndex = 1,
				Size = IconBackplate1.Size,
				Position = IconBackplate1.Position,
				tag = IconBackplate1.tag,
				backgroundStyle = IconBackplate1.backgroundStyle,
				testId = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--icon-backplate"
			}),
			Icon = JsxResult6
		}) else JsxResult6
	})
	local JsxResult8 = if WithDefaultsModuleResult1.richText then ReactCompilerRuntimeModule.jsx(WrappingRichText, {
		LayoutOrder = 2,
		slot = UseAlertVariantsModuleResult.message,
		text = WithDefaultsModuleResult1.text,
		testId = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--message",
		alertWidth = UseStateResult.X
	}) else ReactCompilerRuntimeModule.jsx(TextModule, {
		LayoutOrder = 2,
		Text = WithDefaultsModuleResult1.text,
		tag = UseAlertVariantsModuleResult.message.tag,
		padding = UseAlertVariantsModuleResult.message.padding,
		testId = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--message"
	})
	local UseResult2 = if IsXBelow1 then nil else UseResult1
	local Trailing = nil
	
	if WithDefaultsModuleResult1.link and FlagsModule.FoundationAlertUseLink then
		local Tag = UseAlertVariantsModuleResult.linkContainer.tag
		local Padding = UseAlertVariantsModuleResult.link.padding
		local Text = WithDefaultsModuleResult1.link.text
		local OnActivated = WithDefaultsModuleResult1.link.onActivated
		local Wrap = if IsXBelow1 then TextOverflowModule.Wrap else TextOverflowModule.None
		local Text1 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--link"
		local OnActivated1 = WithDefaultsModuleResult.link.onActivated
		local Text2 = WithDefaultsModuleResult.link.text
		local _ = CResult[21]
		local JsxResult5 = CResult[22]
		
		if CResult[14] ~= OnActivated1 or CResult[15] ~= Text2 or (CResult[16] ~= Padding or CResult[17] ~= Tag or CResult[18] ~= UseResult2 or CResult[19] ~= Wrap or CResult[20] ~= Text1) then
			local JsxResult4 = ReactCompilerRuntimeModule.jsx(LinkModule, {
				hasUnderline = true,
				text = Text,
				onActivated = OnActivated,
				textOverflow = Wrap,
				testId = Text1
			})
			JsxResult5 = ReactCompilerRuntimeModule.jsx(ViewModule, {
				LayoutOrder = 3,
				tag = Tag,
				padding = Padding,
				onAbsoluteSizeChanged = UseResult2
			}, { Link = JsxResult4 })
			CResult[14] = OnActivated1
			CResult[15] = Text2
			CResult[16] = Padding
			CResult[17] = Tag
			CResult[18] = UseResult2
			CResult[19] = Wrap
			CResult[20] = Text1
			CResult[21] = JsxResult4
			CResult[22] = JsxResult5
		end
		Trailing = JsxResult5
	else
		local JsxResult12 = nil
		if WithDefaultsModuleResult1.link then
			local JsxResult10 = nil
			if IsXBelow1 then
				local Link1 = UseAlertVariantsModuleResult.link
				local Text3 = ("<u>" .. tostring((EscapeRichTextModule(WithDefaultsModuleResult1.link.text)))) .. "</u>"
				local Text4 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--link"
				local OnActivated2 = WithDefaultsModuleResult1.link.onActivated
				local StateLayer = StateLayers[2]
				
				if StateLayer == false then
					StateLayer = { affordance = StateLayerAffordanceModule.None }
					StateLayers[2] = StateLayer
				end
				local OnActivated3 = WithDefaultsModuleResult.link.onActivated
				local JsxResult3 = CResult[13]
				
				if CResult[8] ~= OnActivated3 or (CResult[9] ~= UseStateResult.X or CResult[10] ~= Link1 or CResult[11] ~= Text3 or CResult[12] ~= Text4) then
					JsxResult3 = ReactCompilerRuntimeModule.jsx(WrappingRichText, {
						LayoutOrder = 3,
						slot = Link1,
						text = Text3,
						testId = Text4,
						alertWidth = UseStateResult.X,
						onActivated = OnActivated2,
						stateLayer = StateLayer
					})
					CResult[8] = OnActivated3
					CResult[9] = UseStateResult.X
					CResult[10] = Link1
					CResult[11] = Text3
					CResult[12] = Text4
					CResult[13] = JsxResult3
				end
				JsxResult10 = JsxResult3
			else
				local StateLayer1 = StateLayers[3]
				
				if StateLayer1 == false then
					StateLayer1 = { affordance = StateLayerAffordanceModule.None }
					StateLayers[3] = StateLayer1
				end
				JsxResult10 = ReactCompilerRuntimeModule.jsx(TextModule, {
					RichText = true,
					LayoutOrder = 3,
					Text = ("<u>" .. tostring((EscapeRichTextModule(WithDefaultsModuleResult1.link.text)))) .. "</u>",
					tag = UseAlertVariantsModuleResult.link.tag,
					padding = UseAlertVariantsModuleResult.link.padding,
					stateLayer = StateLayer1,
					onActivated = WithDefaultsModuleResult1.link.onActivated,
					testId = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--link",
					onAbsoluteSizeChanged = UseResult2
				})
			end
			JsxResult12 = JsxResult10
		else
			local JsxResult2 = nil
			if UseMemoResult then
				local Text5 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--actions"
				local JsxResult1 = CResult[7]
				
				if CResult[4] ~= UseMemoResult or CResult[5] ~= UseResult2 or CResult[6] ~= Text5 then
					JsxResult1 = ReactCompilerRuntimeModule.jsx(ButtonGroupModule, {
						LayoutOrder = 3,
						buttons = UseMemoResult,
						size = InputSizeModule.Small,
						testId = Text5,
						onAbsoluteSizeChanged = UseResult2
					})
					CResult[4] = UseMemoResult
					CResult[5] = UseResult2
					CResult[6] = Text5
					CResult[7] = JsxResult1
				end
				JsxResult2 = JsxResult1
			else
				JsxResult2 = nil
			end
			JsxResult12 = JsxResult2
		end
		Trailing = JsxResult12
	end
	local Close = nil
	if WithDefaultsModuleResult1.onClose then
		local OnClose = WithDefaultsModuleResult1.onClose
		local Text = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--close"
		local OnClose1 = WithDefaultsModuleResult.onClose
		local CResultEntry1 = CResult[25]
		
		if CResult[23] ~= OnClose1 or CResult[24] ~= Text then
			CResultEntry1 = ReactCompilerRuntimeModule.jsx(CloseAffordanceModule, {
				LayoutOrder = 4,
				onActivated = OnClose,
				size = InputSizeModule.Small,
				variant = CloseAffordanceVariantModule.Utility,
				testId = Text
			})
			CResult[23] = OnClose1
			CResult[24] = Text
			CResult[25] = CResultEntry1
		end
		Close = CResultEntry1
	else
		Close = nil
	end
	local config2 = nil
	if IsXBelow1 then
		local Tag = UseAlertVariantsModuleResult.stack.tag
		local Text6 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--stack"
		local JsxResult = CResult[30]
		
		if CResult[26] ~= Tag or (CResult[27] ~= JsxResult8 or CResult[28] ~= Trailing or CResult[29] ~= Text6) then
			JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, { LayoutOrder = 2, tag = Tag, testId = Text6 }, { Message = JsxResult8, Trailing = Trailing })
			CResult[26] = Tag
			CResult[27] = JsxResult8
			CResult[28] = Trailing
			CResult[29] = Text6
			CResult[30] = JsxResult
		end
		config2 = { Icon = JsxResult7, Stack = JsxResult, Close = Close }
	else
		config2 = {
			Icon = JsxResult7,
			Message = JsxResult8,
			Trailing = Trailing,
			Close = Close
		}
	end
	local BackgroundStyle = UseAlertVariantsModuleResult.container.backgroundStyle
	local Tag = UseAlertVariantsModuleResult.container.tag
	local WithCommonPropsModuleResult = CResult[36]
	
	if CResult[31] ~= Ref or CResult[32] ~= WithDefaultsModuleResult or CResult[33] ~= UseResult or (CResult[34] ~= BackgroundStyle or CResult[35] ~= Tag) then
		WithCommonPropsModuleResult = WithCommonPropsModule(WithDefaultsModuleResult1, {
			tag = UseAlertVariantsModuleResult.container.tag,
			backgroundStyle = UseAlertVariantsModuleResult.container.backgroundStyle,
			ref = Ref
		})
		WithCommonPropsModuleResult.onAbsoluteSizeChanged = UseResult
		CResult[31] = Ref
		CResult[32] = WithDefaultsModuleResult
		CResult[33] = UseResult
		CResult[34] = BackgroundStyle
		CResult[35] = Tag
		CResult[36] = WithCommonPropsModuleResult
	end
	local config3 = nil
	if Entry == AlertVariantModule.System then
		local Size = UseAlertVariantsModuleResult.border.Size
		local BackgroundStyle1 = UseAlertVariantsModuleResult.border.backgroundStyle
		local Text7 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--top-border"
		local JsxResult11 = CResult[40]
		
		if CResult[37] ~= Size or (CResult[38] ~= BackgroundStyle1 or CResult[39] ~= Text7) then
			JsxResult11 = ReactCompilerRuntimeModule.jsx(ViewModule, {
				LayoutOrder = 1,
				Size = Size,
				backgroundStyle = BackgroundStyle1,
				testId = Text7
			})
			CResult[37] = Size
			CResult[38] = BackgroundStyle1
			CResult[39] = Text7
			CResult[40] = JsxResult11
		end
		local Tag1 = UseAlertVariantsModuleResult.main.tag
		local CResultEntry2 = CResult[43]
		
		if CResult[41] ~= Tag1 or CResult[42] ~= config2 then
			CResultEntry2 = ReactCompilerRuntimeModule.jsx(ViewModule, { LayoutOrder = 2, tag = Tag1 }, config2)
			CResult[41] = Tag1
			CResult[42] = config2
			CResult[43] = CResultEntry2
		end
		local Size1 = UseAlertVariantsModuleResult.border.Size
		local BackgroundStyle2 = UseAlertVariantsModuleResult.border.backgroundStyle
		local Text8 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--bottom-border"
		local JsxResult9 = CResult[47]
		
		if CResult[44] ~= Size1 or (CResult[45] ~= BackgroundStyle2 or CResult[46] ~= Text8) then
			JsxResult9 = ReactCompilerRuntimeModule.jsx(ViewModule, {
				LayoutOrder = 3,
				Size = Size1,
				backgroundStyle = BackgroundStyle2,
				testId = Text8
			})
			CResult[44] = Size1
			CResult[45] = BackgroundStyle2
			CResult[46] = Text8
			CResult[47] = JsxResult9
		end
		local CResultEntry21 = CResult[51]
		
		if CResult[48] ~= JsxResult11 or CResult[49] ~= CResultEntry2 or CResult[50] ~= JsxResult9 then
			CResultEntry21 = {
				TopBorder = JsxResult11,
				Main = CResultEntry2,
				BottomBorder = JsxResult9
			}
			CResult[48] = JsxResult11
			CResult[49] = CResultEntry2
			CResult[50] = JsxResult9
			CResult[51] = CResultEntry21
		end
		config3 = CResultEntry21
	else
		config3 = config2
	end
	local CResultEntry3 = CResult[54]
	
	if CResult[52] ~= WithCommonPropsModuleResult or CResult[53] ~= config3 then
		CResultEntry3 = ReactModule.createElement(ViewModule, WithCommonPropsModuleResult, config3)
		CResult[52] = WithCommonPropsModuleResult
		CResult[53] = config3
		CResult[54] = CResultEntry3
	end
	return CResultEntry3
end))