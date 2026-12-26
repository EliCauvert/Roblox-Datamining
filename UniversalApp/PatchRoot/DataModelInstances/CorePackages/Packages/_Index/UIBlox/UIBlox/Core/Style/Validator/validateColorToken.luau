-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script.Parent
local TModule = require(Parent.Parent.Parent.Parent.Parent.t)
local ValidateBindingModule = require(Parent.validateBinding)

return TModule.strictInterface({
	Color3 = TModule.Color3,
	Transparency = TModule.union(TModule.numberConstrained(0, 1), ValidateBindingModule)
})