-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script.Parent
local SignalsReactModule = require(Parent.Parent.SignalsReact)
local GetThemeBackgroundStoreModule = require(Parent.Stores.GetThemeBackgroundStore)
local _ = require(Parent.ThemeBackgroundTypes)

return function()
	-- upvalues: SignalsReactModule (copy), GetThemeBackgroundStoreModule (copy)
	return SignalsReactModule.useSignalState(GetThemeBackgroundStoreModule(false).getThemeBackground)
end