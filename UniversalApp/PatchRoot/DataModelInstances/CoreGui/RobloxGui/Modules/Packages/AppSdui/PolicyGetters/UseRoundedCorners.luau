local _ = script:FindFirstAncestor("AppSdui").Parent

return function(p1, p2)
	if p1.getDisplayStore().getDevice(false) == "VR" then
		local UseRoundedCorners = p1.experiments.policy("UseRoundedCorners", p2)
		
		return UseRoundedCorners == nil or UseRoundedCorners
	else
		return false
	end
end