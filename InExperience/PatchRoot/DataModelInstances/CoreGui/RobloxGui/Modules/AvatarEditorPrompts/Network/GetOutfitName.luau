-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local HttpRequestModule = require(game:GetService("CoreGui"):WaitForChild("RobloxGui").Modules.Common.httpRequest)
local Url = require(game:GetService("CorePackages").Workspace.Packages.Http).Url
local Callback = HttpRequestModule((game:GetService("HttpRbxApiService")))

return function(p1)
	-- upvalues: Url (copy), Callback (copy)
	return Callback(string.format("%s/v3/outfits/%s/details", Url.AVATAR_URL, (tostring(p1))), "GET"):andThen(function(Result)
		return Result.responseBody.name
	end)
end