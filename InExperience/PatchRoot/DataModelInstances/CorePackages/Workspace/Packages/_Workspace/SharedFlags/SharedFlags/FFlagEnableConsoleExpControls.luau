-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script.Parent
local FFlagEnableConsoleExpControlsIXPModule = require(Parent:WaitForChild("FFlagEnableConsoleExpControlsIXP"))
local FFlagEnableInExperienceHandheldControlsModule = require(Parent:WaitForChild("FFlagEnableInExperienceHandheldControls"))
local EnableConsoleExpControls684 = game:DefineFastFlag("EnableConsoleExpControls684", false)

return FFlagEnableConsoleExpControlsIXPModule or (FFlagEnableInExperienceHandheldControlsModule or EnableConsoleExpControls684)