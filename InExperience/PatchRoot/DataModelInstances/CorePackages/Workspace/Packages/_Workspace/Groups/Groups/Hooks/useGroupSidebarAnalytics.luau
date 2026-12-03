local HttpService = game:GetService("HttpService")
local Groups = script:FindFirstAncestor("Groups")
local ReactModule = require(Groups.Parent.React)
local GroupSidebarContextModule = require(Groups.Contexts.GroupSidebarContext)
local EventNamesModule = require(Groups.Analytics.EventNames)
local UseGroupsAnalyticsModule = require(Groups.Hooks.useGroupsAnalytics)
local _ = require(Groups.Stores.createGroupSidebarState)

local function createSidebarAnalytics(UseContextResult, Callback)
	-- upvalues: EventNamesModule (copy), HttpService (copy)
	local function _(p1, EntrypointImpressionId)
		-- upvalues: UseContextResult (copy)
		return {
			groupId = tonumber(p1),
			entrypointImpressionId = EntrypointImpressionId,
			sessionId = UseContextResult.sessionId()
		}
	end
	
	local _ = function(p1, p2, ClickTargetId)
		-- upvalues: Callback (copy), UseContextResult (copy)
		Callback(p1, {
			groupId = tonumber(p2),
			clickTargetId = ClickTargetId,
			sessionId = UseContextResult.sessionId()
		})
	end
	
	return {
		pageShown = function()
			-- upvalues: UseContextResult (copy), Callback (copy), EventNamesModule (upval)
			if UseContextResult.exposePage() then
				Callback(EventNamesModule.CommunitySidebarPageExposure, { sessionId = UseContextResult.sessionId() })
			end
		end,
		sessionStarted = function()
			-- upvalues: UseContextResult (copy), Callback (copy), EventNamesModule (upval)
			local StartSessionResult = UseContextResult.startSession()
			
			if StartSessionResult then
				Callback(EventNamesModule.CommunitySidebarSessionStart, StartSessionResult)
			end
		end,
		sessionEnded = function()
			-- upvalues: UseContextResult (copy), Callback (copy), EventNamesModule (upval)
			local EndSessionResult = UseContextResult.endSession()
			
			if EndSessionResult then
				Callback(EventNamesModule.CommunitySidebarSessionEnd, EndSessionResult)
			end
		end,
		exploreClicked = function()
			-- upvalues: Callback (copy), EventNamesModule (upval), UseContextResult (copy)
			Callback(EventNamesModule.CommunitySidebarExploreClicked, { sessionId = UseContextResult.sessionId() })
		end,
		searchClicked = function()
			-- upvalues: Callback (copy), EventNamesModule (upval), UseContextResult (copy)
			Callback(EventNamesModule.CommunitySidebarSearchClicked, { sessionId = UseContextResult.sessionId() })
		end,
		createClicked = function()
			-- upvalues: Callback (copy), EventNamesModule (upval), UseContextResult (copy)
			Callback(EventNamesModule.CommunitySidebarCreateClicked, { sessionId = UseContextResult.sessionId() })
		end,
		communityShown = function(p1, EntrypointImpressionId)
			-- upvalues: Callback (copy), EventNamesModule (upval), UseContextResult (copy)
			Callback(EventNamesModule.CommunitySidebarEntrypointExposure, {
				groupId = tonumber(p1),
				entrypointImpressionId = EntrypointImpressionId,
				sessionId = UseContextResult.sessionId()
			})
		end,
		communityClicked = function(p1)
			-- upvalues: UseContextResult (copy), HttpService (upval), Callback (copy), EventNamesModule (upval)
			Callback(EventNamesModule.CommunitySidebarEntrypointClick, {
				groupId = tonumber(p1),
				entrypointImpressionId = UseContextResult.rowImpressionId(p1) or HttpService:GenerateGUID(false),
				sessionId = UseContextResult.sessionId()
			})
		end,
		sectionClicked = function(p1, ClickTargetId)
			-- upvalues: EventNamesModule (upval), Callback (copy), UseContextResult (copy)
			Callback(EventNamesModule.CommunitySidebarSectionClicked, {
				groupId = tonumber(p1),
				clickTargetId = ClickTargetId,
				sessionId = UseContextResult.sessionId()
			})
		end,
		categoryClicked = function(p1, ClickTargetId)
			-- upvalues: EventNamesModule (upval), Callback (copy), UseContextResult (copy)
			Callback(EventNamesModule.CommunitySidebarCategoryClicked, {
				groupId = tonumber(p1),
				clickTargetId = ClickTargetId,
				sessionId = UseContextResult.sessionId()
			})
		end,
		sectionToggled = function(p1, Section, p2)
			-- upvalues: Callback (copy), EventNamesModule (upval), UseContextResult (copy)
			Callback(EventNamesModule.CommunitySidebarSectionToggled, {
				groupId = tonumber(p1),
				section = Section,
				expanded = if p2 then 1 else 0,
				sessionId = UseContextResult.sessionId()
			})
		end
	}
end

return function()
	-- upvalues: ReactModule (copy), GroupSidebarContextModule (copy), UseGroupsAnalyticsModule (copy), createSidebarAnalytics (copy)
	local UseContextResult = ReactModule.useContext(GroupSidebarContextModule)
	assert(UseContextResult, "Community sidebar analytics requires its page provider")
	local FireAnalyticsEvent = UseGroupsAnalyticsModule().fireAnalyticsEvent
	
	return ReactModule.useMemo(function()
		-- upvalues: createSidebarAnalytics (upval), UseContextResult (copy), FireAnalyticsEvent (copy)
		return (createSidebarAnalytics(UseContextResult, FireAnalyticsEvent))
	end, { UseContextResult, FireAnalyticsEvent })
end