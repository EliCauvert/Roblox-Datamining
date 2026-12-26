-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local AppShortcutBar = script:FindFirstAncestor("AppShortcutBar")
local Parent = AppShortcutBar.Parent
local ReactModule = require(Parent.React)
local CryoModule = require(Parent.Cryo)
local AppShortcutBarModule = require(AppShortcutBar.Components.AppShortcutBar)
local AppStickyShortcutBarModule = require(AppShortcutBar.Components.AppStickyShortcutBar)
local UseAppShortcutBarPropsModule = require(script.Parent.useAppShortcutBarProps)
local UseAppPolicyFunction = require(Parent.UniversalAppPolicy).useAppPolicy
local FFlagEnableStickyShortcutBarOnAllPlatforms = require(Parent.SharedFlags).FFlagEnableStickyShortcutBarOnAllPlatforms

function AppShortcutBarContainer(p1)
	-- upvalues: UseAppShortcutBarPropsModule (copy), UseAppPolicyFunction (copy), FFlagEnableStickyShortcutBarOnAllPlatforms (copy), ReactModule (copy), AppStickyShortcutBarModule (copy), CryoModule (copy), AppShortcutBarModule (copy)
	local UseAppShortcutBarPropsModuleResult = UseAppShortcutBarPropsModule()
	
	if UseAppPolicyFunction(function(p2)
		return p2.getStickyShortcutBarEnabled()
	end) or FFlagEnableStickyShortcutBarOnAllPlatforms then
		return ReactModule.createElement(AppStickyShortcutBarModule, if FFlagEnableStickyShortcutBarOnAllPlatforms then CryoModule.Dictionary.join(UseAppShortcutBarPropsModuleResult, {
			isLeftNavVisible = p1.isLeftNavVisible,
			currentPage = p1.currentPage
		}) else UseAppShortcutBarPropsModuleResult)
	else
		return ReactModule.createElement(AppShortcutBarModule, UseAppShortcutBarPropsModuleResult)
	end
end

return AppShortcutBarContainer