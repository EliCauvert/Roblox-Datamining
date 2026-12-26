-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script.Parent

return (require(game:GetService("CorePackages").Packages.Rodux).combineReducers({
	displayOptions = require(Parent.DisplayOptions),
	emotesPage = require(Parent.EmotesPage),
	emotesWheel = require(Parent.EmotesWheel),
	layout = require(Parent.Layout),
	locale = require(Parent.Locale)
}))