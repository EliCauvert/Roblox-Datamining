-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpModule = require(Parent.Http)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local Url = HttpModule.Url

return {
	buildRsvpUpdateUrl = function(Id)
		-- upvalues: UrlBuilder (copy), Url (copy)
		return UrlBuilder.new({
			path = "virtual-events/v1/virtual-events/{id}/rsvps",
			base = Url.APIS_URL
		})({ id = Id })
	end,
	RSVP_UPDATE_URL = UrlBuilder.new({
		path = "virtual-events/v1/virtual-events/rsvps",
		base = Url.APIS_URL
	})
}