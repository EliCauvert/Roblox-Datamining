-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local ReactModule = require(Parent.React)
local NavigationModule = require(Parent.Navigation)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local AppAttentionModule = require(Parent.AppAttention)
local GetAppAttentionStoreModule = require(Parent.AppAttention.GetAppAttentionStore)
local GroupSidebarContextModule = require(Groups.Contexts.GroupSidebarContext)
local UseGroupsWrapperContextModule = require(Groups.Contexts.useGroupsWrapperContext)
local UseGroupSidebarAnalyticsModule = require(Groups.Hooks.useGroupSidebarAnalytics)
local Computed = SignalsModule.createComputed(function(): boolean
	return true
end)

return function(Loaded)
	-- upvalues: ReactModule (copy), GroupSidebarContextModule (copy), UseGroupSidebarAnalyticsModule (copy), UseGroupsWrapperContextModule (copy), SignalsReactModule (copy), Computed (copy), NavigationModule (copy), GetAppAttentionStoreModule (copy), AppAttentionModule (copy)
	local UseContextResult = ReactModule.useContext(GroupSidebarContextModule)
	assert(UseContextResult, "Community sidebar analytics requires its page provider")
	local UseGroupSidebarAnalyticsModuleResult = UseGroupSidebarAnalyticsModule()
	local UseRefResult = ReactModule.useRef(UseGroupSidebarAnalyticsModuleResult)
	UseRefResult.current = UseGroupSidebarAnalyticsModuleResult
	local UseSignalStateResult = SignalsReactModule.useSignalState(UseGroupsWrapperContextModule().getIsFocused or Computed)
	local IsUseEarlyIsFocusedResult = NavigationModule.useEarlyIsFocused() == true
	local UseRefResult1 = ReactModule.useRef({
		onTop = UseSignalStateResult,
		focused = IsUseEarlyIsFocusedResult,
		loaded = Loaded
	})
	UseRefResult1.current.onTop = UseSignalStateResult
	UseRefResult1.current.focused = IsUseEarlyIsFocusedResult
	UseRefResult1.current.loaded = Loaded
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseRefResult1 (copy), GetAppAttentionStoreModule (upval), UseRefResult (copy), UseContextResult (copy)
		local Current = UseRefResult1.current
		local OnTop = not GetAppAttentionStoreModule(false).getIsAway(false) and Current.onTop
		
		if OnTop then
			UseRefResult.current.sessionStarted()
		else
			UseRefResult.current.sessionEnded()
		end
		local Loaded = OnTop and (Current.focused and Current.loaded)
		UseContextResult.setPageActive(Loaded)
		
		if Loaded then
			UseRefResult.current.pageShown()
		end
	end, { UseContextResult })
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), UseContextResult (copy)
		local Current = UseRefResult.current
		
		return function()
			-- upvalues: UseContextResult (upval), Current (copy)
			UseContextResult.setPageActive(false)
			Current.sessionEnded()
		end
	end, { UseContextResult })
	ReactModule.useEffect(UseResult, {
		UseSignalStateResult,
		IsUseEarlyIsFocusedResult,
		Loaded,
		UseResult
	})
	ReactModule.useEffect(function()
		-- upvalues: AppAttentionModule (upval), GetAppAttentionStoreModule (upval), UseResult (copy)
		return AppAttentionModule.observeAway(GetAppAttentionStoreModule(false).getIsAway, { onLeave = UseResult, onReturn = UseResult })
	end, { UseResult })
end