-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local MomentsCommentsModule = require(Parent.DataHydration.MomentsComments)
local MomentsGetMomentsCommentsStoreModule = require(Parent.DataHydration.MomentsGetMomentsCommentsStore)
local SharedFlagsModule = require(Parent.SharedFlags)
local MomentsGetMomentsReactionsStoreModule = require(Parent.DataHydration.MomentsGetMomentsReactionsStore)
local SignalsModule = require(Parent.Signals)
local GetCommentCollectionStoreModule = require(Moments.Components.Comments.GetCommentCollectionStore)
local GetCommentSessionFiltersStoreModule = require(Moments.Components.Comments.GetCommentSessionFiltersStore)
local GetCommentReactionsStoreModule = require(Moments.Stores.GetCommentReactionsStore)
local CreateCommentsListCoordinatorModule = require(script.Parent.createCommentsListCoordinator)
local FFlagMomentsComments = SharedFlagsModule.FFlagMomentsComments
local FFlagMomentsCommentDeepLinks = SharedFlagsModule.FFlagMomentsCommentDeepLinks
local FFlagMomentsCommentLevelEventsModule = require(Moments.Flags.FFlagMomentsCommentLevelEvents)

local function getCommentPostedCallback(p1, p2)
	local RecommendationSession = require(script.Parent.Parent.Sheet.getCommentsSheetStore)(false).getRecommendationSession(p1, p2)
	
	return if RecommendationSession == nil then nil else RecommendationSession.logComment
end

local function getPinnedCommentId(p1, p2)
	local Target = require(script.Parent.Parent.Sheet.getCommentsSheetStore)(false).getTarget(p1, p2)
	
	return if Target == nil then nil else Target.commentId
end

local function getCommentDeletedCallback(p1, p2)
	local RecommendationSession = require(script.Parent.Parent.Sheet.getCommentsSheetStore)(false).getRecommendationSession(p1, p2)
	
	return if RecommendationSession == nil then nil else RecommendationSession.logCommentDelete
end

local function getCommentActionLogger(p1, p2)
	local RecommendationSession = require(script.Parent.Parent.Sheet.getCommentsSheetStore)(false).getRecommendationSession(p1, p2)
	
	return if RecommendationSession == nil then nil else RecommendationSession.logCommentAction
end

return SignalsModule.createComputed(function(_)
	-- upvalues: MomentsGetMomentsCommentsStoreModule (copy), CreateCommentsListCoordinatorModule (copy), GetCommentCollectionStoreModule (copy), FFlagMomentsComments (copy), GetCommentReactionsStoreModule (copy), MomentsGetMomentsReactionsStoreModule (copy), GetCommentSessionFiltersStoreModule (copy), MomentsCommentsModule (copy), getCommentPostedCallback (copy), getCommentDeletedCallback (copy), FFlagMomentsCommentDeepLinks (copy), getPinnedCommentId (copy), FFlagMomentsCommentLevelEventsModule (copy), getCommentActionLogger (copy)
	return CreateCommentsListCoordinatorModule({
		collectionStore = GetCommentCollectionStoreModule(false),
		commentsStore = MomentsGetMomentsCommentsStoreModule(false),
		reactionStore = if FFlagMomentsComments then GetCommentReactionsStoreModule(false) else nil,
		catalogStore = if FFlagMomentsComments then MomentsGetMomentsReactionsStoreModule(false) else nil,
		sessionFilters = GetCommentSessionFiltersStoreModule(false),
		network = MomentsCommentsModule.resolveCommentsNetwork(nil),
		getCommentPostedCallback = if FFlagMomentsComments then getCommentPostedCallback else nil,
		getAnalyticsSession = if FFlagMomentsComments then function(p1, p2)
			return require(script.Parent.Parent.Sheet.getCommentsSheetStore)(false).getAnalyticsSession(p1, p2)
		end else nil,
		getCommentDeletedCallback = if FFlagMomentsComments then getCommentDeletedCallback else nil,
		getPinnedCommentId = if FFlagMomentsCommentDeepLinks then getPinnedCommentId else nil,
		getCommentActionLogger = if FFlagMomentsCommentLevelEventsModule then getCommentActionLogger else nil
	})
end)