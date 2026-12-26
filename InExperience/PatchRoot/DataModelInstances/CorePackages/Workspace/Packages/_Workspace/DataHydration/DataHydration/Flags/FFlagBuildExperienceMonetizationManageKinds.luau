-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local FFlagBuildExperienceMonetizationMultiKindModule = require(script.Parent.FFlagBuildExperienceMonetizationMultiKind)
local FFlagBuildExperienceMonetizationNativeUIModule = require(script.Parent.FFlagBuildExperienceMonetizationNativeUI)
local FFlagBuildExperienceMonetizationProductEditingModule = require(script.Parent.FFlagBuildExperienceMonetizationProductEditing)

return game:DefineFastFlag("BuildExperienceMonetizationManageKinds", false) and (FFlagBuildExperienceMonetizationMultiKindModule and (FFlagBuildExperienceMonetizationNativeUIModule and FFlagBuildExperienceMonetizationProductEditingModule))