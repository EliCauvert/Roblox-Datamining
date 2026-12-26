-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script.Parent.Parent.Parent
local _ = require(Parent.Core.Style.Validator.validateFontInfo)
local _ = require(Parent.App.Style.StyleTypes)

return function(Label)
	return Label.FontFace or Label.Font
end