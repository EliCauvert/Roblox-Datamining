local _ = script:FindFirstAncestor("SduiSharedContent").Parent

return table.freeze({
	holdActionConfig = function(p1)
		return if p1 == nil then nil else {
			focusNavigationEventName = p1.focusNavigationEventName,
			keyCode = p1.keyCode
		}
	end,
	onHoldCompleted = function(p1)
		local OnHoldCompleted = if p1 then p1.onHoldCompleted else nil
		
		return if OnHoldCompleted == nil then nil else function(p2)
			-- upvalues: OnHoldCompleted (copy)
			OnHoldCompleted(nil, p2, nil)
		end
	end
})