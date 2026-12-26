-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local Parent = script:FindFirstAncestor("AppBlox").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local Icon = FoundationModule.Icon
local View = FoundationModule.View
local Text = FoundationModule.Text
local WithDefaultsFunction = FoundationModule.Utility.withDefaults
local WithCommonPropsFunction = FoundationModule.Utility.withCommonProps
local IconSize = FoundationModule.Enums.IconSize
local IconPosition = FoundationModule.Enums.IconPosition
local Config = { testId = "--badge" }

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: WithDefaultsFunction (copy), Config (copy), UseTokensFunction (copy), IconSize (copy), ReactModule (copy), IconPosition (copy), Icon (copy), View (copy), WithCommonPropsFunction (copy), Text (copy)
	local WithDefaultsResult = WithDefaultsFunction(p1, Config)
	local UseTokensResult = UseTokensFunction()
	local XSmall = IconSize.XSmall
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: WithDefaultsResult (copy), IconPosition (upval)
		return if typeof(WithDefaultsResult.icon) == "string" then {
			name = WithDefaultsResult.icon,
			position = IconPosition.Left
		} else WithDefaultsResult.icon
	end, { WithDefaultsResult.icon })
	local Enabled: boolean = WithDefaultsResult.text ~= nil and #WithDefaultsResult.text > 0
	local Data = {
		container = {
			tag = "radius-circle row align-y-center align-x-center gap-xsmall",
			stroke = nil,
			backgroundStyle = UseTokensResult.Color.Shift.Shift_300
		},
		text = { tag = "auto-xy text-label-small" },
		content = { style = UseTokensResult.Color.Content.Emphasis }
	}
	
	if not Enabled then
		Data.container.tag ..= " size-600"
	else
		Data.container.tag ..= " size-0-600 auto-x padding-x-small"
	end
	local Element = if UseMemoResult == nil then nil else ReactModule.createElement(Icon, {
		name = UseMemoResult.name,
		variant = UseMemoResult.variant,
		size = XSmall,
		style = Data.content.style,
		LayoutOrder = if UseMemoResult.position == IconPosition.Left then 1 else 3,
		testId = `{WithDefaultsResult.testId}--icon`
	})
	
	return ReactModule.createElement(View, WithCommonPropsFunction(WithDefaultsResult, {
		backgroundStyle = Data.container.backgroundStyle,
		tag = Data.container.tag,
		ref = Ref
	}), {
		Icon = Element,
		Text = if Enabled then ReactModule.createElement(Text, {
			RichText = true,
			LayoutOrder = 2,
			Text = WithDefaultsResult.text,
			textStyle = Data.content.style,
			tag = Data.text.tag,
			testId = `{WithDefaultsResult.testId}--text`
		}) else nil
	})
end))