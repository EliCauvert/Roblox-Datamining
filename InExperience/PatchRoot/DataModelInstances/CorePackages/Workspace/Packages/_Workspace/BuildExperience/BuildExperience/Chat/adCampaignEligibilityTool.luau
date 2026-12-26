-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local HttpService = game:GetService("HttpService")
local CreatorAgentChatModule = require(Parent.DataHydration.CreatorAgentChat)
local AdCampaignEligibilityUtilsModule = require(BuildExperience.Components.Ads.adCampaignEligibilityUtils)

return {
	isCompletedEligibilityToolCall = function(p1): boolean
		return p1 ~= nil and (p1.title == "check_ad_campaign_eligibility" and (p1.status == "completed" and type(p1.toolCallId) == "string") and p1.toolCallId ~= "")
	end,
	decodeCompletedEligibility = function(p1)
		-- upvalues: HttpService (copy), CreatorAgentChatModule (copy)
		if p1 == nil or (p1.title ~= "check_ad_campaign_eligibility" or (p1.status ~= "completed" or (type(p1.toolCallId) ~= "string" or p1.toolCallId == ""))) or p1.content == nil then
			return nil
		end
		local DecodeAdCampaignEligibilityResultResult = nil
		for _, Value in p1.content do
			local Content = Value.content
			
			if Value.type == "content" and Content ~= nil and Content.type == "text" and type(Content.text) == "string" then
				local Success, Result = pcall(HttpService.JSONDecode, HttpService, Content.text)
				
				if Success then
					DecodeAdCampaignEligibilityResultResult = CreatorAgentChatModule.decodeAdCampaignEligibilityResult(Result)
					
					if DecodeAdCampaignEligibilityResultResult ~= nil then
						return DecodeAdCampaignEligibilityResultResult
					end
				end
			end
		end
		return nil
	end,
	getCardOffers = function(p2)
		-- upvalues: AdCampaignEligibilityUtilsModule (copy)
		if p2 == nil or not p2.userEligible or not p2.universeEligible or p2.cardType == "none" then
			return nil
		else
			return AdCampaignEligibilityUtilsModule.getSelectableOffers(p2)
		end
	end
}