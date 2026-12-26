-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local BadgeModule = require(Foundation.Components.Badge)
local BadgeVariantModule = require(Foundation.Enums.BadgeVariant)
local _ = require(script.Parent.PaneTypes)
local TextModule = require(Foundation.Components.Text)
local ViewModule = require(Foundation.Components.View)
local UsePaneItemVariantsModule = require(script.Parent.usePaneItemVariants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)

return ReactModule.memo(function(Frame)
	-- upvalues: UseTokensModule (copy), UsePaneItemVariantsModule (copy), ReactModule (copy), ViewModule (copy), TextModule (copy), BadgeModule (copy), BadgeVariantModule (copy)
	local UsePaneItemVariantsModuleResult = UsePaneItemVariantsModule(UseTokensModule(), Frame.depth, Frame.isActive)
	
	return ReactModule.createElement(ViewModule, {
		LayoutOrder = Frame.LayoutOrder,
		onActivated = if Frame.onActivated == nil then nil else function()
			-- upvalues: Frame (copy)
			if Frame.onActivated ~= nil then
				Frame.onActivated(Frame.item)
			end
		end,
		padding = UsePaneItemVariantsModuleResult.container.padding,
		tag = UsePaneItemVariantsModuleResult.container.tag,
		testId = Frame.testId
	}, {
		Text = ReactModule.createElement(TextModule, {
			LayoutOrder = 1,
			tag = UsePaneItemVariantsModuleResult.text.tag,
			testId = `{Frame.testId}--text`,
			Text = Frame.item.text
		}),
		Badge = if Frame.item.badge == nil then nil else ReactModule.createElement(BadgeModule, {
			LayoutOrder = 2,
			testId = `{Frame.testId}--badge`,
			text = Frame.item.badge,
			variant = BadgeVariantModule.Neutral
		})
	})
end)