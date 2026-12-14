local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local ReactModule = require(Parent.React)
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local GetGroupSduiPageConfigModule = require(Groups.Common.getGroupSduiPageConfig)
local UseGroupsWrapperContextModule = require(Groups.Contexts.useGroupsWrapperContext)

return function(p1)
	-- upvalues: UseGroupsWrapperContextModule (copy), ReactModule (copy), GetGroupSduiPageConfigModule (copy), SignalsModule (copy), SduiSharedUtilitiesModule (copy), SignalsReactModule (copy)
	local UseGroupsWrapperContextModuleResult = UseGroupsWrapperContextModule()
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: GetGroupSduiPageConfigModule (upval), UseGroupsWrapperContextModuleResult (copy), p1 (copy)
		return GetGroupSduiPageConfigModule.getGroupSduiPageConfig("overview", UseGroupsWrapperContextModuleResult.userId, p1)
	end, { UseGroupsWrapperContextModuleResult.userId, p1 })
	
	return {
		groupId = if UseMemoResult then UseMemoResult.groupId else nil,
		title = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
			-- upvalues: SignalsModule (upval), UseMemoResult (copy), SduiSharedUtilitiesModule (upval)
			return SignalsModule.createComputed(function(p2)
				-- upvalues: UseMemoResult (upval), SduiSharedUtilitiesModule (upval)
				return if UseMemoResult then SduiSharedUtilitiesModule.getSduiApiStore().getTitle(UseMemoResult.configKey, p2) else nil
			end)
		end, { UseMemoResult })))
	}
end