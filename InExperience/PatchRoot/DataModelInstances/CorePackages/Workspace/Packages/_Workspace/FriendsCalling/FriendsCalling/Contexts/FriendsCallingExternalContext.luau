-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReactModule = require(script:FindFirstAncestor("FriendsCalling").Parent.React)
local Context = ReactModule.createContext({
	onOpenChat = nil,
	tryMuteExperienceVoice = function() end
})

return {
	Context = Context,
	useFriendsCallingExternal = function()
		-- upvalues: ReactModule (copy), Context (copy)
		return ReactModule.useContext(Context)
	end
}