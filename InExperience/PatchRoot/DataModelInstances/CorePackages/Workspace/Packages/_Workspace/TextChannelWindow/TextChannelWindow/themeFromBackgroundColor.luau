-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local FoundationModule = require(script.Parent.Parent.Foundation)

return function(p1)
	-- upvalues: FoundationModule (copy)
	return if 0.299 * p1.R + 0.587 * p1.G + 0.114 * p1.B >= 0.5 then FoundationModule.Enums.ColorMode.Light else FoundationModule.Enums.ColorMode.Dark
end