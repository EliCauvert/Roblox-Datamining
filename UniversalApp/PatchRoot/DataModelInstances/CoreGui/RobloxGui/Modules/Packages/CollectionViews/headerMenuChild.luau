local OverflowMenuModule = require(script:FindFirstAncestor("CollectionViews").Parent.OverflowMenu.Components.OverflowMenu)
local _Vector2 = Vector2.new(0, 0.5)
local ZeroVector = Vector2.zero

return function(p1, Callback, Callback2, Callback1)
	-- upvalues: OverflowMenuModule (copy), ZeroVector (copy), _Vector2 (copy)
	return p1.createOptionalChild(OverflowMenuModule.definition, function(p2)
		-- upvalues: Callback (copy), Callback1 (copy), Callback2 (copy), ZeroVector (upval), _Vector2 (upval)
		local HeaderMenuItems = Callback(p2).headerMenuItems
		
		if HeaderMenuItems == nil or #HeaderMenuItems == 0 or Callback1 ~= nil and Callback1(p2) == nil then
			return nil
		else
			local CallbackResult = Callback2(p2)
			
			return {
				hasOverflowButton = true,
				shouldShowAnchor = true,
				buttonTag = "auto-xy",
				menuItems = HeaderMenuItems,
				anchorPoint = if CallbackResult == nil or CallbackResult == "" then _Vector2 else ZeroVector
			}
		end
	end)
end