-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script.Parent.Parent.Parent.Parent.Parent
local EnablePreferredTextSizeSetting = require(Parent.UIBlox.Core.Utility.GetEngineFeatureSafe)("EnablePreferredTextSizeSetting")
local TModule = require(Parent.t)

return (TModule.strictInterface({
	PreferredTransparency = TModule.optional(TModule.number),
	ReducedMotion = TModule.optional(TModule.boolean),
	PreferredTextSize = if EnablePreferredTextSizeSetting then TModule.optional(TModule.enum(Enum.PreferredTextSize)) else nil,
	Scale = TModule.optional(TModule.number)
}))