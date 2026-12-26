-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.8ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClientModule = require(Parent.HttpClient)
local _ = require(Parent.MomentsTypes)
local _ = require(DataHydration.Moments.MomentsStoreTypes)
local ConstructApiUrlModule = require(DataHydration.Moments.Util.constructApiUrl)
local Set = {
	comments = true,
	reactionMilestone = true,
	likes = true,
	rollup = true
}
local Set1 = { creator = true, commenter = true }

local function optionalNumber(Commenters) --[[ Line: 34 | Recovered 7 calls inlined by the compiler ]]
	return if type(Commenters) == "number" then Commenters else nil
end

local function asObject(Counts) --[[ Line: 38 | Recovered 2 calls inlined by the compiler ]]
	return if type(Counts) == "table" then Counts else {}
end

local function decodeToast(Toast)
	-- upvalues: Set (copy), Set1 (copy), asObject (copy), optionalNumber (copy)
	assert(type(Toast) == "table", "postNextToast: toast was not an object")
	local Kind = Toast.kind
	assert(type(Kind) == "string" and Set[Kind], `postNextToast: unknown toast kind {tostring(Kind)}`)
	local FeedItemId = Toast.feedItemId
	assert(type(FeedItemId) == "string", "postNextToast: toast had no feedItemId")
	local ActorUserIds = {}
	local ActorUserIds1 = Toast.actorUserIds
	
	if type(ActorUserIds1) == "table" then
		for _, Value in ActorUserIds1 do
			if type(Value) == "number" then
				table.insert(ActorUserIds, Value)
			end
		end
	end
	local Category = Toast.category
	local Category1 = if type(Category) == "string" and Set1[Category] then Category else nil
	local Counts = Toast.counts
	local AsObjectResult = asObject(Counts)
	local Comments = AsObjectResult.comments
	local OptionalNumberResult = optionalNumber(Comments)
	local Commenters = AsObjectResult.commenters
	local OptionalNumberResult1 = optionalNumber(Commenters)
	local Milestone = AsObjectResult.milestone
	local OptionalNumberResult2 = optionalNumber(Milestone)
	local Moments = AsObjectResult.moments
	local OptionalNumberResult3 = optionalNumber(Moments)
	local ReactionMilestones = AsObjectResult.reactionMilestones
	local OptionalNumberResult4 = optionalNumber(ReactionMilestones)
	local LikedComments = AsObjectResult.likedComments
	local CommentId = Toast.commentId
	
	return {
		kind = Kind,
		category = Category1,
		feedItemId = FeedItemId,
		commentId = if type(CommentId) == "string" then CommentId else nil,
		actorUserIds = ActorUserIds,
		counts = {
			comments = OptionalNumberResult,
			commenters = OptionalNumberResult1,
			milestone = OptionalNumberResult2,
			moments = OptionalNumberResult3,
			reactionMilestones = OptionalNumberResult4,
			likedComments = optionalNumber(LikedComments)
		},
		truncated = Toast.truncated == true
	}
end

return function(Body, Network)
	-- upvalues: ConstructApiUrlModule (copy), HttpClientModule (copy), decodeToast (copy), asObject (copy), optionalNumber (copy)
	local NextToast, NextToast2 = ConstructApiUrlModule("engagement-activity-api/v1/activity/next-toast")
	
	return HttpClientModule.fetch({
		method = "POST",
		analyticsKey = "moments.next-toast",
		retry = false,
		url = NextToast,
		headers = NextToast2,
		body = Body,
		network = Network,
		decode = function(p1)
			-- upvalues: decodeToast (upval), asObject (upval), optionalNumber (upval)
			local AsObjectResult = asObject(p1)
			local RetryAfter = AsObjectResult.retryAfter
			
			return {
				toast = if AsObjectResult.toast == nil then nil else decodeToast(AsObjectResult.toast),
				retryAfter = optionalNumber(RetryAfter)
			}
		end
	})
end