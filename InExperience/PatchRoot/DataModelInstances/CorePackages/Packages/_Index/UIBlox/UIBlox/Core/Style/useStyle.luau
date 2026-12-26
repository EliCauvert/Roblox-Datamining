-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent.Parent
local Parent2 = Parent1.Parent
local _ = require(Parent1.App.Style.StyleTypes)
local StyleContextModule = require(Parent.StyleContext)
local ReactModule = require(Parent2.React)

return function()
	-- upvalues: ReactModule (copy), StyleContextModule (copy)
	return ReactModule.useContext(StyleContextModule).style
end