-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("InExperienceSideSheet").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local Icon = FoundationModule.Icon
local IconName = FoundationModule.Enums.IconName
local IconSize = FoundationModule.Enums.IconSize
local Text = FoundationModule.Text
local View = FoundationModule.View

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), View (copy), Icon (copy), IconName (copy), IconSize (copy), Text (copy)
	return ReactModule.createElement(View, {
		tag = "row align-y-center gap-none size-full-1000 padding-left-xsmall radius-medium",
		testId = "side-sheet-traversal-button",
		LayoutOrder = p1.layoutOrder,
		onActivated = p1.onActivated
	}, {
		IconContainer = ReactModule.createElement(View, {
			tag = "align-x-center align-y-center size-1000",
			LayoutOrder = 1
		}, {
			Icon = ReactModule.createElement(Icon, { name = IconName.ChevronLargeLeft, size = IconSize.Medium })
		}),
		Label = ReactModule.createElement(Text, {
			LayoutOrder = 2,
			tag = "shrink auto-xy padding-x-small text-label-medium text-align-x-left text-truncate-end content-emphasis",
			Text = p1.text
		})
	})
end)