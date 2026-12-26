-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local Config = { readOnly = "Feature.Moments.Label.CommentsReadOnly" }

return function()
	-- upvalues: UseLocalizationFunction (copy), Config (copy), ReactModule (copy), FoundationModule (copy)
	return ReactModule.createElement(FoundationModule.Text, {
		tag = "auto-xy text-body-small content-muted",
		testId = "moments-comments-read-only",
		Text = UseLocalizationFunction(Config).readOnly
	})
end