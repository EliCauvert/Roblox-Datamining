-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystemModule.SduiActionType
local SduiErrorType = SduiCoreSystemModule.SduiErrors.SduiErrorType
local RefreshOmniRecommendationFeedItemModule = require(ServerDrivenUi.Actions.refreshOmniRecommendationFeedItem)
local RefreshHomePageFeedItemModule = require(Parent.Home.refreshHomePageFeedItem)
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagLuaAppEnableSduiHomePage = SharedFlagsModule.FFlagLuaAppEnableSduiHomePage
local FFlagSduiRefreshFeedItemIsOmissionExpected = SharedFlagsModule.FFlagSduiRefreshFeedItemIsOmissionExpected

local function reportInvalidActionParams(p1, Message, PropName)
	-- upvalues: SduiErrorType (copy), SduiActionType (copy)
	p1.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
		name = SduiActionType.RefreshOmniRecommendationFeedItem,
		message = Message,
		propName = PropName
	}, p1.appPage)
end

return function(p1, _, p2)
	-- upvalues: SduiErrorType (copy), SduiActionType (copy), FFlagSduiRefreshFeedItemIsOmissionExpected (copy), FFlagLuaAppEnableSduiHomePage (copy), RefreshHomePageFeedItemModule (copy), RefreshOmniRecommendationFeedItemModule (copy)
	local ActionParams = p1 and p1.actionParams or nil
	
	if ActionParams == nil then
		p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
			message = "Missing actionParams",
			propName = nil,
			name = SduiActionType.RefreshOmniRecommendationFeedItem
		}, p2.appPage)
		
		return
	end
	assert(ActionParams, "actionParams must exist")
	local TopicId = ActionParams.topicId
	
	if typeof(TopicId) ~= "string" or TopicId == "" then
		p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
			propName = "topicId",
			name = SduiActionType.RefreshOmniRecommendationFeedItem,
			message = `Invalid or missing topicId: {TopicId}`
		}, p2.appPage)
		
		return
	end
	local FeedItemKey = ActionParams.feedItemKey
	
	if typeof(FeedItemKey) ~= "string" or FeedItemKey == "" then
		p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
			propName = "feedItemKey",
			name = SduiActionType.RefreshOmniRecommendationFeedItem,
			message = `Invalid or missing feedItemKey: {FeedItemKey}`
		}, p2.appPage)
		
		return
	end
	local RequestIntent = ActionParams.requestIntent
	
	if typeof(RequestIntent) ~= "string" or RequestIntent == "" then
		p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
			propName = "requestIntent",
			name = SduiActionType.RefreshOmniRecommendationFeedItem,
			message = `Invalid requestIntent: {RequestIntent}`
		}, p2.appPage)
	end
	local ContextFeatures = nil
	local SelectedOption = ActionParams.selectedOption
	
	if SelectedOption ~= nil then
		if typeof(SelectedOption) == "string" and SelectedOption ~= "" then
			ContextFeatures = { selected_option = SelectedOption }
		else
			p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				propName = "selectedOption",
				name = SduiActionType.RefreshOmniRecommendationFeedItem,
				message = `Invalid selectedOption: {SelectedOption}`
			}, p2.appPage)
		end
	end
	local v1 = nil
	
	if FFlagSduiRefreshFeedItemIsOmissionExpected then
		local IsOmissionExpected = ActionParams.isOmissionExpected
		
		if IsOmissionExpected == nil or typeof(IsOmissionExpected) == "boolean" then
			v1 = IsOmissionExpected
		else
			p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				propName = "isOmissionExpected",
				name = SduiActionType.RefreshOmniRecommendationFeedItem,
				message = `Invalid isOmissionExpected: {IsOmissionExpected}`
			}, p2.appPage)
		end
	end
	if FFlagLuaAppEnableSduiHomePage then
		return RefreshHomePageFeedItemModule(TopicId, FeedItemKey, RequestIntent, function(p3, p4)
			-- upvalues: p2 (copy)
			p2.dependencies.logger.reportError(p3, p4, p2.appPage)
		end, {
			contextFeatures = ContextFeatures,
			isOmissionExpected = if FFlagSduiRefreshFeedItemIsOmissionExpected then v1 else nil
		})
	else
		return RefreshOmniRecommendationFeedItemModule(p2.dependencies.networking, p2.appPage, TopicId, FeedItemKey, RequestIntent, function(p3, p4)
			-- upvalues: p2 (copy)
			p2.dependencies.logger.reportError(p3, p4, p2.appPage)
		end, { contextFeatures = ContextFeatures })
	end
end