-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local UrlModule = require(script.Parent.Parent.Network.Url)

return function(p1): string
	-- upvalues: UrlModule (copy)
	return `{UrlModule.DOMAIN}games/{p1}`
end