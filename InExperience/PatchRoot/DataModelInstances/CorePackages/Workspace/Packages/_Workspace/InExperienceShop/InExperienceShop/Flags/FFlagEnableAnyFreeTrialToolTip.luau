-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local FFlagEnableActiveFreeTrialTooltipModule = require(script.Parent.FFlagEnableActiveFreeTrialTooltip)
local FFlagEnableRedeemedFreeTrialTooltipModule = require(script.Parent.FFlagEnableRedeemedFreeTrialTooltip)

return require(script.Parent.FFlagEnableFreeTrialTooltip) or (FFlagEnableActiveFreeTrialTooltipModule or FFlagEnableRedeemedFreeTrialTooltipModule)