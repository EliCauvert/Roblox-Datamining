-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script:FindFirstAncestor("StreamNotifications").Parent
local Url = require(Parent.Http).Url
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local FFlagSduiAllowNoConfigsBuilt = require(Parent.SharedFlags).FFlagSduiAllowNoConfigsBuilt
local ContentPageConstantsModule = require(script.Parent.ContentPageConstants)
local GetSduiApiStoreFunction = SduiSharedUtilitiesModule.getSduiApiStore
local SduiLoadTimer = SduiSharedUtilitiesModule.SduiLoadTimer
local SduiResponseType = SduiSharedUtilitiesModule.SduiResponseType
local SduiApiStorePostConfigContentType = SduiSharedUtilitiesModule.SduiApiStorePostConfigContentType
local SduiCapabilities = SduiSharedUtilitiesModule.SduiCapabilities
local ConfigKey = ContentPageConstantsModule.ConfigKey
local NewUrlBuilder = UrlBuilder.new({
	base = Url.NOTIFICATION_URL,
	path = ContentPageConstantsModule.ApiPath
})

return function(Client_attributes)
	-- upvalues: Parent (copy), SduiCapabilities (copy), GetSduiApiStoreFunction (copy), SduiResponseType (copy), NewUrlBuilder (copy), ConfigKey (copy), FFlagSduiAllowNoConfigsBuilt (copy), SduiLoadTimer (copy), SduiApiStorePostConfigContentType (copy)
	local StreamPage = require(Parent.ServiceContractsProto).apppageplatform.notifications.stream_page
	local ClientCapabilities = SduiCapabilities.buildClientCapabilities()
	
	return GetSduiApiStoreFunction().fetchIfNeeded({
		clearOnEmptyResponse = true,
		replaceOnFetch = true,
		responseType = SduiResponseType.Protobuf,
		url = NewUrlBuilder(),
		surfaceKey = ConfigKey,
		configKey = ConfigKey,
		allowNoConfigsBuilt = if FFlagSduiAllowNoConfigsBuilt then true else nil,
		loadTimer = SduiLoadTimer.createLoadTimer(ConfigKey),
		apiProto = StreamPage.StreamPageResponse,
		postConfig = {
			contentType = SduiApiStorePostConfigContentType.Proto,
			protoMessage = StreamPage.StreamPageRequest,
			body = StreamPage.StreamPageRequest.new({
				client_capabilities = ClientCapabilities,
				client_attributes = Client_attributes
			})
		}
	}, true)
end