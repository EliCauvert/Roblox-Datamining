-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("AvatarWorkshop").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local IconName = FoundationModule.Enums.IconName
local IconSize = FoundationModule.Enums.IconSize
local StateLayerAffordance = FoundationModule.Enums.StateLayerAffordance

return function(Frame)
	-- upvalues: ReactModule (copy), FoundationModule (copy), IconName (copy), IconSize (copy), StateLayerAffordance (copy)
	return ReactModule.createElement(FoundationModule.View, {
		tag = "row gap-small size-full-0 auto-y padding-x-xlarge padding-y-small",
		testId = "avatar-workshop-compatibility-helper-text",
		LayoutOrder = Frame.LayoutOrder
	}, {
		Icon = ReactModule.createElement(FoundationModule.Icon, {
			tag = "content-emphasis",
			LayoutOrder = 1,
			name = IconName.CircleI,
			size = IconSize.Small
		}),
		Body = ReactModule.createElement(FoundationModule.View, {
			tag = "col fill size-0-0 auto-y padding-right-medium",
			LayoutOrder = 2
		}, {
			Message = ReactModule.createElement(FoundationModule.Text, {
				tag = "size-full-0 auto-y text-caption-small text-wrap text-align-x-left content-default",
				RichText = true,
				testId = "avatar-workshop-compatibility-view-details",
				LayoutOrder = 1,
				Text = Frame.message,
				stateLayer = { affordance = StateLayerAffordance.None },
				onActivated = Frame.onViewDetails
			})
		})
	})
end