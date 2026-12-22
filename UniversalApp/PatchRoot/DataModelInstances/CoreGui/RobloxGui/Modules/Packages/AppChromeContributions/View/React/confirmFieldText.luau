local Parent = script:FindFirstAncestor("AppChromeContributions").Parent
local AppChromeContributions = require(Parent.Host.createLogger)("AppChromeContributions")

return function(p1)
	-- upvalues: Parent (copy), AppChromeContributions (copy)
	if p1 == "" then return end
	local Callback: (any, any, any, any) -> () = require(Parent.SearchAutocomplete.latestSearchConfirmHost)()
	
	if Callback == nil then
		AppChromeContributions.warning("confirmFieldText: no SearchConfirm host is attached, so the search does not open")
		
		return
	else
		Callback(p1, "", "", 0)
	end
end