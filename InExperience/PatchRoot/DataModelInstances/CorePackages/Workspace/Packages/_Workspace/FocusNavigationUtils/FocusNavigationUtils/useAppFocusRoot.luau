-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local FocusNavigationUtils = script:FindFirstAncestor("FocusNavigationUtils")
local Parent = FocusNavigationUtils.Parent
local _ = require(Parent.ReactFocusNavigation)
local CryoModule = require(Parent.Cryo)
local NavigationModule = require(Parent.Navigation)
local UseFocusRootModule = require(FocusNavigationUtils.useFocusRoot)
local UseDefaultAppEventHandlersModule = require(FocusNavigationUtils.useDefaultAppEventHandlers)
local FocusNavigationDefaultEventMapModule = require(FocusNavigationUtils.FocusNavigationDefaultEventMap)
local T = {}

return function(p1)
	-- upvalues: T (copy), NavigationModule (copy), UseDefaultAppEventHandlersModule (copy), CryoModule (copy), FocusNavigationDefaultEventMapModule (copy), UseFocusRootModule (copy)
	local CustomEventHandlers = p1.customEventHandlers or T
	local CustomEventMap = p1.customEventMap or T
	local UseNavigationFocusResult = NavigationModule.useNavigationFocus()
	local UnionResult = CryoModule.Dictionary.union(UseDefaultAppEventHandlersModule(), CustomEventHandlers)
	local UnionResult1 = CryoModule.Dictionary.union(FocusNavigationDefaultEventMapModule, CustomEventMap)
	
	return UseFocusRootModule((CryoModule.Dictionary.union(p1, {
		customEventHandlers = CryoModule.None,
		eventHandlers = UnionResult,
		eventMap = UnionResult1,
		isFocusable = (p1.isFocusable == nil or p1.isFocusable) and (UseNavigationFocusResult == nil or UseNavigationFocusResult),
		isAutoFocusRoot = p1.isAutoFocusRoot ~= nil and p1.isAutoFocusRoot
	})))
end