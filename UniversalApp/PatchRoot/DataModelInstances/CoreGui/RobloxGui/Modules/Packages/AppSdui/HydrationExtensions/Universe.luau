local AppSdui = script:FindFirstAncestor("AppSdui")
local Parent = AppSdui.Parent
local SplitHydrationRecordsModule = require(Parent.SduiBuilder.splitHydrationRecords)

local function _()
	-- upvalues: Parent (copy)
	return require(Parent.Games.VoteRating)
end

local _ = function(p1, p2)
	-- upvalues: Parent (copy), AppSdui (copy)
	return require(AppSdui.getZendeskUrl)(nil, require(Parent.Localization.createLocalizationStore).getLocalizationStore().getLocaleId(p2), p1)
end

local function getUniverseIcon(p1, p2, p3)
	-- upvalues: Parent (copy)
	local AndFetch = (if p3 then require(Parent.Games.Generated.DataStores.LargeGameIconDataStore).get() else require(Parent.Games.Generated.DataStores.GameIconDataStore).get()).getAndFetch((tostring(p1)))
	local DataResult = AndFetch.data(p2)
	local StatusResult = AndFetch.status(p2)
	
	if DataResult and DataResult.url then
		return DataResult.url, StatusResult
	else
		return nil, StatusResult
	end
end

local function getUniverseVoteRatingText(p1, p2, p3)
	-- upvalues: Parent (copy)
	local GetResult = require(Parent.Games.Generated.DataStores.VotesDataStore).get().get(p1)
	local DataResult = GetResult.data(p2)
	local StatusResult = GetResult.status(p2)
	local UpVotes = if DataResult then DataResult.upVotes else 0
	local DownVotes = if DataResult then DataResult.downVotes else 0
	local VoteRatingModule = require(Parent.Games.VoteRating)
	
	return VoteRatingModule.getRatingDisplayText({
		upVotes = UpVotes,
		downVotes = DownVotes,
		rating = VoteRatingModule.calculateRating(UpVotes, DownVotes)
	}, p3), StatusResult
end

local _ = function()
	-- upvalues: AppSdui (copy)
	return require(AppSdui.Generated.UniverseFieldHomes).homes
end

local function getRefundPolicyUrl(p1, p2, p3)
	-- upvalues: SplitHydrationRecordsModule (copy), AppSdui (copy), Parent (copy)
	local RefundArticleId, RefundArticleId2 = SplitHydrationRecordsModule.readRecord(require(AppSdui.Generated.UniverseFieldHomes).homes, "refundArticleId", p1, p2, p3)
	
	if RefundArticleId == nil then
		return nil, RefundArticleId2
	else
		local RefundArticleId1 = RefundArticleId.refundArticleId
		
		return require(AppSdui.getZendeskUrl)(nil, require(Parent.Localization.createLocalizationStore).getLocalizationStore().getLocaleId(p2), if type(RefundArticleId1) == "string" then RefundArticleId1 else nil), RefundArticleId2
	end
end

return {
	resolveField = function(Entry, p1, p2, p3)
		-- upvalues: getUniverseIcon (copy), getUniverseVoteRatingText (copy), getRefundPolicyUrl (copy), SplitHydrationRecordsModule (copy), AppSdui (copy)
		if #Entry == 2 then
			if Entry[2] == "icon" then
				return getUniverseIcon(p1, p2, false)
			elseif Entry[2] == "largeIcon" then
				return getUniverseIcon(p1, p2, true)
			elseif Entry[2] == "rating_text_formatted_brief" then
				return getUniverseVoteRatingText(p1, p2)
			elseif Entry[2] == "rating_text_no_percent" then
				return getUniverseVoteRatingText(p1, p2, true)
			elseif Entry[2] == "refund_policy_learn_more_url" then
				return getRefundPolicyUrl(p1, p2, p3)
			end
		end
		return SplitHydrationRecordsModule.read(require(AppSdui.Generated.UniverseFieldHomes).homes, Entry, p1, p2, p3)
	end
}