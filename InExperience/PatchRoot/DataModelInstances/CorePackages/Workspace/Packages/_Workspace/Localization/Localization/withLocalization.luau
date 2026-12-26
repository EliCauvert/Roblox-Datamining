-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("Localization").Parent
local ReactModule = require(Parent.React)
local ArgCheckModule = require(Parent.ArgCheck)
local LocalizationConsumerModule = require(script.Parent.LocalizationConsumer)

return function(StringsToBeLocalized)
	-- upvalues: ArgCheckModule (copy), ReactModule (copy), LocalizationConsumerModule (copy)
	ArgCheckModule.isType(StringsToBeLocalized, "table", "stringsToBeLocalized passed to withLocalization()")
	
	return function(Render)
		-- upvalues: ArgCheckModule (upval), ReactModule (upval), LocalizationConsumerModule (upval), StringsToBeLocalized (copy)
		ArgCheckModule.isType(Render, "function", "render passed to withLocalization()")
		
		return ReactModule.createElement(LocalizationConsumerModule, {
			render = Render,
			stringsToBeLocalized = StringsToBeLocalized
		})
	end
end