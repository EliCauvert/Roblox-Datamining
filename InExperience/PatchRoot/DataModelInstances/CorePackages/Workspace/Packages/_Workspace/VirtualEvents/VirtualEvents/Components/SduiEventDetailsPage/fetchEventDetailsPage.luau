-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("VirtualEvents").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local SduiResponseType = SduiSharedUtilitiesModule.SduiResponseType
local GetSduiApiStoreFunction = SduiSharedUtilitiesModule.getSduiApiStore
local GetEventDetailsUrlModule = require(script.Parent.getEventDetailsUrl)
local GetEventDetailsPageKeyModule = require(script.Parent.getEventDetailsPageKey)

return function(p1, LoadTimer)
	-- upvalues: GetEventDetailsUrlModule (copy), Parent (copy), GetSduiApiStoreFunction (copy), SduiResponseType (copy), AppPage (copy), GetEventDetailsPageKeyModule (copy)
	local EventDetailsUrlModule = GetEventDetailsUrlModule(p1)
	local ExperienceEventDetailsPage = require(Parent.ServiceContractsProto).apppageplatform.experienceevents.experience_event_details_page
	GetSduiApiStoreFunction().fetchIfNeeded({
		responseType = SduiResponseType.Protobuf,
		url = EventDetailsUrlModule,
		surfaceKey = AppPage.EventDetails,
		configKey = GetEventDetailsPageKeyModule(p1),
		loadTimer = LoadTimer,
		apiProto = ExperienceEventDetailsPage.ExperienceEventDetailsPageResponse
	})
end