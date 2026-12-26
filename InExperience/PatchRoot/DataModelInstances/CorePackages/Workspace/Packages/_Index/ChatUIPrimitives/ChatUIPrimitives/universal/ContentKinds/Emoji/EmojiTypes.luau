-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local TModule = require(script:FindFirstAncestor("ChatUIPrimitives").Parent.t)

return {
	isValid = TModule.interface({
		emojiId = TModule.string,
		unicode = TModule.optional(TModule.string),
		name = TModule.optional(TModule.string),
		fallbackText = TModule.optional(TModule.string)
	}),
	isValidDraft = TModule.strictInterface({ emojiId = TModule.string, unicode = TModule.string })
}