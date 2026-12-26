-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local CryoModule = require(Parent.Cryo)
local EnumMessageTypesModule = require(AppChat.Components.ChatConversation.EnumMessageTypes)
local ArgCheckModule = require(Parent.ArgCheck)

return function(p1, p2)
	-- upvalues: ArgCheckModule (copy), CryoModule (copy), EnumMessageTypesModule (copy)
	ArgCheckModule.isType(p1, "table", "formatMessages.messages")
	ArgCheckModule.isType(p2, "table", "formatMessages.messageData")
	
	return CryoModule.List.map(p1, function(p3)
		-- upvalues: CryoModule (upval), p2 (copy), EnumMessageTypesModule (upval)
		if p3.placeId or p3.shareLink then
			return CryoModule.Dictionary.join(p2, p3, {
				messageType = EnumMessageTypesModule.Link,
				content = CryoModule.None
			})
		else
			return CryoModule.Dictionary.join(p2, p3)
		end
	end)
end