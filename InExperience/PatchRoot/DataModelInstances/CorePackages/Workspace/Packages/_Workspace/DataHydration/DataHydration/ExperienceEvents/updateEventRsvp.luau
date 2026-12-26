-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpService = game:GetService("HttpService")
local HttpRequestModule = require(Parent.HttpRequest)
local PromiseModule = require(Parent.Promise)
local GetLocalPlayerUserIdFunction = require(DataHydration.DataHydrationUtils).getLocalPlayerUserId
local ExperienceEventsUrlBuilderModule = require(script.Parent.ExperienceEventsUrlBuilder)

return function(p1, RsvpStatus)
	-- upvalues: GetLocalPlayerUserIdFunction (copy), PromiseModule (copy), ExperienceEventsUrlBuilderModule (copy), HttpRequestModule (copy), HttpService (copy)
	local LocalPlayerUserId: number = GetLocalPlayerUserIdFunction()
	
	if not LocalPlayerUserId or LocalPlayerUserId <= 0 then
		return PromiseModule.reject({
			ClientError = "Missing or invalid local player ID",
			message = "Cannot RSVP to event: missing or invalid local player ID"
		})
	else
		local RsvpUpdateUrl = ExperienceEventsUrlBuilderModule.buildRsvpUpdateUrl((tostring(p1)))
		
		return HttpRequestModule.config({
			requestFunction = function(p2, p3, p4)
				-- upvalues: HttpRequestModule (upval)
				return HttpRequestModule.requestFunctions.RequestInternal(p2, p3, p4)
			end
		})(RsvpUpdateUrl, "POST", {
			postBody = HttpService:JSONEncode({ rsvpStatus = RsvpStatus })
		})
	end
end