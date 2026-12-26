-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local FFlagLuaAppEdpUseHidePlayWithRewardVisibilityVariableModule = require(script.Parent.FFlagLuaAppEdpUseHidePlayWithRewardVisibilityVariable)

return require(script.Parent.FFlagEnablePlayWithRewardComponent) and (FFlagLuaAppEdpUseHidePlayWithRewardVisibilityVariableModule and game:DefineFastFlag("LuaAppExtendPlayWithRewardPeekView", false))