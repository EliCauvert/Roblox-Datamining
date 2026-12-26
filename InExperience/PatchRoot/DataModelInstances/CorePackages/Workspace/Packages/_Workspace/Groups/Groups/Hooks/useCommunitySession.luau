-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local ReactModule = require(Parent.React)
local HttpService = game:GetService("HttpService")
local _ = require(Parent.Signals)
local CreateCommunitySessionTrackerModule = require(Groups.Analytics.createCommunitySessionTracker)
local CreateInputActivityTrackerModule = require(Groups.Analytics.createInputActivityTracker)
local GetAppAttentionStoreModule = require(Groups.Analytics.getAppAttentionStore)
local GetCommunityEnterFromModule = require(Groups.Analytics.getCommunityEnterFrom)
local IsValidGroupIdFunction = require(Groups.Common.getGroupSduiPageConfig).isValidGroupId
local UseGroupsWrapperContextModule = require(Groups.Contexts.useGroupsWrapperContext)
local UseGroupsAnalyticsModule = require(script.Parent.useGroupsAnalytics)

local function createGetIsActive(p1, p2)
	return function(p3)
		-- upvalues: p1 (copy), p2 (copy)
		local v1 = p1(p3)
		local Inverted = not p2 or p2(p3)
		
		return not v1 and Inverted
	end
end

return function(p1)
	-- upvalues: UseGroupsAnalyticsModule (copy), UseGroupsWrapperContextModule (copy), IsValidGroupIdFunction (copy), ReactModule (copy), HttpService (copy), CreateInputActivityTrackerModule (copy), CreateCommunitySessionTrackerModule (copy), GetAppAttentionStoreModule (copy), GetCommunityEnterFromModule (copy)
	local FireAnalyticsEvent = UseGroupsAnalyticsModule().fireAnalyticsEvent
	local GetIsFocusedFunction = UseGroupsWrapperContextModule().getIsFocused
	local GroupId = p1.groupId
	local Source = p1.source
	local LocationTab = p1.locationTab
	local IsValidGroupId = IsValidGroupIdFunction(GroupId)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: IsValidGroupId (copy), HttpService (upval)
		return if IsValidGroupId then HttpService:GenerateGUID(false) else nil
	end, {
		FireAnalyticsEvent, GetIsFocusedFunction, GroupId, Source, LocationTab,
		IsValidGroupId
	})
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	ReactModule.useEffect(function()
		-- upvalues: UseMemoResult (copy), CreateInputActivityTrackerModule (upval), CreateCommunitySessionTrackerModule (upval), FireAnalyticsEvent (copy), GetAppAttentionStoreModule (upval), GetIsFocusedFunction (copy), HttpService (upval), UseStateResult2 (copy), GroupId (copy), LocationTab (copy), GetCommunityEnterFromModule (upval), Source (copy)
		if UseMemoResult then
			local Flag = false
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
				inputActivity = InputActivityTrackerModule,
				newId = function()
					-- upvalues: Flag (ref), UseMemoResult (copy), HttpService (upval)
					if Flag then
						return HttpService:GenerateGUID(false)
					else
						Flag = true
						
						return UseMemoResult
					end
				end,
				onSessionChange = function(SessionId)
					-- upvalues: UseMemoResult (copy), UseStateResult2 (upval)
					if SessionId ~= UseMemoResult then
						UseStateResult2({ after = UseMemoResult, sessionId = SessionId })
					end
				end
			}).start({
				groupId = tonumber(GroupId),
				pageRoute = `/{LocationTab}`,
				locationTab = LocationTab,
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
		FireAnalyticsEvent, GetIsFocusedFunction, GroupId, Source, LocationTab,
		UseMemoResult
	})
	
	return if UseStateResult and UseStateResult.after == UseMemoResult then UseStateResult.sessionId else UseMemoResult
end