-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("GameDetail").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local SduiResponseType = SduiSharedUtilitiesModule.SduiResponseType
local GetSduiTemplateStoreFunction = SduiSharedUtilitiesModule.getSduiTemplateStore
local SduiApiStorePostConfigContentType = SduiSharedUtilitiesModule.SduiApiStorePostConfigContentType
local SduiCapabilities = SduiSharedUtilitiesModule.SduiCapabilities
local GetExperienceDetailsUrlModule = require(script.Parent.getExperienceDetailsUrl)
local GetExperienceDetailsPageKeyModule = require(script.Parent.getExperienceDetailsPageKey)
local FFlagSduiEdpClientTemplateCache = require(Parent.SharedFlags).FFlagSduiEdpClientTemplateCache

return function(p1, LoadTimer)
	-- upvalues: Parent (copy), FFlagSduiEdpClientTemplateCache (copy), SduiCapabilities (copy), GetSduiTemplateStoreFunction (copy), AppPage (copy), SduiApiStorePostConfigContentType (copy), SduiResponseType (copy), GetExperienceDetailsUrlModule (copy), GetExperienceDetailsPageKeyModule (copy)
	local ExperienceDetailsPage = require(Parent.ServiceContractsProto).apppageplatform.experiencedetails.experience_details_page
	local Data = if FFlagSduiEdpClientTemplateCache then {
		contentType = SduiApiStorePostConfigContentType.Proto,
		protoMessage = ExperienceDetailsPage.ExperienceDetailsPageRequest,
		body = {
			cached_roblox_component_to_template_id = GetSduiTemplateStoreFunction().getCachedRobloxComponentToTemplateId(AppPage.ExperienceDetail),
			client_capabilities = SduiCapabilities.buildClientCapabilities()
		}
	} else nil
	
	return {
		responseType = SduiResponseType.Protobuf,
		url = GetExperienceDetailsUrlModule(p1),
		surfaceKey = AppPage.ExperienceDetail,
		configKey = GetExperienceDetailsPageKeyModule(p1),
		loadTimer = LoadTimer,
		apiProto = ExperienceDetailsPage.ExperienceDetailsPageResponse,
		postConfig = if FFlagSduiEdpClientTemplateCache then Data else nil,
		enableTemplateCache = if FFlagSduiEdpClientTemplateCache then true else nil
	}
end