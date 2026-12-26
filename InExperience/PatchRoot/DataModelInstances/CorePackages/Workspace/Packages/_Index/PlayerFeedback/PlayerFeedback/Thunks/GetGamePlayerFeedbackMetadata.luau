-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local PlayerFeedback = script:FindFirstAncestor("PlayerFeedback")
local Parent = PlayerFeedback.Parent
local PromiseModule = require(Parent.Promise)
local PerformFetch = require(Parent.Http).PerformFetch
local GameGetPlayerFeedbackMetadataModule = require(PlayerFeedback.Utils.GameGetPlayerFeedbackMetadata)
local FeedbackChannelModule = require(PlayerFeedback.Enums.FeedbackChannel)
local VoteStatus = require(Parent.GameVotesRodux).Enums.VoteStatus
local TModule = require(Parent.t)
local FlaggedMutedErrorFunction = require(Parent.Loggers).flaggedMutedError
local _ = require(PlayerFeedback.Types)

local function fetchKeymapper(Text): string
	return "luaapp.asset-review-api.channels" .. Text
end

local Map = {
	[VoteStatus.VotedUp] = "Upvote",
	[VoteStatus.VotedDown] = "Downvote"
}

local function findCategoryByType(List, Type)
	for _, Value in ipairs(List) do
		if Value.type == Type then
			return Value
		end
	end
	return nil
end

local InterfaceResult = TModule.interface({
	capabilities = TModule.interface({
		can_submit_review = TModule.boolean,
		can_submit_category_options = TModule.boolean,
		can_submit_comment = TModule.boolean
	}),
	categories = TModule.array(TModule.interface({
		type = TModule.string,
		label = TModule.string,
		allows_multiple_selections = TModule.boolean,
		options = TModule.array(TModule.interface({ id = TModule.string, label = TModule.string }))
	})),
	comment = TModule.interface({
		label = TModule.string,
		placeholder_text = TModule.string,
		minimum_length = TModule.number,
		maximum_length = TModule.number
	}),
	metadata = TModule.interface({
		disclaimer_label = TModule.string,
		submit_button_label = TModule.string,
		form_title_label = TModule.string
	})
})

return {
	Get = function(p1, _, RootPlaceId, p2)
		-- upvalues: PerformFetch (copy), GameGetPlayerFeedbackMetadataModule (copy), FeedbackChannelModule (copy), InterfaceResult (copy), FlaggedMutedErrorFunction (copy), PromiseModule (copy), Map (copy)
		return PerformFetch.Single("luaapp.asset-review-api.channels" .. RootPlaceId, function(_)
			-- upvalues: GameGetPlayerFeedbackMetadataModule (upval), p1 (copy), FeedbackChannelModule (upval), RootPlaceId (copy), InterfaceResult (upval), FlaggedMutedErrorFunction (upval), PromiseModule (upval), Map (upval), p2 (copy)
			return GameGetPlayerFeedbackMetadataModule(p1, FeedbackChannelModule.ExperienceDiscoveryPage, RootPlaceId):andThen(function(Result)
				-- upvalues: InterfaceResult (upval), FlaggedMutedErrorFunction (upval), PromiseModule (upval), Map (upval), p2 (upval), RootPlaceId (upval)
				local ResponseBody = Result and Result.responseBody
				local InterfaceResultResult, InterfaceResultResult2 = InterfaceResult(ResponseBody)
				
				if not InterfaceResultResult then
					FlaggedMutedErrorFunction("PlayerFeedbackMetadata", InterfaceResultResult2)
					
					return PromiseModule.reject({ HttpError = Enum.HttpError.OK })
				end
				local Entry = Map[p2]
				local Category = nil
				
				for _, Category1 in ipairs(ResponseBody.categories) do
					if Category1.type == Entry then
						Category = Category1
						break
					end
				end
				if Category == nil then
					FlaggedMutedErrorFunction("PlayerFeedbackMetadata", string.format("Invalid category from player feedback metadata response: %s", Entry))
					
					return PromiseModule.reject({ HttpError = Enum.HttpError.OK })
				else
					return PromiseModule.resolve({
						rootPlaceId = RootPlaceId,
						canSubmitReview = ResponseBody.capabilities.can_submit_review,
						canSubmitComment = ResponseBody.capabilities.can_submit_comment,
						categoryType = Entry,
						category = Category,
						comment = ResponseBody.comment,
						metadata = ResponseBody.metadata
					})
				end
			end, function(p3)
				-- upvalues: PromiseModule (upval)
				return PromiseModule.reject(p3)
			end)
		end)
	end,
	GetFetchingStatus = function(p3, Text)
		-- upvalues: PerformFetch (copy)
		return PerformFetch.GetStatus(p3, "luaapp.asset-review-api.channels" .. Text)
	end
}