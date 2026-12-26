-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script.Parent.Parent.Parent.Parent
local EnumerateModule = require(Parent.Parent.enumerate)

return require(Parent.Utility.strict)({
	ItemIconType = EnumerateModule("ItemIconType", { "AnimationBundle", "Bundle", "DynamicHead" }),
	Restriction = EnumerateModule("Restriction", { "Limited", "LimitedUnique", "Collectible" }),
	StatusStyle = EnumerateModule("StatusStyle", { "Alert", "Info", "PendingIcon", "AlertIcon" })
}, script.Name)