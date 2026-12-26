-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local FocusNavigationUtils = script:FindFirstAncestor("FocusNavigationUtils")
local Parent = FocusNavigationUtils.Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.ReactFocusNavigation)
local CryoModule = require(Parent.Cryo)
local NavigationModule = require(Parent.Navigation)
local UseAppFocusRootModule = require(script.Parent.useAppFocusRoot)
local BaseFocusRootModule = require(FocusNavigationUtils.BaseFocusRoot)
local FFlagFocusRootUseHooksModule = require(script.Parent.FFlagFocusRootUseHooks)
local FocusRootModule = require(FocusNavigationUtils.FocusRoot)
local UseDefaultAppEventHandlersModule = require(FocusNavigationUtils.useDefaultAppEventHandlers)
local FocusNavigationDefaultEventMapModule = require(FocusNavigationUtils.FocusNavigationDefaultEventMap)
local T = {}

return function(p1)
	-- upvalues: FFlagFocusRootUseHooksModule (copy), UseAppFocusRootModule (copy), ReactModule (copy), BaseFocusRootModule (copy), T (copy), NavigationModule (copy), UseDefaultAppEventHandlersModule (copy), CryoModule (copy), FocusNavigationDefaultEventMapModule (copy), FocusRootModule (copy)
	if FFlagFocusRootUseHooksModule then
		return ReactModule.createElement(BaseFocusRootModule, {
			ref = UseAppFocusRootModule(p1),
			isIsolated = p1.isIsolated,
			frameProps = p1.frameProps
		}, p1.children)
	else
		local CustomEventHandlers = p1.customEventHandlers or T
		local CustomEventMap = p1.customEventMap or T
		local UseNavigationFocusResult = NavigationModule.useNavigationFocus()
		local UnionResult = CryoModule.Dictionary.union(UseDefaultAppEventHandlersModule(), CustomEventHandlers)
		local UnionResult1 = CryoModule.Dictionary.union(FocusNavigationDefaultEventMapModule, CustomEventMap)
		
		return ReactModule.createElement(FocusRootModule, CryoModule.Dictionary.union(p1, {
			customEventHandlers = CryoModule.None,
			eventHandlers = UnionResult,
			eventMap = UnionResult1,
			isFocusable = (p1.isFocusable == nil or p1.isFocusable) and (UseNavigationFocusResult == nil or UseNavigationFocusResult),
			isAutoFocusRoot = p1.isAutoFocusRoot ~= nil and p1.isAutoFocusRoot
		}), p1.children)
	end
end