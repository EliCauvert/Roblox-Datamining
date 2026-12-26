-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local AppNavBarModule = require(script:FindFirstAncestor("Moments").Parent.AppNavBar)

return function(p1)
	-- upvalues: AppNavBarModule (copy)
	local p2 = p1 or {}
	local VisibilityControl = p2.visibilityControl or AppNavBarModule.VisibilityControl
	local IsEnabled = (p2.isScrollAwayEnabled or AppNavBarModule.getScrollAwayEnabled)()
	
	return {
		isEnabled = IsEnabled,
		setVisible = function(p3)
			-- upvalues: IsEnabled (copy), VisibilityControl (copy)
			if not IsEnabled then return end
			if p3 then
				VisibilityControl.show()
			else
				VisibilityControl.hide()
			end
		end,
		dispose = function()
			-- upvalues: IsEnabled (copy), VisibilityControl (copy)
			if IsEnabled then
				VisibilityControl.show()
			end
		end,
		followDrag = function(p3)
			-- upvalues: VisibilityControl (copy), IsEnabled (copy)
			local OnTouchMovedFunction: (any) -> () = VisibilityControl.onTouchMoved
			
			if IsEnabled and OnTouchMovedFunction ~= nil then
				OnTouchMovedFunction(p3)
			end
		end
	}
end