local Parent = script:FindFirstAncestor("SduiVerticalFeed").Parent
local SignalsModule = require(Parent.Signals)
local BuildPageRowsModule = require(Parent.SduiVerticalFeed.buildPageRows)
local ListContentTagsModule = require(Parent.SduiVerticalFeed.listContentTags)
local ReadFeedListContentModule = require(Parent.SduiVerticalFeed.readFeedListContent)

return table.freeze({
	hasListContent = function(p1, p2, p3, p4): boolean
		-- upvalues: ReadFeedListContentModule (copy)
		return ReadFeedListContentModule(p1, p2, p3, p4) ~= nil
	end,
	buildPageRows = function(p1, Callback)
		-- upvalues: SignalsModule (copy), ReadFeedListContentModule (copy), ListContentTagsModule (copy), BuildPageRowsModule (copy)
		return BuildPageRowsModule(p1, (SignalsModule.createComputed(function(p2)
			-- upvalues: Callback (copy), ReadFeedListContentModule (upval), ListContentTagsModule (upval)
			local CallbackResult = Callback(p2)
			local FeedListContentModule = if CallbackResult == nil then nil else ReadFeedListContentModule(CallbackResult.entry, CallbackResult.appPage, p2, CallbackResult.defaultsToList)
			
			return if CallbackResult == nil or FeedListContentModule == nil then nil else {
				content = FeedListContentModule,
				impressionsTag = ListContentTagsModule.impressionsTagOf(FeedListContentModule, CallbackResult.routeName, CallbackResult.appPage),
				sduiContext = CallbackResult.sduiContext,
				debugName = CallbackResult.debugName,
				configKey = CallbackResult.configKey,
				localAnalyticsData = CallbackResult.localAnalyticsData,
				componentType = CallbackResult.componentType,
				dataUpdatedTimestamp = CallbackResult.dataUpdatedTimestamp,
				scrollPerformanceIntervalName = CallbackResult.scrollPerformanceIntervalName,
				feedTopMargin = CallbackResult.feedTopMargin
			}
		end)))
	end
})