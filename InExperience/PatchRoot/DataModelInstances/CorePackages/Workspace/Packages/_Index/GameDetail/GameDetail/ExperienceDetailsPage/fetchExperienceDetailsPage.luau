local Parent = script:FindFirstAncestor("GameDetail").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local SduiResponseType = SduiSharedUtilitiesModule.SduiResponseType
local GetSduiApiStoreFunction = SduiSharedUtilitiesModule.getSduiApiStore
local GetSduiTemplateStoreFunction = SduiSharedUtilitiesModule.getSduiTemplateStore
local SduiApiStorePostConfigContentType = SduiSharedUtilitiesModule.SduiApiStorePostConfigContentType
local SduiCapabilities = SduiSharedUtilitiesModule.SduiCapabilities
local GetExperienceDetailsUrlModule = require(script.Parent.getExperienceDetailsUrl)
local GetExperienceDetailsPageKeyModule = require(script.Parent.getExperienceDetailsPageKey)
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagSduiEdpClientTemplateCache = SharedFlagsModule.FFlagSduiEdpClientTemplateCache
local FFlagLuaAppEdpPrefetch = SharedFlagsModule.FFlagLuaAppEdpPrefetch
local TimeToInteractiveTracker = require(Parent.TimeToInteractiveTracker).TimeToInteractiveTracker
local EDPTTIConstants = require(Parent.GameDetailTelemetry).EDPTTIConstants
local BuildExperienceDetailsPageRequestModule = require(script.Parent.buildExperienceDetailsPageRequest)
local ExperienceDetailsPrefetchModule = require(script.Parent.ExperienceDetailsPrefetch)
local self = if FFlagLuaAppEdpPrefetch then setmetatable({}, { __mode = "k" }) else nil

local function fetchWithPrefetchStatus(p1, LoadTimer, p2)
	-- upvalues: BuildExperienceDetailsPageRequestModule (copy), ExperienceDetailsPrefetchModule (copy), GetSduiApiStoreFunction (copy), self (copy), TimeToInteractiveTracker (copy), EDPTTIConstants (copy)
	local ExperienceDetailsPageRequestModule = BuildExperienceDetailsPageRequestModule(p1, LoadTimer)
	local TakePrefetchStatusResult = ExperienceDetailsPrefetchModule.takePrefetchStatus(ExperienceDetailsPageRequestModule.configKey)
	local IfNeeded = GetSduiApiStoreFunction().fetchIfNeeded(ExperienceDetailsPageRequestModule, TakePrefetchStatusResult == "failed" or p2)
	
	if not self[LoadTimer] then
		self[LoadTimer] = true
		TimeToInteractiveTracker.updateMetadata(EDPTTIConstants.EDP_TTI_EVENT_NAME, { prefetch = TakePrefetchStatusResult })
	end
	return IfNeeded
end

return function(p1, LoadTimer, p2)
	-- upvalues: FFlagLuaAppEdpPrefetch (copy), fetchWithPrefetchStatus (copy), GetExperienceDetailsUrlModule (copy), Parent (copy), FFlagSduiEdpClientTemplateCache (copy), SduiCapabilities (copy), GetSduiTemplateStoreFunction (copy), AppPage (copy), SduiApiStorePostConfigContentType (copy), GetSduiApiStoreFunction (copy), SduiResponseType (copy), GetExperienceDetailsPageKeyModule (copy)
	if FFlagLuaAppEdpPrefetch then
		return (fetchWithPrefetchStatus(p1, LoadTimer, p2))
	else
		local ExperienceDetailsPage = require(Parent.ServiceContractsProto).apppageplatform.experiencedetails.experience_details_page
		local Config = if FFlagSduiEdpClientTemplateCache then {
			contentType = SduiApiStorePostConfigContentType.Proto,
			protoMessage = ExperienceDetailsPage.ExperienceDetailsPageRequest,
			body = {
				cached_roblox_component_to_template_id = GetSduiTemplateStoreFunction().getCachedRobloxComponentToTemplateId(AppPage.ExperienceDetail),
				client_capabilities = SduiCapabilities.buildClientCapabilities()
			}
		} else nil
		GetSduiApiStoreFunction().fetchIfNeeded({
			responseType = SduiResponseType.Protobuf,
			url = GetExperienceDetailsUrlModule(p1),
			surfaceKey = AppPage.ExperienceDetail,
			configKey = GetExperienceDetailsPageKeyModule(p1),
			loadTimer = LoadTimer,
			apiProto = ExperienceDetailsPage.ExperienceDetailsPageResponse,
			postConfig = if FFlagSduiEdpClientTemplateCache then Config else nil,
			enableTemplateCache = if FFlagSduiEdpClientTemplateCache then true else nil
		}, p2)
		
		return nil
	end
end