-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local TextModule = require(Foundation.Components.Text)
local ReactModule = require(Parent.React)
local TranslatorModule = require(Foundation.Utility.Localization.Translator)
local StateLayerAffordanceModule = require(Foundation.Enums.StateLayerAffordance)
local _ = require(Foundation.Components.Types)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local ControlStateModule = require(Foundation.Enums.ControlState)
local InputLabelSizeModule = require(Foundation.Enums.InputLabelSize)

local function labelText(InputLabel, IsRequired) --[[ Line: 43 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: ReactModule (copy), TranslatorModule (copy)
	return if IsRequired == nil or IsRequired == ReactModule.None then InputLabel elseif IsRequired then InputLabel .. " *" else TranslatorModule:FormatByKey("CommonUI.Controls.Input.Optional", { inputLabel = InputLabel })
end

local Data = {
	testId = "--foundation-input-label",
	size = InputLabelSizeModule.Medium
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: WithDefaultsModule (copy), Data (copy), ReactModule (copy), ControlStateModule (copy), TextModule (copy), WithCommonPropsModule (copy), TranslatorModule (copy), StateLayerAffordanceModule (copy), InputLabelSizeModule (copy), labelText (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, Data)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: WithDefaultsModuleResult (copy), ControlStateModule (upval)
		return if WithDefaultsModuleResult.onHover == nil then nil else function(Hover)
			-- upvalues: WithDefaultsModuleResult (upval), ControlStateModule (upval)
			WithDefaultsModuleResult.onHover(Hover == ControlStateModule.Hover)
		end
	end, { WithDefaultsModuleResult.onHover })
	local Text = WithDefaultsModuleResult.Text
	local IsRequired = WithDefaultsModuleResult.isRequired
	
	return ReactModule.createElement(TextModule, WithCommonPropsModule(WithDefaultsModuleResult, {
		Text = labelText(Text, IsRequired),
		RichText = WithDefaultsModuleResult.RichText,
		selection = { Selectable = false },
		onActivated = if WithDefaultsModuleResult.isDisabled then nil else WithDefaultsModuleResult.onActivated,
		onStateChanged = if WithDefaultsModuleResult.isDisabled then nil else UseMemoResult,
		stateLayer = { affordance = StateLayerAffordanceModule.None },
		textStyle = WithDefaultsModuleResult.textStyle,
		tag = {
			["size-0 auto-xy text-wrap text-align-x-left text-align-y-top"] = true,
			["padding-top-xxsmall"] = WithDefaultsModuleResult.size ~= InputLabelSizeModule.XSmall,
			["content-muted"] = WithDefaultsModuleResult.isDisabled,
			["content-emphasis"] = not WithDefaultsModuleResult.isDisabled,
			["text-body-small"] = WithDefaultsModuleResult.size == InputLabelSizeModule.Small or WithDefaultsModuleResult.size == InputLabelSizeModule.XSmall,
			["text-body-medium"] = WithDefaultsModuleResult.size == InputLabelSizeModule.Medium,
			["text-body-large"] = WithDefaultsModuleResult.size == InputLabelSizeModule.Large
		},
		ref = Ref
	}))
end))