-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local ArgCheckModule = require(Parent.ArgCheck)
local CryoModule = require(Parent.Cryo)
local AddSduiRootConfigModule = require(ServerDrivenUi.Rodux.AddSduiRootConfig)
local RemoveSduiRootConfigModule = require(ServerDrivenUi.Rodux.RemoveSduiRootConfig)
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local SduiErrors = SduiCoreSystemModule.SduiErrors
local SduiLogger = SduiCoreSystemModule.SduiLogger
local GetItemCollectionKeyModule = require(ServerDrivenUi.DataStore.getItemCollectionKey)

return {
	key = "SduiConfigKey",
	reducer = function(p1, p2)
		-- upvalues: ArgCheckModule (copy), AddSduiRootConfigModule (copy), SduiLogger (copy), SduiErrors (copy), GetItemCollectionKeyModule (copy), CryoModule (copy), RemoveSduiRootConfigModule (copy)
		local p3 = p1 or {}
		assert(p3, "state must exist")
		ArgCheckModule.assert(typeof(p3) == "table", "state must be a table")
		
		if p2.type == AddSduiRootConfigModule.name then
			local CustomFeedStoreKey = p2.customFeedStoreKey or p2.page
			local Entry = p3[CustomFeedStoreKey]
			local Data = {
				rootConfig = p2.rootConfig,
				dataUpdatedTimestamp = p2.dataUpdatedTimestamp,
				itemCollections = Entry and Entry.itemCollections or {}
			}
			local Feed = p2.rootConfig.feed or (p2.rootConfig or nil)
			
			if typeof(Feed) ~= "table" then
				SduiLogger.reportError(SduiErrors.SduiErrorType.InvalidFeedInResponse, {
					message = `Invalid sdui.feed in response of type {typeof(Feed)}`
				}, p2.page)
				
				return p3
			end
			local FeedItems = Feed.props and Feed.props.feedItems or nil
			
			if FeedItems then
				local TopicId = nil
				local SortIndex = nil
				for _, FeedItem in FeedItems do
					local FeedItemKey = FeedItem.feedItemKey
					
					if not FeedItemKey then
						SduiLogger.reportError(SduiErrors.SduiErrorType.NilFeedItemKey, {
							message = "Missing feedItemKey for itemCollection in ConfigReducer"
						}, p2.page)
						continue
					end
					if Data.itemCollections[FeedItemKey] ~= nil then
						SduiLogger.reportError(SduiErrors.SduiErrorType.DuplicateFeedItemKey, {
							message = `Multiple item collections with same feedItemKey {FeedItemKey}`
						}, p2.page)
					end
					if not p2.expectedSduiFeedItems then
						Data.itemCollections[FeedItemKey] = {
							sduiConfig = FeedItem,
							dataUpdatedTimestamp = p2.dataUpdatedTimestamp
						}
						continue
					end
					TopicId = nil
					SortIndex = nil
					
					for _, ExpectedSduiFeedItem in p2.expectedSduiFeedItems do
						if ExpectedSduiFeedItem.feedItemKey == FeedItemKey then
							TopicId = ExpectedSduiFeedItem.topicId
							SortIndex = ExpectedSduiFeedItem.sortIndex
							break
						end
					end
					if TopicId == nil or SortIndex == nil then
						SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToFindCollectionId, {
							message = `Missing topicId or sortIndex for {FeedItemKey} in ConfigReducer. sortIndex = {SortIndex} topicId = {TopicId}`
						}, p2.page)
					end
					Data.itemCollections[GetItemCollectionKeyModule(TopicId, SortIndex)] = {
						sduiConfig = FeedItem,
						dataUpdatedTimestamp = p2.dataUpdatedTimestamp,
						topicId = TopicId,
						sortIndex = SortIndex
					}
				end
			end
			if p2.expectedSduiFeedItems then
				for _, ExpectedSduiFeedItem in p2.expectedSduiFeedItems do
					local ItemCollectionKeyModule = GetItemCollectionKeyModule(ExpectedSduiFeedItem.topicId, ExpectedSduiFeedItem.sortIndex)
					
					if Data.itemCollections[ItemCollectionKeyModule] == nil then
						SduiLogger.reportError(SduiErrors.SduiErrorType.NilItemCollection, {
							message = `Missing item collection data for an sdui feed item for topic: {ExpectedSduiFeedItem.topicId} sortIndex: {ExpectedSduiFeedItem.sortIndex}`,
							name = ExpectedSduiFeedItem.topicId
						}, p2.page)
					end
				end
			end
			p3 = CryoModule.Dictionary.union(p3, { [CustomFeedStoreKey] = Data })
			
			return p3
		else
			if p2.type == RemoveSduiRootConfigModule.name then
				local FeedStoreKey = p2.feedStoreKey
				
				if p3[FeedStoreKey] then
					p3 = CryoModule.Dictionary.omit(p3, FeedStoreKey)
				end
			end
			return p3
		end
	end
}