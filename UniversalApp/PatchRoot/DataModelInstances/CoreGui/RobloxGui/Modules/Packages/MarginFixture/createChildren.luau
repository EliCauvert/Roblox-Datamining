local Parent = script:FindFirstAncestor("MarginFixture").Parent
local MenuItemsModule = require(script.Parent.menuItems)

return function(p1)
	-- upvalues: Parent (copy), MenuItemsModule (copy)
	local SignalsModule = require(Parent.Signals)
	local OverflowMenuModule = require(Parent.OverflowMenu.Components.OverflowMenu)
	local TetheredPopoverModule = require(Parent.TetheredPopover.Components.TetheredPopover)
	local MenuItems = {}
	
	for _, value in MenuItemsModule do
		table.insert(MenuItems, {
			id = value.id,
			text = value.text,
			onActivated = function() end
		})
	end
	return {
		popover = p1.createChild(TetheredPopoverModule.definition, SignalsModule.createComputed(function()
			return {}
		end)),
		menu = p1.createChild(OverflowMenuModule.definition, SignalsModule.createComputed(function()
			-- upvalues: MenuItems (copy)
			return {
				hasOverflowButton = true,
				buttonTag = "auto-xy radius-circle",
				shouldShowAnchor = true,
				menuItems = MenuItems
			}
		end))
	}
end