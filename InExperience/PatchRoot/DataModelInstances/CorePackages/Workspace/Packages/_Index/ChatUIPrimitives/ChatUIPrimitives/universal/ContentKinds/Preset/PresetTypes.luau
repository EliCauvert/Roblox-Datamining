-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local TModule = require(script:FindFirstAncestor("ChatUIPrimitives").Parent.t)

return {
	isValid = TModule.interface({
		fallbackText = TModule.string,
		presetId = TModule.string,
		presetVersion = TModule.optional(TModule.string),
		displayText = TModule.string
	}),
	isValidDraft = TModule.strictInterface({ presetId = TModule.string, displayText = TModule.string })
}