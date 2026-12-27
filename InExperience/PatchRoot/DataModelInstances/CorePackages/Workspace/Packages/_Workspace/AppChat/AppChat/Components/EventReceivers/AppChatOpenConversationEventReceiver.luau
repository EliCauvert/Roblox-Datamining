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