local FFlagProfilePlatformCTASnackbar = require(script:FindFirstAncestor("ProfilePlatform").Parent.SharedFlags).FFlagProfilePlatformCTASnackbar

return function(p1, p2, p3)
	-- upvalues: FFlagProfilePlatformCTASnackbar (copy)
	if FFlagProfilePlatformCTASnackbar and p1.showSnackbar then
		local ToastMessage = p2.toastMessage
		local P2 = p3 or (if ToastMessage.isLocalized then ToastMessage.toastMessage else nil)
		
		if P2 then
			p1.showSnackbar(P2)
			
			return
		end
	end
	p1.dispatch(p2)
end