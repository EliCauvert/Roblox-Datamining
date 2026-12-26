-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.7ms ]]

local HttpService = game:GetService("HttpService")
local ServerTriggeredModals = script:FindFirstAncestor("ServerTriggeredModals")
local Parent = ServerTriggeredModals.Parent
local PromptsEntryPointModule = require(script.Parent.PromptsEntryPoint)
local _ = require(script.Parent.Types.PromptsTypes)
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local UrlBase = require(Parent.UrlBuilder).UrlBase
local NativePushNotificationPermissionPrompt = require(Parent.NotificationsUpsell).NativePushNotificationPermissionPrompt
local ChatPushUpsellLegacyPrompt = require(Parent.NotificationsUpsell).ChatPushUpsellLegacyPrompt
local SduiResponseType = SduiSharedUtilitiesModule.SduiResponseType
local GetSduiApiStoreFunction = SduiSharedUtilitiesModule.getSduiApiStore
local ParsePageEntriesFromResponseFunction = SduiSharedUtilitiesModule.SduiProtobufResponseHelpers.parsePageEntriesFromResponse
local FFlagSduiAllowNoConfigsBuilt = require(Parent.SharedFlags).FFlagSduiAllowNoConfigsBuilt
local FFlagSduiExtendedCapabilitiesPrompts = require(Parent.SharedFlags).FFlagSduiExtendedCapabilitiesPrompts
local FFlagPushNotificationsUpsellHomePromptsExperiment = require(Parent.SharedFlags).FFlagPushNotificationsUpsellHomePromptsExperiment
local FFlagSplitPaneEducationalTour = require(Parent.SharedFlags).FFlagSplitPaneEducationalTour
local SplitPaneTourPromptModule = if FFlagSplitPaneEducationalTour then require(script.Parent.SplitPaneTourPrompt) else nil
local FFlagPlusUpsellSheetHomePromptModule = require(ServerTriggeredModals.Flags.FFlagPlusUpsellSheetHomePrompt)
local PlusUpsellSheetPromptModule = if FFlagPlusUpsellSheetHomePromptModule then require(script.Parent.PlusUpsellSheetPrompt) else nil
local FFlagPromptsEdpOpenReplaceOnFetch = require(Parent.SharedFlags).FFlagPromptsEdpOpenReplaceOnFetch
local FFlagChatPushUpsellPromptsEnabled = require(Parent.SharedFlags).FFlagChatPushUpsellPromptsEnabled
local FFlagEventRsvpPushUpsellEnabled = require(Parent.SharedFlags).FFlagEventRsvpPushUpsellEnabled

local function getPromptsUrl(EntryPoint, ClientAttributes, List)
	-- upvalues: UrlBuilder (copy), UrlBase (copy), HttpService (copy)
	local Query = { entryPoint = EntryPoint }
	
	if List ~= nil then
		Query.promptStyle = table.concat(List, ",")
	end
	local v1 = UrlBuilder.new({
		path = "modals-api/v1/prompts",
		base = UrlBase.APIS,
		query = Query
	})()
	
	return if ClientAttributes == nil then v1 else `{v1}&clientAttributes={HttpService:UrlEncode(HttpService:JSONEncode(ClientAttributes))}`
end

local function isChatLandingRequest(p1): boolean --[[ Line: 76 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FFlagChatPushUpsellPromptsEnabled (copy), PromptsEntryPointModule (copy)
	return FFlagChatPushUpsellPromptsEnabled and p1.entryPoint == PromptsEntryPointModule.ChatLandingOpen
end

local function getParsePageEntriesFromResponse(p1, Callback)
	-- upvalues: FFlagEventRsvpPushUpsellEnabled (copy), PromptsEntryPointModule (copy), ParsePageEntriesFromResponseFunction (copy), FFlagChatPushUpsellPromptsEnabled (copy), ChatPushUpsellLegacyPrompt (copy), FFlagPushNotificationsUpsellHomePromptsExperiment (copy), NativePushNotificationPermissionPrompt (copy), FFlagSplitPaneEducationalTour (copy), FFlagPlusUpsellSheetHomePromptModule (copy), SplitPaneTourPromptModule (copy), PlusUpsellSheetPromptModule (copy), isChatLandingRequest (copy)
	return if FFlagEventRsvpPushUpsellEnabled and p1.entryPoint == PromptsEntryPointModule.AppEventRsvpGoing and Callback ~= nil then function(p2)
		-- upvalues: ParsePageEntriesFromResponseFunction (upval), Callback (copy)
		local ParsePageEntriesFromResponseResult = ParsePageEntriesFromResponseFunction(p2)
		Callback(ParsePageEntriesFromResponseResult)
		
		return ParsePageEntriesFromResponseResult
	end elseif isChatLandingRequest(p1) then function(p2)
		-- upvalues: ChatPushUpsellLegacyPrompt (upval), ParsePageEntriesFromResponseFunction (upval)
		ChatPushUpsellLegacyPrompt.handlePromptsResponse(p2)
		
		return ParsePageEntriesFromResponseFunction(p2)
	end elseif p1.entryPoint == PromptsEntryPointModule.HomepageLaunch and (FFlagPushNotificationsUpsellHomePromptsExperiment and NativePushNotificationPermissionPrompt.isEnabled() or (FFlagSplitPaneEducationalTour or FFlagPlusUpsellSheetHomePromptModule)) then function(p2)
		-- upvalues: FFlagPushNotificationsUpsellHomePromptsExperiment (upval), NativePushNotificationPermissionPrompt (upval), FFlagSplitPaneEducationalTour (upval), SplitPaneTourPromptModule (upval), FFlagPlusUpsellSheetHomePromptModule (upval), PlusUpsellSheetPromptModule (upval), ParsePageEntriesFromResponseFunction (upval)
		if FFlagPushNotificationsUpsellHomePromptsExperiment and NativePushNotificationPermissionPrompt.isEnabled() then
			NativePushNotificationPermissionPrompt.handlePromptsResponse(p2)
		end
		if FFlagSplitPaneEducationalTour then
			SplitPaneTourPromptModule.handlePromptsResponse(p2)
		end
		if FFlagPlusUpsellSheetHomePromptModule then
			PlusUpsellSheetPromptModule.handlePromptsResponse(p2)
		end
		return ParsePageEntriesFromResponseFunction(p2)
	end else nil
end

return function(p1, p2, p3)
	-- upvalues: Parent (copy), FFlagSduiExtendedCapabilitiesPrompts (copy), SduiSharedUtilitiesModule (copy), GetSduiApiStoreFunction (copy), SduiResponseType (copy), UrlBuilder (copy), UrlBase (copy), getPromptsUrl (copy), FFlagPromptsEdpOpenReplaceOnFetch (copy), FFlagSduiAllowNoConfigsBuilt (copy), getParsePageEntriesFromResponse (copy), FFlagEventRsvpPushUpsellEnabled (copy)
	local ServiceContractsProtoModule = require(Parent.ServiceContractsProto)
	local GetEligiblePromptsResponse = ServiceContractsProtoModule.apppageplatform.prompts.prompts.GetEligiblePromptsResponse
	local GetEligiblePromptsRequest = ServiceContractsProtoModule.apppageplatform.prompts.prompts.GetEligiblePromptsRequest
	local Data = {
		entry_points = { p1.entryPoint },
		client_attributes = p1.clientAttributes,
		client_capabilities = if FFlagSduiExtendedCapabilitiesPrompts then SduiSharedUtilitiesModule.SduiCapabilities.buildClientCapabilities() else nil,
		prompt_styles = p1.promptStyles
	}
	local IfNeeded = GetSduiApiStoreFunction().fetchIfNeeded({
		responseType = SduiResponseType.ProtobufJson,
		url = if FFlagSduiExtendedCapabilitiesPrompts then UrlBuilder.new({ path = "modals-api/v1/prompts", base = UrlBase.APIS })() else getPromptsUrl(p1.entryPoint, p1.clientAttributes, p1.promptStyles),
		surfaceKey = p1.surfaceKey,
		configKey = p1.configKey,
		clearOnEmptyResponse = p1.clearOnEmptyResponse,
		replaceOnFetch = if FFlagPromptsEdpOpenReplaceOnFetch then p1.replaceOnFetch else nil,
		allowNoConfigsBuilt = if FFlagSduiAllowNoConfigsBuilt then p1.allowNoConfigsBuilt else nil,
		loadTimer = p1.loadTimer,
		apiProto = GetEligiblePromptsResponse,
		parsePageEntriesFromResponse = getParsePageEntriesFromResponse(p1, p3),
		postConfig = if FFlagSduiExtendedCapabilitiesPrompts then {
			contentType = SduiSharedUtilitiesModule.SduiApiStorePostConfigContentType.Proto,
			protoMessage = GetEligiblePromptsRequest,
			body = GetEligiblePromptsRequest.new(Data)
		} else nil
	}, p2)
	
	return if FFlagEventRsvpPushUpsellEnabled then IfNeeded else nil
end