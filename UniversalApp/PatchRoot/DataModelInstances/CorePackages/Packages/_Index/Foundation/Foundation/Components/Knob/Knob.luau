local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local _ = require(Parent.BuilderIcons)
local DashModule = require(Parent.Dash)
local ReactModule = require(Parent.React)
local ReactIsModule = require(Parent.ReactIs)
local Components = Foundation.Components
local ConstantsModule = require(Foundation.Constants)
local IconModule = require(Components.Icon)
local _ = require(Components.Types)
local ViewModule = require(Components.View)
local BlendTransparenciesModule = require(Foundation.Utility.blendTransparencies)
local MapBindableModule = require(Foundation.Utility.mapBindable)
local UseBindableModule = require(Foundation.Utility.useBindable)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local UseKnobVariantsModule = require(script.Parent.useKnobVariants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local UsePresentationContextFunction = require(Foundation.Providers.Style.PresentationContext).usePresentationContext
local ColorNamespaceModule = require(Foundation.Enums.ColorNamespace)
local config = {
	hasShadow = true,
	isDisabled = false,
	testId = "--foundation-knob",
	size = require(Foundation.Enums.InputSize).Medium
}
local list = {
	function(p1)
		return p1.Transparency or 0
	end,
	function(p1)
		-- upvalues: BlendTransparenciesModule (copy), ConstantsModule (copy)
		return {
			Color3 = p1.Color3,
			Transparency = BlendTransparenciesModule(p1.Transparency, ConstantsModule.DISABLED_TRANSPARENCY)
		}
	end,
	function(p1)
		-- upvalues: BlendTransparenciesModule (copy), ConstantsModule (copy)
		return {
			Color3 = p1.Color3,
			Transparency = BlendTransparenciesModule(p1.Transparency, ConstantsModule.DISABLED_TRANSPARENCY)
		}
	end,
	function(p1: number): boolean
		return p1 < 1
	end
}

return ReactModule.memo(function(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), UseTokensModule (copy), UsePresentationContextFunction (copy), ColorNamespaceModule (copy), UseKnobVariantsModule (copy), MapBindableModule (copy), list (copy), UseBindableModule (copy), ReactModule (copy), ReactIsModule (copy), WithCommonPropsModule (copy), ViewModule (copy), IconModule (copy), DashModule (copy), BlendTransparenciesModule (copy), ConstantsModule (copy)
	local WithDefaultsModuleResult = nil
	local UseKnobVariantsModuleResult = nil
	local CResult = ReactCompilerRuntimeModule.c(9)
	WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	local UseTokensModuleResult = UseTokensModule()
	local UsePresentationContextResult = UsePresentationContextFunction()
	UseKnobVariantsModuleResult = UseKnobVariantsModule(UseTokensModuleResult, WithDefaultsModuleResult.size, UsePresentationContextResult and UsePresentationContextResult.colorNamespace == ColorNamespaceModule.Inverse)
	local Style = WithDefaultsModuleResult.style or UseKnobVariantsModuleResult.knob.style
	local MapBindableModuleResult = MapBindableModule(Style, list[1])
	local UseBindableModuleResult = UseBindableModule(if WithDefaultsModuleResult.stroke then WithDefaultsModuleResult.stroke.Transparency else nil)
	local UseBindableModuleResult1 = UseBindableModule(Style)
	local UseBindableModuleResult2 = UseBindableModule(UseKnobVariantsModuleResult.knob.style)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: UseKnobVariantsModuleResult (ref), WithDefaultsModuleResult (ref), ReactIsModule (upval)
		local Size = UseKnobVariantsModuleResult.knob.size
		
		if WithDefaultsModuleResult.stroke and WithDefaultsModuleResult.stroke.Thickness then
			if ReactIsModule.isBinding(WithDefaultsModuleResult.stroke.Thickness) then
				return WithDefaultsModuleResult.stroke.Thickness:map(function(p2: number): UDim2
					-- upvalues: Size (ref)
					return Size - UDim2.fromOffset(p2 * 2, p2 * 2)
				end)
			end
			local Thickness: number = WithDefaultsModuleResult.stroke.Thickness
			Size -= UDim2.fromOffset(Thickness * 2, Thickness * 2)
		end
		return Size
	end, {
		UseKnobVariantsModuleResult,
		WithDefaultsModuleResult.stroke
	})
	local WithCommonPropsModuleResult = WithCommonPropsModule(WithDefaultsModuleResult, {
		Size = UseKnobVariantsModuleResult.knob.size,
		isDisabled = WithDefaultsModuleResult.isDisabled
	})
	local JsxResult = nil
	
	if WithDefaultsModuleResult.icon then
		JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, {
			ZIndex = 4,
			tag = UseKnobVariantsModuleResult.knob.tag,
			Size = UseMemoResult,
			backgroundStyle = UseKnobVariantsModuleResult.iconContainer.backgroundStyle
		}, ReactCompilerRuntimeModule.jsx(IconModule, {
			name = WithDefaultsModuleResult.icon.name,
			variant = WithDefaultsModuleResult.icon.variant,
			style = if WithDefaultsModuleResult.isDisabled then UseBindableModuleResult2.map(UseBindableModuleResult2, list[2]) else UseKnobVariantsModuleResult.knob.style,
			size = UseKnobVariantsModuleResult.knob.iconSize,
			testId = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--icon"
		}))
	else
		local MapResult = UseBindableModuleResult.map(UseBindableModuleResult, function(p2)
			-- upvalues: WithDefaultsModuleResult (ref), DashModule (upval), BlendTransparenciesModule (upval), ConstantsModule (upval)
			local Stroke = WithDefaultsModuleResult.stroke
			
			if WithDefaultsModuleResult.stroke and p2 ~= nil and WithDefaultsModuleResult.isDisabled then
				Stroke = DashModule.join(Stroke, {
					Transparency = BlendTransparenciesModule(p2, ConstantsModule.DISABLED_TRANSPARENCY)
				})
			end
			return Stroke
		end)
		JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = UseKnobVariantsModuleResult.knob.tag,
			backgroundStyle = if WithDefaultsModuleResult.isDisabled then UseBindableModuleResult1.map(UseBindableModuleResult1, list[3]) else Style,
			Size = UseMemoResult,
			stroke = MapResult.getValue(MapResult),
			ZIndex = 4,
			testId = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--circle"
		})
	end
	local Shadow = nil
	if WithDefaultsModuleResult.hasShadow and not WithDefaultsModuleResult.isDisabled then
		local MapBindableModuleResult1 = MapBindableModule(MapBindableModuleResult, list[4])
		local Text = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--shadow"
		local CResultEntry = CResult[5]
		
		if CResult[1] ~= MapBindableModuleResult or CResult[2] ~= UseMemoResult or CResult[3] ~= MapBindableModuleResult1 or CResult[4] ~= Text then
			CResultEntry = ReactCompilerRuntimeModule.jsx(ViewModule, {
				tag = "position-center-center anchor-center-center radius-circle shadow-raised-100",
				ZIndex = 3,
				GroupTransparency = MapBindableModuleResult,
				Size = UseMemoResult,
				Visible = MapBindableModuleResult1,
				testId = Text
			})
			CResult[1] = MapBindableModuleResult
			CResult[2] = UseMemoResult
			CResult[3] = MapBindableModuleResult1
			CResult[4] = Text
			CResult[5] = CResultEntry
		end
		Shadow = CResultEntry
	else
		Shadow = nil
	end
	local Element = CResult[9]
	
	if CResult[6] ~= WithCommonPropsModuleResult or CResult[7] ~= JsxResult or CResult[8] ~= Shadow then
		Element = ReactModule.createElement(ViewModule, WithCommonPropsModuleResult, { Icon = JsxResult, Shadow = Shadow })
		CResult[6] = WithCommonPropsModuleResult
		CResult[7] = JsxResult
		CResult[8] = Shadow
		CResult[9] = Element
	end
	return Element
end)