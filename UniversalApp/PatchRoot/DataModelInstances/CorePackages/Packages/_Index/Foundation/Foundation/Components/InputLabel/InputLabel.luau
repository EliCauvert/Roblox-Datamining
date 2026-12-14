local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local TextModule = require(Foundation.Components.Text)
local ReactModule = require(Foundation.Parent.React)
local TranslatorModule = require(Foundation.Utility.Localization.Translator)
local StateLayerAffordanceModule = require(Foundation.Enums.StateLayerAffordance)
local _ = require(Foundation.Components.Types)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local ControlStateModule = require(Foundation.Enums.ControlState)
local InputLabelSizeModule = require(Foundation.Enums.InputLabelSize)

local function _(InputLabel, None)
	-- upvalues: ReactModule (copy), TranslatorModule (copy)
	return if None == nil or None == ReactModule.None then InputLabel elseif None then InputLabel .. " *" else TranslatorModule:FormatByKey("CommonUI.Controls.Input.Optional", { inputLabel = InputLabel })
end

local config = {
	testId = "--foundation-input-label",
	size = InputLabelSizeModule.Medium
}
local list = {
	function(InputLabel, None)
		-- upvalues: ReactModule (copy), TranslatorModule (copy)
		return if None == nil or None == ReactModule.None then InputLabel elseif None then InputLabel .. " *" else TranslatorModule:FormatByKey("CommonUI.Controls.Input.Optional", { inputLabel = InputLabel })
	end
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), ReactModule (copy), ControlStateModule (copy), list (copy), StateLayerAffordanceModule (copy), InputLabelSizeModule (copy), WithCommonPropsModule (copy), TextModule (copy)
	local Label = nil
	local CResult = ReactCompilerRuntimeModule.c(9)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	Label = WithDefaultsModuleResult
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Label (ref), ControlStateModule (upval)
		return if Label.onHover == nil then nil else function(Hover)
			-- upvalues: Label (upval), ControlStateModule (upval)
			Label.onHover(Hover == ControlStateModule.Hover)
		end
	end, { Label.onHover })
	local Text = list[1](Label.Text, Label.isRequired)
	local RichText = Label.RichText
	local CResultEntry = CResult[2]
	
	if CResult[1] ~= true then
		CResultEntry = { Selectable = false }
		CResult[1] = true
		CResult[2] = CResultEntry
	end
	local OnActivated = if Label.isDisabled then nil else Label.onActivated
	local UseMemoResult1 = if Label.isDisabled then nil else UseMemoResult
	local CResultEntry1 = CResult[4]
	
	if CResult[3] ~= true then
		CResultEntry1 = { affordance = StateLayerAffordanceModule.None }
		CResult[3] = true
		CResult[4] = CResultEntry1
	end
	local TextStyle = Label.textStyle
	local IsDisabled = WithDefaultsModuleResult.isDisabled
	local Size = WithDefaultsModuleResult.size
	local CResultEntry2 = CResult[7]
	
	if CResult[5] ~= IsDisabled or CResult[6] ~= Size then
		CResultEntry2 = {
			["size-0 auto-xy text-wrap text-align-x-left text-align-y-top"] = true,
			["padding-top-xxsmall"] = Label.size ~= InputLabelSizeModule.XSmall,
			["content-muted"] = Label.isDisabled,
			["content-emphasis"] = not Label.isDisabled,
			["text-body-small"] = Label.size == InputLabelSizeModule.Small or Label.size == InputLabelSizeModule.XSmall,
			["text-body-medium"] = Label.size == InputLabelSizeModule.Medium,
			["text-body-large"] = Label.size == InputLabelSizeModule.Large
		}
		CResult[5] = IsDisabled
		CResult[6] = Size
		CResult[7] = CResultEntry2
	end
	local WithCommonPropsModuleResult = WithCommonPropsModule(Label, {
		Text = Text,
		RichText = RichText,
		selection = CResultEntry,
		onActivated = OnActivated,
		onStateChanged = UseMemoResult1,
		stateLayer = CResultEntry1,
		textStyle = TextStyle,
		tag = CResultEntry2,
		ref = Ref
	})
	local CResultEntry3 = CResult[9]
	
	if CResult[8] ~= WithCommonPropsModuleResult then
		CResultEntry3 = ReactModule.createElement(TextModule, WithCommonPropsModuleResult)
		CResult[8] = WithCommonPropsModuleResult
		CResult[9] = CResultEntry3
	end
	return CResultEntry3
end))