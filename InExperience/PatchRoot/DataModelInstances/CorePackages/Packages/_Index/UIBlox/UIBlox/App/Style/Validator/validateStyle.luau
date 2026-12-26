-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script.Parent
local TModule = require(Parent.Parent.Parent.Parent.Parent.t)

return (TModule.strictInterface({
	Theme = TModule.optional((require(Parent.validateTheme))),
	Font = TModule.optional((require(Parent.validateFont))),
	Tokens = TModule.optional(TModule.any),
	Settings = TModule.optional((require(Parent.validateSettings)))
}))