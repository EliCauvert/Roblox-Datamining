-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Url = require(script.Parent.Parent.Http).Url

return function(Callback, p1)
	-- upvalues: Url (copy)
	return Callback(`{Url.APIS_URL}enhanced-video-experience-service/v1/serve-enhanced-video?universeId={p1}`, "GET")
end