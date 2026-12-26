-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script.Parent
local FFlagMigrateSduiButton = require(Parent.SharedFlags).FFlagMigrateSduiButton
local FFlagMigrateSduiSkeleton = require(Parent.SharedFlags).FFlagMigrateSduiSkeleton

return {
	registerFoundationComponents = require(script.System.registerFoundationComponents),
	SduiButton = if FFlagMigrateSduiButton then nil else require(script.Components.SduiButton),
	SduiChip = require(script.Components.SduiChip),
	SduiIcon = require(script.Components.SduiIcon),
	SduiSkeleton = if FFlagMigrateSduiSkeleton then nil else require(script.Components.SduiSkeleton),
	["jest.config"] = script["jest.config"]
}