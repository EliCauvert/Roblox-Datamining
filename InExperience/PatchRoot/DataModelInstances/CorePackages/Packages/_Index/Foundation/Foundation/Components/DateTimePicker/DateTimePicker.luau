-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local DateTimePickerBetaModule = require(script.Parent.DateTimePickerBeta)
local _ = require(script.Parent.DateTimePickerProps)
local DateTimePickerVariantModule = require(Foundation.Enums.DateTimePickerVariant)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local Data = {
	testId = "--foundation-date-time-picker",
	variant = DateTimePickerVariantModule.Single
}

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), DateTimePickerBetaModule (copy), WithDefaultsModule (copy), Data (copy)
	return ReactModule.createElement(DateTimePickerBetaModule, WithDefaultsModule(p1, Data))
end)