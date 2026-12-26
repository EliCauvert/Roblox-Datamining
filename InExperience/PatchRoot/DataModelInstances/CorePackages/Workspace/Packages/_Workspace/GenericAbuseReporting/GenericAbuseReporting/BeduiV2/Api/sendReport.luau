-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local HttpService = game:GetService("HttpService")
local PromiseModule = require(Parent.Promise)
local Url = require(Parent.Http).Url
local FFlagAbuseReportImproveErrorEventsModule = require(GenericAbuseReporting.Flags.FFlagAbuseReportImproveErrorEvents)

return function(Callback, Text, Input)
	-- upvalues: HttpService (copy), FFlagAbuseReportImproveErrorEventsModule (copy), PromiseModule (copy), Url (copy)
	local Success, Result = pcall(function()
		-- upvalues: HttpService (upval), Input (copy)
		return HttpService:JSONEncode(Input)
	end)
	
	if not Success then
		warn("Failed to encode v1 report body")
		
		if FFlagAbuseReportImproveErrorEventsModule then
			return PromiseModule.reject("Failed to encode v1 report body")
		end
	end
	return Callback(Url.APIS_URL .. Text, "POST", { postBody = Result })
end