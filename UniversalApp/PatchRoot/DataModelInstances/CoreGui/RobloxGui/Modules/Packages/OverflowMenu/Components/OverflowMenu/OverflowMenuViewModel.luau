local Parent = script:FindFirstAncestor("Components").Parent.Parent
local CloseParentControllerOnDisposeModule = require(Parent.PageRuntime.closeParentControllerOnDispose)
local CreateTetheredRevealModule = require(Parent.PageRuntime.createTetheredReveal)

return function(p1)
	-- upvalues: CloseParentControllerOnDisposeModule (copy), CreateTetheredRevealModule (copy)
	local Menu = p1.peekInputs().menu
	local Menu1 = if Menu == nil then p1.tethered("menu") else Menu
	
	if Menu ~= nil then
		CloseParentControllerOnDisposeModule(p1.scope, Menu1)
	end
	local TetheredRevealModule = CreateTetheredRevealModule(p1.scope, Menu1)
	local MenuItems = nil
	local t = {}
	
	return {
		isVisible = function(p2)
			-- upvalues: p1 (copy), Menu1 (copy)
			return p1.inputs(p2).shouldShowAnchor == true or Menu1.isOpen(p2)
		end,
		isOpen = Menu1.isOpen,
		hasOverflowButton = function(p2): boolean
			-- upvalues: p1 (copy)
			return p1.inputs(p2).hasOverflowButton == true
		end,
		anchorPoint = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).anchorPoint
		end,
		anchorPosition = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).anchorPosition
		end,
		zIndex = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).zIndex
		end,
		layoutOrder = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).layoutOrder
		end,
		buttonIcon = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).buttonIcon
		end,
		buttonIconSize = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).buttonIconSize
		end,
		buttonVariant = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).buttonVariant
		end,
		buttonIconBackgroundStyle = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).buttonIconBackgroundStyle
		end,
		buttonTag = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).buttonTag
		end,
		isButtonCircular = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).isButtonCircular
		end,
		menuWidth = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).menuWidth
		end,
		popoverAlign = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).popoverAlign
		end,
		popoverSide = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).popoverSide
		end,
		menuItems = function(p2)
			-- upvalues: p1 (copy), MenuItems (ref), t (ref), Menu1 (copy)
			local MenuItems1 = p1.inputs(p2).menuItems
			
			if MenuItems1 == MenuItems then
				return t
			end
			local List = {}
			
			for _, value in MenuItems1 do
				table.insert(List, {
					icon = value.icon,
					id = value.id,
					text = value.text,
					onActivated = function()
						-- upvalues: value (copy), Menu1 (upval)
						task.spawn(function()
							-- upvalues: value (upval)
							value.onActivated()
						end)
						Menu1.close()
					end
				})
			end
			MenuItems = MenuItems1
			t = List
			
			return List
		end,
		onToggle = Menu1.toggle,
		onClose = Menu1.close,
		onTetheredRef = TetheredRevealModule
	}
end