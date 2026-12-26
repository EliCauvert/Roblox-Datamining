-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local TModule = require(script.Parent.Parent.Parent.Parent.Parent.t)

return TModule.strictInterface({
	Font = TModule.union(TModule.EnumItem, (require(script.Parent.validateFontFace))),
	FontSize = TModule.numberMinExclusive(0),
	LineHeight = TModule.numberMinExclusive(0),
	LetterSpacing = TModule.number
})