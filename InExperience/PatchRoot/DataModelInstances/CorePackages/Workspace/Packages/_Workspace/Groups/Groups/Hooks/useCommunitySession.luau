local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.Signals)
local CreateCommunitySessionTrackerModule = require(Groups.Analytics.createCommunitySessionTracker)
local CreateInputActivityTrackerModule = require(Groups.Analytics.createInputActivityTracker)
local GetAppAttentionStoreModule = require(Groups.Analytics.getAppAttentionStore)
local GetCommunityEnterFromModule = require(Groups.Analytics.getCommunityEnterFrom)
local IsValidGroupIdFunction = require(Groups.Common.getGroupSduiPageConfig).isValidGroupId
local GroupsRoutesModule = require(Groups.Navigation.GroupsRoutes)
local UseGroupsWrapperContextModule = require(Groups.Contexts.useGroupsWrapperContext)
local UseGroupsAnalyticsModule = require(script.Parent.useGroupsAnalytics)

local function _(p1, p2)
	return function(p3)
		-- upvalues: p1 (copy), p2 (copy)
		local v1 = p1(p3)
		local Inverted = not p2 or p2(p3)
		
		return not v1 and Inverted
	end
end

return function(p1)
	-- upvalues: UseGroupsAnalyticsModule (copy), UseGroupsWrapperContextModule (copy), ReactModule (copy), IsValidGroupIdFunction (copy), CreateInputActivityTrackerModule (copy), CreateCommunitySessionTrackerModule (copy), GetAppAttentionStoreModule (copy), GroupsRoutesModule (copy), GetCommunityEnterFromModule (copy)
	local FireAnalyticsEvent = UseGroupsAnalyticsModule().fireAnalyticsEvent
	local GetIsFocusedFunction = UseGroupsWrapperContextModule().getIsFocused
	local GroupId = p1.groupId
	local Source = p1.source
	ReactModule.useEffect(function()
		-- upvalues: IsValidGroupIdFunction (upval), GroupId (copy), CreateInputActivityTrackerModule (upval), CreateCommunitySessionTrackerModule (upval), FireAnalyticsEvent (copy), GetAppAttentionStoreModule (upval), GetIsFocusedFunction (copy), GroupsRoutesModule (upval), GetCommunityEnterFromModule (upval), Source (copy)
		if IsValidGroupIdFunction(GroupId) then
			local InputActivityTrackerModule = CreateInputActivityTrackerModule({
				clock = function()
					return DateTime.now().UnixTimestampMillis
				end
			})
			local GetIsAwayFunction = GetAppAttentionStoreModule().getIsAway
			local StartResult = CreateCommunitySessionTrackerModule({
				fireEvent = FireAnalyticsEvent,
				getIsActive = function(p2)
					-- upvalues: GetIsAwayFunction (copy), GetIsFocusedFunction (copy)
					local v1 = GetIsAwayFunction(p2)
					local Inverted = not GetIsFocusedFunction or GetIsFocusedFunction(p2)
					
					return not v1 and Inverted
				end,
				inputActivity = InputActivityTrackerModule
			}).start({
				groupId = tonumber(GroupId),
				pageRoute = GroupsRoutesModule.GroupOverviewPane,
				locationTab = GroupsRoutesModule.GroupOverviewPane,
				enterFrom = GetCommunityEnterFromModule(Source)
			})
			
			return function()
				-- upvalues: StartResult (copy), InputActivityTrackerModule (copy)
				StartResult()
				InputActivityTrackerModule.dispose()
			end
		else
			return nil
		end
	end, {
		FireAnalyticsEvent,
		GetIsFocusedFunction,
		GroupId,
		Source
	})
end