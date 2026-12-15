local Parent = script:FindFirstAncestor("GenericAbuseReporting").Parent
local HttpService = game:GetService("HttpService")
local PromiseModule = require(Parent.Promise)
local Url = require(Parent.Http).Url

return function(Callback, Text, Input)
	-- upvalues: HttpService (copy), PromiseModule (copy), Url (copy)
	local Success, Result = pcall(function()
		-- upvalues: HttpService (upval), Input (copy)
		return HttpService:JSONEncode(Input)
	end)
	
	if Success then
		return Callback(Url.APIS_URL .. Text, "POST", { postBody = Result })
	else
		warn("Failed to encode v1 report body")
		
		return PromiseModule.reject("Failed to encode v1 report body")
	end
end