-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local GroupPeekSdui = script:FindFirstAncestor("GroupPeekSdui")
local Parent = GroupPeekSdui.Parent
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local SduiResponseType = SduiSharedUtilitiesModule.SduiResponseType
local GetSduiApiStoreFunction = SduiSharedUtilitiesModule.getSduiApiStore
local GetSduiTemplateStoreFunction = SduiSharedUtilitiesModule.getSduiTemplateStore
local SduiLoadTimer = SduiSharedUtilitiesModule.SduiLoadTimer
local SduiApiStorePostConfigContentType = SduiSharedUtilitiesModule.SduiApiStorePostConfigContentType
local SduiCapabilities = SduiSharedUtilitiesModule.SduiCapabilities
local GroupPeekSduiConstantsModule = require(GroupPeekSdui.GroupPeekSduiConstants)
local GetGroupPeekPageUrlModule = require(GroupPeekSdui.getGroupPeekPageUrl)

return function(Group_id, p1)
	-- upvalues: GetGroupPeekPageUrlModule (copy), GroupPeekSduiConstantsModule (copy), SduiLoadTimer (copy), Parent (copy), SduiCapabilities (copy), GetSduiTemplateStoreFunction (copy), GetSduiApiStoreFunction (copy), SduiResponseType (copy), SduiApiStorePostConfigContentType (copy)
	local GroupPeekPageUrlModule = GetGroupPeekPageUrlModule(Group_id)
	local ConfigKey = GroupPeekSduiConstantsModule.getConfigKey(Group_id)
	local AppPage = GroupPeekSduiConstantsModule.AppPage
	local LoadTimer = SduiLoadTimer.createLoadTimer(AppPage)
	local GroupPeekPage = require(Parent.ServiceContractsProto).apppageplatform.groups.group_peek_page
	
	return GetSduiApiStoreFunction().fetchIfNeeded({
		enableTemplateCache = true,
		staleTimeSec = 30,
		responseType = SduiResponseType.ProtobufJson,
		url = GroupPeekPageUrlModule,
		surfaceKey = AppPage,
		configKey = ConfigKey,
		loadTimer = LoadTimer,
		apiProto = GroupPeekPage.GroupPeekPageResponse,
		postConfig = {
			contentType = SduiApiStorePostConfigContentType.Proto,
			protoMessage = GroupPeekPage.GroupPeekPageRequest,
			body = {
				group_id = Group_id,
				client_capabilities = SduiCapabilities.buildClientCapabilities(),
				cached_roblox_component_to_template_id = GetSduiTemplateStoreFunction().getCachedRobloxComponentToTemplateId(AppPage)
			}
		}
	}, p1)
end