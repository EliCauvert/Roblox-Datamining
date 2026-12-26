-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script.Parent.Parent
local FoundationModule = require(Parent.Parent.Foundation)
local Flags = FoundationModule.Utility.Flags
local StatusIndicatorVariant = FoundationModule.Enums.StatusIndicatorVariant
local BadgeVariantModule = require(Parent.App.Indicator.Enum.BadgeVariant)

return function(Alert)
	-- upvalues: Flags (copy), BadgeVariantModule (copy), StatusIndicatorVariant (copy)
	return if Flags.FoundationStatusIndicatorVariantExperiment then if Alert == BadgeVariantModule.Alert then StatusIndicatorVariant.Alert else StatusIndicatorVariant.Contrast_Experiment else StatusIndicatorVariant.Emphasis
end