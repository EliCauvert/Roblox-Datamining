local Parent = script.Parent
local FFlagMigrateSduiSkeleton = require(Parent.SharedFlags).FFlagMigrateSduiSkeleton

return {
	registerFoundationComponents = require(script.System.registerFoundationComponents),
	SduiButton = if require(Parent.SharedFlags).FFlagMigrateSduiButton then nil else require(script.Components.SduiButton),
	SduiChip = require(script.Components.SduiChip),
	SduiIcon = require(script.Components.SduiIcon),
	SduiSkeleton = if FFlagMigrateSduiSkeleton then nil else require(script.Components.SduiSkeleton),
	["jest.config"] = script["jest.config"]
}