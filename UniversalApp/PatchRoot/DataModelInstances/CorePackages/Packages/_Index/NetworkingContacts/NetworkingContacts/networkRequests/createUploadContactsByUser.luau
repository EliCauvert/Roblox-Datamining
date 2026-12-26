-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script.Parent.Parent
local ApiUrlModule = require(Parent.API_URL)
local _ = require(Parent.Types.networkRequestsTypes)
game:DefineFastString("ContactImporterUploadUrl", "contacts")
local ContactImporterUploadUrlFastString = game:GetFastString("ContactImporterUploadUrl")

return function(p1)
	-- upvalues: ApiUrlModule (copy), ContactImporterUploadUrlFastString (copy)
	return p1.roduxNetworking.POST({ Name = "UploadContactsByUser" }, function(Callback, p2)
		-- upvalues: ApiUrlModule (upval), ContactImporterUploadUrlFastString (upval)
		return Callback(ApiUrlModule):path("contacts-api"):path("v1"):path(ContactImporterUploadUrlFastString):body({ countryCode = p2.countryCode, contacts = p2.contacts })
	end)
end