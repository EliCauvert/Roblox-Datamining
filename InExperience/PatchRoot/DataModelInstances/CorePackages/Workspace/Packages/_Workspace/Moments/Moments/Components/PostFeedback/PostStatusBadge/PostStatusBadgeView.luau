local Parent = script:FindFirstAncestor("Moments").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local SharedFlagsModule = require(Parent.SharedFlags)
local FoundationProvider = FoundationModule.FoundationProvider
local Icon = FoundationModule.Icon
local Text = FoundationModule.Text
local View = FoundationModule.View
local UseTokensFunction = FoundationModule.Hooks.useTokens
local ColorMode = FoundationModule.Enums.ColorMode
local IconSize = FoundationModule.Enums.IconSize
local FFlagMomentsPostFeedbackM2 = SharedFlagsModule.FFlagMomentsPostFeedbackM2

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
	-- upvalues: FFlagMomentsPostFeedbackM2 (copy), ReactModule (copy), View (copy), FoundationProvider (copy), ColorMode (copy), PillIcon (copy), Text (copy)
	return ReactModule.createElement(View, {
		testId = "moments-post-status-badge",
		tag = {
			["row position-top-left anchor-top-left size-full-0 auto-y padding-small"] = FFlagMomentsPostFeedbackM2,
			["position-top-left anchor-top-left auto-xy padding-small"] = not FFlagMomentsPostFeedbackM2
		},
		ZIndex = p1.ZIndex
	}, {
		DarkScope = ReactModule.createElement(FoundationProvider, { colorMode = ColorMode.Dark }, {
			Pill = ReactModule.createElement(View, {
				tag = {
					["row align-y-center shrink gap-xsmall size-0-600 auto-x padding-x-small radius-circle bg-over-media-300"] = FFlagMomentsPostFeedbackM2,
					["row align-y-center size-0-600 auto-x padding-x-small radius-circle bg-over-media-300"] = not FFlagMomentsPostFeedbackM2
				}
			}, {
				Icon = if FFlagMomentsPostFeedbackM2 and p1.icon ~= nil then ReactModule.createElement(PillIcon, { name = p1.icon }) else nil,
				Label = ReactModule.createElement(Text, {
					LayoutOrder = if FFlagMomentsPostFeedbackM2 then 2 else nil,
					tag = {
						["shrink auto-xy text-caption-medium text-no-wrap text-truncate-end content-emphasis"] = FFlagMomentsPostFeedbackM2,
						["auto-xy text-caption-medium content-emphasis"] = not FFlagMomentsPostFeedbackM2
					},
					Text = p1.label
				})
			})
		})
	})
end