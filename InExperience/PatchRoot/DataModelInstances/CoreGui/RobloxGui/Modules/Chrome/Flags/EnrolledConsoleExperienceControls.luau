-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local FFlagEnableInExperienceHandheldControls = require(game:GetService("CorePackages").Workspace.Packages.SharedFlags).FFlagEnableInExperienceHandheldControls
local Chrome = script.Parent.Parent.Parent.Chrome
local FFlagUnibarMenuOpenHamburgerModule = require(Chrome.Flags.FFlagUnibarMenuOpenHamburger)
local FFlagUnibarMenuOpenSubmenuModule = require(Chrome.Flags.FFlagUnibarMenuOpenSubmenu)

return FFlagUnibarMenuOpenHamburgerModule or FFlagUnibarMenuOpenSubmenuModule or FFlagEnableInExperienceHandheldControls