return function(p1)
	local PolicyAccess = p1.policyAccess
	
	return if PolicyAccess == nil then if p1.isKids then "Disabled" elseif p1.hasSubscription then "Enabled" else "Eligible" elseif PolicyAccess == "Eligible" and p1.hasSubscription then "Enabled" else PolicyAccess
end