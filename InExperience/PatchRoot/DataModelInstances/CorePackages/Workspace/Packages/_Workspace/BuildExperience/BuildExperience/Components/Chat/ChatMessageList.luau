-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ChatConstantsModule = require(BuildExperience.Chat.chatConstants)
local _ = require(BuildExperience.Chat.chatTypes)
local FFlagBuildAgentAdCampaignCardModule = require(BuildExperience.Flags.FFlagBuildAgentAdCampaignCard)
local FFlagBuildChatCardCarouselModule = require(BuildExperience.Flags.FFlagBuildChatCardCarousel)
local FFlagBuildExperienceCompactEmptyStateModule = require(BuildExperience.Flags.FFlagBuildExperienceCompactEmptyState)
local View = FoundationModule.View
local ChatHistoryLoadingStateModule = require(script.Parent.ChatHistoryLoadingState)
local ChatMessageItemModule = require(script.Parent.ChatMessageItem)

return function(p1)
	-- upvalues: ReactModule (copy), ChatHistoryLoadingStateModule (copy), FFlagBuildChatCardCarouselModule (copy), FFlagBuildExperienceCompactEmptyStateModule (copy), View (copy), ChatMessageItemModule (copy), ChatConstantsModule (copy), FFlagBuildAgentAdCampaignCardModule (copy)
	local Elements = {}
	
	if #p1.messages == 0 then
		local Element = if p1.isHistoryLoading then ReactModule.createElement(ChatHistoryLoadingStateModule) else p1.emptyState
		local Tag = "col align-x-center align-y-center padding-large"
		
		if FFlagBuildChatCardCarouselModule and p1.isEmptyStateUnpadded and not p1.isHistoryLoading then
			Tag = "col align-x-center align-y-center"
		elseif FFlagBuildExperienceCompactEmptyStateModule and p1.isEmptyStateBottomAligned and not p1.isHistoryLoading then
			Tag = "col align-x-center align-y-bottom padding-x-large padding-y-small"
		end
		if Element ~= nil then
			Elements.EmptyState = ReactModule.createElement(View, { LayoutOrder = 0, Size = UDim2.fromScale(1, 1), tag = Tag }, Element)
		end
		return Elements
	else
		for i, Message in p1.messages do
			Elements[Message.id or `Message{i}`] = ReactModule.createElement(ChatMessageItemModule, {
				message = Message,
				LayoutOrder = i * ChatConstantsModule.MESSAGE_LAYOUT_ORDER_STRIDE,
				clockBinding = p1.clockBinding,
				localToolActions = p1.localToolActions,
				onPlaytest = p1.onPlaytest,
				onPublish = p1.onPublish,
				isPlaytestLoading = p1.isPlaytestLoading,
				onAgentAdCampaignOfferSelected = if FFlagBuildAgentAdCampaignCardModule then p1.onAgentAdCampaignOfferSelected else nil,
				isPageVisible = p1.isPageVisible,
				scrollingFrameRef = p1.scrollingFrameRef,
				isAgentAdCampaignCreateDisabled = p1.isAgentAdCampaignCreateDisabled,
				getAgentAdCampaignCardState = if FFlagBuildAgentAdCampaignCardModule then p1.getAgentAdCampaignCardState else nil,
				onAgentAdCampaignActive = if FFlagBuildAgentAdCampaignCardModule then p1.onAgentAdCampaignActive else nil
			})
		end
		return Elements
	end
end