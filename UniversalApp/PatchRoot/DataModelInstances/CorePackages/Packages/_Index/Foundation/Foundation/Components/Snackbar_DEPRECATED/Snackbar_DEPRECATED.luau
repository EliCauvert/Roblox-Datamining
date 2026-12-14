local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local DashModule = require(Parent.Dash)
local ReactModule = require(Parent.React)
local IconVariant = require(Parent.BuilderIcons).IconVariant
local CloseAffordanceModule = require(Foundation.Components.CloseAffordance)
local CloseAffordanceVariantModule = require(Foundation.Enums.CloseAffordanceVariant)
local ColorNamespaceModule = require(Foundation.Enums.ColorNamespace)
local IconModule = require(Foundation.Components.Icon)
local InputSizeModule = require(Foundation.Enums.InputSize)
local PresentationContextModule = require(Foundation.Providers.Style.PresentationContext)
local StateLayerModeModule = require(Foundation.Enums.StateLayerMode)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseScaledValueModule = require(Foundation.Utility.useScaledValue)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local config = { testId = "--foundation-snackbar" }
local config1 = { colorNamespace = ColorNamespaceModule.Inverse }
local StateLayers = { false, false }

local function Snackbar(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), Snackbar (copy), WithDefaultsModule (copy), config (copy), UseTokensModule (copy), UseScaledValueModule (copy), IconVariant (copy), WithCommonPropsModule (copy), StateLayers (copy), config1 (copy), ReactModule (copy), IconModule (copy), DashModule (copy), TextModule (copy), ViewModule (copy), StateLayerModeModule (copy), CloseAffordanceModule (copy), InputSizeModule (copy), CloseAffordanceVariantModule (copy), PresentationContextModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(42, Snackbar)
	local CgResultEntry = CgResult[2]
	
	if CgResult[1] ~= p1 then
		CgResultEntry = WithDefaultsModule(p1, config)
		CgResult[1] = p1
		CgResult[2] = CgResultEntry
	end
	local UseTokensModuleResult = UseTokensModule()
	local IsNotIconMatch: boolean = CgResultEntry.icon and CgResultEntry.icon ~= ""
	local IsNotTextMatch: boolean = CgResultEntry.action ~= nil and CgResultEntry.action.text ~= ""
	local IsNotTextMatch1: boolean = IsNotTextMatch or CgResultEntry.onClose ~= nil
	local IsNotIconMatch1: boolean = IsNotIconMatch or IsNotTextMatch1
	local UseScaledValueModuleResult = UseScaledValueModule(371)
	local UseScaledValueModuleResult1 = UseScaledValueModule(if IsNotIconMatch then 304 else 272)
	local Icon1 = nil
	
	if typeof(CgResultEntry.icon) == "string" then
		local Icon = CgResultEntry.icon
		local CgResultEntry1 = CgResult[4]
		
		if CgResult[3] ~= Icon then
			CgResultEntry1 = { name = Icon, variant = IconVariant.Regular }
			CgResult[3] = Icon
			CgResult[4] = CgResultEntry1
		end
		Icon1 = CgResultEntry1
	else
		Icon1 = CgResultEntry.icon
	end
	local ScaledFontSize = UseTokensModuleResult.Typography.CaptionLarge.FontSize * UseTokensModuleResult.Typography.CaptionLarge.LineHeight * 2
	local Action = CgResultEntry.action
	local _UDim2: UDim2 = if IsNotTextMatch1 then UDim2.fromOffset(UseScaledValueModuleResult, 0) else UDim2.fromOffset(0, 0)
	local SizeConstraint = nil
	
	if IsNotTextMatch1 then
		SizeConstraint = nil
	else
		local _Vector2 = Vector2.new(UseScaledValueModuleResult1, 1e999)
		local CgResultEntry2 = CgResult[6]
		
		if CgResult[5] ~= _Vector2 then
			CgResultEntry2 = { MinSize = Vector2.new(0, 0), MaxSize = _Vector2 }
			CgResult[5] = _Vector2
			CgResult[6] = CgResultEntry2
		end
		SizeConstraint = CgResultEntry2
	end
	local CgResultEntry3 = CgResult[9]
	
	if CgResult[7] ~= IsNotTextMatch1 or CgResult[8] ~= IsNotIconMatch1 then
		CgResultEntry3 = {
			["row align-y-center gap-large padding-y-xsmall radius-medium bg-system-contrast"] = true,
			["padding-left-large"] = not IsNotIconMatch1,
			["padding-left-medium"] = IsNotIconMatch1,
			["auto-xy padding-right-large"] = not IsNotTextMatch1,
			["auto-y padding-right-small"] = IsNotTextMatch1
		}
		CgResult[7] = IsNotTextMatch1
		CgResult[8] = IsNotIconMatch1
		CgResult[9] = CgResultEntry3
	end
	local WithCommonPropsModuleResult = WithCommonPropsModule(CgResultEntry, {
		Size = _UDim2,
		sizeConstraint = SizeConstraint,
		tag = CgResultEntry3,
		ref = Ref
	})
	local StateLayer = StateLayers[1]
	
	if StateLayer == false then
		StateLayer = { value = config1 }
		StateLayers[1] = StateLayer
	end
	local TestId = CgResultEntry.testId
	local Text = ("" .. tostring(TestId)) .. "--content"
	local Icon = nil
	
	if IsNotIconMatch then
		local Emphasis = UseTokensModuleResult.Inverse.Content.Emphasis
		local CgResultEntry4 = CgResult[13]
		
		if CgResult[10] ~= TestId or CgResult[11] ~= Emphasis or CgResult[12] ~= Icon1 then
			local Emphasis1 = UseTokensModuleResult.Inverse.Content.Emphasis
			local Text1 = ("" .. tostring(CgResultEntry.testId)) .. "--icon"
			local CgResultEntry5 = CgResult[16]
			
			if CgResult[14] ~= Emphasis1 or CgResult[15] ~= Text1 then
				CgResultEntry5 = { LayoutOrder = 1, style = Emphasis1, testId = Text1 }
				CgResult[14] = Emphasis1
				CgResult[15] = Text1
				CgResult[16] = CgResultEntry5
			end
			CgResultEntry4 = ReactModule.createElement(IconModule, (DashModule.join(Icon1, CgResultEntry5)))
			CgResult[10] = TestId
			CgResult[11] = Emphasis
			CgResult[12] = Icon1
			CgResult[13] = CgResultEntry4
		end
		Icon = CgResultEntry4
	else
		Icon = nil
	end
	local Title = CgResultEntry.title
	local _Vector2 = Vector2.new(1e999, ScaledFontSize)
	local CgResultEntry6 = CgResult[18]
	
	if CgResult[17] ~= _Vector2 then
		CgResultEntry6 = { MinSize = Vector2.new(0, 0), MaxSize = _Vector2 }
		CgResult[17] = _Vector2
		CgResult[18] = CgResultEntry6
	end
	local Text2 = ("" .. tostring(CgResultEntry.testId)) .. "--title"
	local _ = CgResult[24]
	local CgResultEntry7 = CgResult[25]
	
	if CgResult[19] ~= Title or CgResult[20] ~= Text or CgResult[21] ~= Icon or CgResult[22] ~= CgResultEntry6 or CgResult[23] ~= Text2 then
		local JsxResult = ReactCompilerRuntimeModule.jsx(TextModule, {
			LayoutOrder = 2,
			tag = "fill auto-xy text-caption-large text-wrap text-align-x-left text-truncate-split content-inverse-emphasis",
			Text = Title,
			sizeConstraint = CgResultEntry6,
			testId = Text2
		})
		CgResultEntry7 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			LayoutOrder = 1,
			tag = "row align-y-center fill gap-small auto-xy padding-y-small",
			testId = Text
		}, { Icon = Icon, Title = JsxResult })
		CgResult[19] = Title
		CgResult[20] = Text
		CgResult[21] = Icon
		CgResult[22] = CgResultEntry6
		CgResult[23] = Text2
		CgResult[24] = JsxResult
		CgResult[25] = CgResultEntry7
	end
	local Buttons = nil
	if IsNotTextMatch1 then
		local Text3 = ("" .. tostring(CgResultEntry.testId)) .. "--buttons"
		local Action1 = nil
		
		if IsNotTextMatch then
			local OnActivated = Action.onActivated
			local StateLayer1 = StateLayers[2]
			
			if StateLayer1 == false then
				StateLayer1 = { mode = StateLayerModeModule.Inverse }
				StateLayers[2] = StateLayer1
			end
			local Text31 = Action.text
			local Text4 = ("" .. tostring(CgResultEntry.testId)) .. "--action"
			local CgResultEntry8 = CgResult[29]
			
			if CgResult[26] ~= OnActivated or CgResult[27] ~= Text31 or CgResult[28] ~= Text4 then
				CgResultEntry8 = ReactCompilerRuntimeModule.jsx(TextModule, {
					LayoutOrder = 1,
					tag = "auto-xy padding-small text-label-medium radius-medium content-inverse-link",
					onActivated = OnActivated,
					stateLayer = StateLayer1,
					Text = Text31,
					testId = Text4
				})
				CgResult[26] = OnActivated
				CgResult[27] = Text31
				CgResult[28] = Text4
				CgResult[29] = CgResultEntry8
			end
			Action1 = CgResultEntry8
		else
			Action1 = nil
		end
		local CloseAffordance = nil
		if CgResultEntry.onClose == nil then
			CloseAffordance = nil
		else
			local OnClose = CgResultEntry.onClose
			local Text5 = ("" .. tostring(CgResultEntry.testId)) .. "--close-affordance"
			local CgResultEntry9 = CgResult[32]
			
			if CgResult[30] ~= OnClose or CgResult[31] ~= Text5 then
				CgResultEntry9 = ReactCompilerRuntimeModule.jsx(CloseAffordanceModule, {
					LayoutOrder = 2,
					onActivated = OnClose,
					size = InputSizeModule.Small,
					variant = CloseAffordanceVariantModule.Utility,
					testId = Text5
				})
				CgResult[30] = OnClose
				CgResult[31] = Text5
				CgResult[32] = CgResultEntry9
			end
			CloseAffordance = CgResultEntry9
		end
		local JsxResult = CgResult[36]
		
		if CgResult[33] ~= Text3 or CgResult[34] ~= Action1 or CgResult[35] ~= CloseAffordance then
			JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, {
				LayoutOrder = 2,
				tag = "row align-y-center gap-xsmall auto-xy",
				testId = Text3
			}, { Action = Action1, CloseAffordance = CloseAffordance })
			CgResult[33] = Text3
			CgResult[34] = Action1
			CgResult[35] = CloseAffordance
			CgResult[36] = JsxResult
		end
		Buttons = JsxResult
	else
		Buttons = nil
	end
	local CgResultEntry10 = CgResult[39]
	
	if CgResult[37] ~= CgResultEntry7 or CgResult[38] ~= Buttons then
		CgResultEntry10 = ReactModule.createElement(PresentationContextModule.Provider, StateLayer, { Content = CgResultEntry7, Buttons = Buttons })
		CgResult[37] = CgResultEntry7
		CgResult[38] = Buttons
		CgResult[39] = CgResultEntry10
	end
	local CgResultEntry9 = CgResult[42]
	
	if CgResult[40] ~= WithCommonPropsModuleResult or CgResult[41] ~= CgResultEntry10 then
		CgResultEntry9 = ReactModule.createElement(ViewModule, WithCommonPropsModuleResult, CgResultEntry10)
		CgResult[40] = WithCommonPropsModuleResult
		CgResult[41] = CgResultEntry10
		CgResult[42] = CgResultEntry9
	end
	return CgResultEntry9
end

return ReactModule.memo(ReactModule.forwardRef(Snackbar))