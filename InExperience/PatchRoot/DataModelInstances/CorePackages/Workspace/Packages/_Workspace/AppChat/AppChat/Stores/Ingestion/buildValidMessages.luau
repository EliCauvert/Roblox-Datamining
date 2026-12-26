-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("AppChat").Parent
local CryoModule = require(Parent.Cryo)
local _ = require(Parent.AppChatNetworking)
local BuildConversationMessageFromApiModule = require(script.Parent.buildConversationMessageFromApi)

return function(p1, p2)
	-- upvalues: CryoModule (copy), BuildConversationMessageFromApiModule (copy)
	return CryoModule.List.filterMap(p2, function(p3)
		-- upvalues: BuildConversationMessageFromApiModule (upval), p1 (copy)
		if p3 and p3.id then
			return BuildConversationMessageFromApiModule(p3, p1)
		else
			return nil
		end
	end)
end