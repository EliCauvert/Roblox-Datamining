-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SharedFlagsModule = require(game:GetService("CorePackages").Workspace.Packages.SharedFlags)
local FFlagEnableConsoleExpControls = SharedFlagsModule.FFlagEnableConsoleExpControls
local FFlagUnibarMenuOpenHamburgerGamepadIXP = SharedFlagsModule.FFlagUnibarMenuOpenHamburgerGamepadIXP
local UnibarMenuOpenHamburger = game:DefineFastFlag("UnibarMenuOpenHamburger", false)

return FFlagEnableConsoleExpControls and (FFlagUnibarMenuOpenHamburgerGamepadIXP or UnibarMenuOpenHamburger)