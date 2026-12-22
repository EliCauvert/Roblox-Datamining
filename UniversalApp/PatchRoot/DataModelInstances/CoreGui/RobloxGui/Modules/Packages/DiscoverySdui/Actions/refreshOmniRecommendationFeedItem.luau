local Parent = script:FindFirstAncestor("DiscoverySdui").Parent
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local CreateFunction = require(Parent.SduiPage.sduiLoadTimer).create
local RefreshSduiItemFromApiModule = require(Parent.SduiPage.refreshSduiItemFromApi)
local SduiErrorType = require(Parent.SduiBuilder.SduiErrors).SduiErrorType

local function _(p1): boolean
	return typeof(p1) == "string" and p1 ~= ""
end

return {
	handle = function(p1, _, p2, _, _)
		-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy), CreateFunction (copy), RefreshSduiItemFromApiModule (copy)
		local function _(PropName, Message)
			-- upvalues: p2 (copy), SduiErrorType (upval), SduiActionTypeModule (upval)
			p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				name = SduiActionTypeModule.RefreshOmniRecommendationFeedItem,
				message = Message,
				propName = PropName
			}, p2.appPage)
		end
		
		local TopicId = p1.topicId
		
		if typeof(TopicId) ~= "string" or TopicId == "" then
			p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				propName = "topicId",
				name = SduiActionTypeModule.RefreshOmniRecommendationFeedItem,
				message = `Invalid or missing topicId: {TopicId}`
			}, p2.appPage)
			
			return nil
		end
		local FeedItemKey = p1.feedItemKey
		
		if typeof(FeedItemKey) ~= "string" or FeedItemKey == "" then
			p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				propName = "feedItemKey",
				name = SduiActionTypeModule.RefreshOmniRecommendationFeedItem,
				message = `Invalid or missing feedItemKey: {FeedItemKey}`
			}, p2.appPage)
			
			return nil
		end
		local Input = { topicId = TopicId }
		local RequestIntent = p1.requestIntent
		
		if typeof(RequestIntent) == "string" and RequestIntent ~= "" then
			Input.requestIntent = RequestIntent
		else
			p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				propName = "requestIntent",
				name = SduiActionTypeModule.RefreshOmniRecommendationFeedItem,
				message = `Invalid requestIntent: {RequestIntent}`
			}, p2.appPage)
		end
		local SelectedOption = p1.selectedOption
		
		if SelectedOption ~= nil then
			if typeof(SelectedOption) == "string" and SelectedOption ~= "" then
				Input.selected_option = SelectedOption
			else
				p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
					propName = "selectedOption",
					name = SduiActionTypeModule.RefreshOmniRecommendationFeedItem,
					message = `Invalid selectedOption: {SelectedOption}`
				}, p2.appPage)
			end
		end
		local IsOmissionExpected = p1.isOmissionExpected
		
		if IsOmissionExpected ~= nil and typeof(IsOmissionExpected) ~= "boolean" then
			p2.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				propName = "isOmissionExpected",
				name = SduiActionTypeModule.RefreshOmniRecommendationFeedItem,
				message = `Invalid isOmissionExpected: {IsOmissionExpected}`
			}, p2.appPage)
			IsOmissionExpected = nil
		end
		local Home = CreateFunction("Home", p2)
		Home.start("feed-item-refresh")
		
		return RefreshSduiItemFromApiModule({
			configKey = "Home",
			key = FeedItemKey,
			loadTimer = Home,
			input = Input,
			isOmissionExpected = IsOmissionExpected
		}):finally(function()
			-- upvalues: Home (copy)
			Home.logRefreshComplete()
		end):catch(function() end)
	end
}