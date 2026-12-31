local CorePackages = game:GetService("CorePackages")
local Url = require(CorePackages.Workspace.Packages.Http).Url
local FFlagAXGetOutfitNameV4 = require(CorePackages.Workspace.Packages.AvatarExperienceFlags).FFlagAXGetOutfitNameV4
local Callback = require(game:GetService("CoreGui"):WaitForChild("RobloxGui").Modules.Common.httpRequest)((game:GetService("HttpRbxApiService")))

return function(p1)
	-- upvalues: Url (copy), FFlagAXGetOutfitNameV4 (copy), Callback (copy)
	return Callback(if FFlagAXGetOutfitNameV4 then `{Url.AVATAR_URL}v4/outfits/{p1}/details` else string.format("%s/v3/outfits/%s/details", Url.AVATAR_URL, (tostring(p1))), "GET"):andThen(function(Result)
		-- upvalues: FFlagAXGetOutfitNameV4 (upval)
		return if FFlagAXGetOutfitNameV4 then Result.responseBody.outfitModel.name else Result.responseBody.name
	end)
end