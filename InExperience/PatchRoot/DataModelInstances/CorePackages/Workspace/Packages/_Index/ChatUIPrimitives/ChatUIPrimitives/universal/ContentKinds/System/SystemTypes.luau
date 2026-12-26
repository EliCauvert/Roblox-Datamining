-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local TModule = require(script:FindFirstAncestor("ChatUIPrimitives").Parent.t)

return {
	isValid = TModule.strictInterface({
		text = TModule.string,
		iconName = TModule.optional(TModule.string),
		richText = TModule.optional(TModule.boolean)
	})
}