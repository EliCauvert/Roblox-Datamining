-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script.Parent.Parent
local ApiUrlModule = require(Parent.API_URL)
local _ = require(Parent.Types.networkRequestsTypes)
game:DefineFastString("ContactImporterFindFriendsUrl", "contacts")
local ContactImporterFindFriendsUrlFastString = game:GetFastString("ContactImporterFindFriendsUrl")

return function(p1)
	-- upvalues: ApiUrlModule (copy), ContactImporterFindFriendsUrlFastString (copy)
	return p1.roduxNetworking.GET({ Name = "FindContactFriends" }, function(Callback)
		-- upvalues: ApiUrlModule (upval), ContactImporterFindFriendsUrlFastString (upval)
		return Callback(ApiUrlModule):path("contacts-api"):path("v1"):path(ContactImporterFindFriendsUrlFastString)
	end)
end