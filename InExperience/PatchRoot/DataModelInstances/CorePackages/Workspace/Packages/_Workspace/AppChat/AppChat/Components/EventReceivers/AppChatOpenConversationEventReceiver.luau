-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("AppChat").Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.SocialCommon)
local OpenConversationRequestSignalModule = require(script.Parent.openConversationRequestSignal)

return function(p1)
	-- upvalues: ReactModule (copy), OpenConversationRequestSignalModule (copy)
	ReactModule.useEffect(function()
		-- upvalues: OpenConversationRequestSignalModule (upval), p1 (copy)
		local Connection = OpenConversationRequestSignalModule:connect(p1.navigateToChat)
		
		return function()
			-- upvalues: Connection (copy)
			Connection:disconnect()
		end
	end, { p1.navigateToChat })
	
	return nil
end