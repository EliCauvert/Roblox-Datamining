-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("FriendsCalling").Parent
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local ReactModule = require(Parent.React)
local ReactFocusNavigationModule = require(Parent.ReactFocusNavigation)
local BugBashReportViewModule = require(script.Parent.BugBashReportView)
local UseBugBashReportViewModelModule = require(script.Parent.useBugBashReportViewModel)

local function InExperienceFocusNavigation(p1)
	-- upvalues: ReactModule (copy), ReactFocusNavigationModule (copy), FocusNavigationUtilsModule (copy)
	local UseStateResult = ReactModule.useState(function()
		-- upvalues: ReactFocusNavigationModule (upval)
		return ReactFocusNavigationModule.FocusNavigationService.new(ReactFocusNavigationModule.EngineInterface.CoreGui)
	end)
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult (copy)
		return function()
			-- upvalues: UseStateResult (upval)
			UseStateResult:teardown()
		end
	end, { UseStateResult })
	
	return ReactModule.createElement(ReactFocusNavigationModule.FocusNavigationContext.Provider, { value = UseStateResult }, {
		FocusNavigableSurfaceRegistry = ReactModule.createElement(FocusNavigationUtilsModule.FocusNavigableSurfaceRegistry.Provider, nil, p1.children)
	})
end

return function(p1)
	-- upvalues: UseBugBashReportViewModelModule (copy), ReactModule (copy), BugBashReportViewModule (copy), InExperienceFocusNavigation (copy)
	local Element = ReactModule.createElement(BugBashReportViewModule, (UseBugBashReportViewModelModule(p1)))
	
	if p1.isInExperience then
		return ReactModule.createElement(InExperienceFocusNavigation, nil, { BugBashReport = Element })
	else
		return Element
	end
end