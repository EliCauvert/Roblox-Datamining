-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local FFlagAppIaHomeSubTabModule = require(script.Parent.FFlagAppIaHomeSubTab)
local ChartsInFlyoutAddSubTabDependency = game:DefineFastFlag("ChartsInFlyoutAddSubTabDependency", false)

return game:DefineFastFlag("EnableChartsInFlyout", false) and (not ChartsInFlyoutAddSubTabDependency or FFlagAppIaHomeSubTabModule)