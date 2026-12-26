-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("GenericAbuseReporting").Parent
local ReactModule = require(Parent.React)
local LocalizationKeysContextModule = require(script.Parent.LocalizationKeysContext)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization

return function()
	-- upvalues: ReactModule (copy), LocalizationKeysContextModule (copy), UseLocalizationFunction (copy)
	return (UseLocalizationFunction((ReactModule.useContext(LocalizationKeysContextModule))))
end