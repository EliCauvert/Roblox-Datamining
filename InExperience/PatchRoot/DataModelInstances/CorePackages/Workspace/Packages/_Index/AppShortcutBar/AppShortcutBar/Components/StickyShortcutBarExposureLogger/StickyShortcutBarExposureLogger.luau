-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local AppShortcutBar = script:FindFirstAncestor("AppShortcutBar")
local UseIsStickyShortcutBarEnabledModule = require(AppShortcutBar.Hooks.useIsStickyShortcutBarEnabled)
local UseStickyShortcutBarExposureLoggingModule = require(AppShortcutBar.Hooks.useStickyShortcutBarExposureLogging)

return function(p1)
	-- upvalues: UseIsStickyShortcutBarEnabledModule (copy), UseStickyShortcutBarExposureLoggingModule (copy)
	UseStickyShortcutBarExposureLoggingModule((UseIsStickyShortcutBarEnabledModule(p1.currentPage)))
	
	return nil
end