-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("VirtualEvents").Parent
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local Url = require(Parent.Http).Url
local SduiCapabilities = require(Parent.SduiSharedUtilities).SduiCapabilities
local FFlagSduiCapabilityBindings = require(Parent.SharedFlags).FFlagSduiCapabilityBindings
local NewUrlBuilder = UrlBuilder.new({
	path = "virtual-events/v1beta1/event-details-page",
	base = Url.APIS_URL
})

return function(EventId)
	-- upvalues: FFlagSduiCapabilityBindings (copy), Parent (copy), SduiCapabilities (copy), UrlBuilder (copy), NewUrlBuilder (copy)
	local Data = { eventId = EventId }
	
	if FFlagSduiCapabilityBindings then
		local _ = require(Parent.ServiceContractsProto)
		SduiCapabilities.addToQueryParams(Data, { "CAPABILITY_SUPPORTS_EVENT_RSVP_FACE_PILE" })
	end
	return UrlBuilder.addQueryString(NewUrlBuilder(), Data)
end