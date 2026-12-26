-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local FoundationProvider = FoundationModule.FoundationProvider
local Icon = FoundationModule.Icon
local Text = FoundationModule.Text
local View = FoundationModule.View
local UseTokensFunction = FoundationModule.Hooks.useTokens
local ColorMode = FoundationModule.Enums.ColorMode
local IconSize = FoundationModule.Enums.IconSize

local function PillIcon(p1)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), Icon (copy), IconSize (copy)
	return ReactModule.createElement(Icon, {
		LayoutOrder = 1,
		testId = "moments-post-status-badge-icon",
		name = p1.name,
		size = IconSize.XSmall,
		style = UseTokensFunction().Color.Content.Emphasis
	})
end

return function(p1)
	-- upvalues: ReactModule (copy), View (copy), FoundationProvider (copy), ColorMode (copy), PillIcon (copy), Text (copy)
	return ReactModule.createElement(View, {
		tag = "row position-top-left anchor-top-left size-full-0 auto-y padding-small",
		testId = "moments-post-status-badge",
		ZIndex = p1.ZIndex
	}, {
		DarkScope = ReactModule.createElement(FoundationProvider, { colorMode = ColorMode.Dark }, {
			Pill = ReactModule.createElement(View, {
				tag = "row align-y-center shrink gap-xsmall size-0-600 auto-x padding-x-small radius-circle bg-over-media-300"
			}, {
				Icon = if p1.icon == nil then nil else ReactModule.createElement(PillIcon, { name = p1.icon }),
				Label = ReactModule.createElement(Text, {
					LayoutOrder = 2,
					tag = "shrink auto-xy text-caption-medium text-no-wrap text-truncate-end content-emphasis",
					Text = p1.label
				})
			})
		})
	})
end