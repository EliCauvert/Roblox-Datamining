local _ = script:FindFirstAncestor("Data").Parent

return function(p1, p2)
	if p1.signInState(p2) == "unknown" then
		return "pending"
	else
		local UserIdResult = p1.userId(p2)
		
		return if UserIdResult == nil then "signedOut" else { userId = UserIdResult }
	end
end