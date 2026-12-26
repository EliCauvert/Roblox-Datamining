-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local ReactModule = require(script:FindFirstAncestor("AppChat").Parent.React)
local Config = {
	Unknown = "Unknown",
	ConnectTab = "ConnectTab",
	ChatTab = "ChatTab",
	InExperienceDefault = "InExperienceDefault",
	InExperienceFriendsTab = "InExperienceFriendsTab"
}
local Context = ReactModule.createContext({ chatPlacement = Config.Unknown })
local Consumer = Context.Consumer

return {
	Provider = Context.Provider,
	Consumer = Consumer,
	Context = Context,
	Enum = Config,
	useChatPlacementContext = function()
		-- upvalues: ReactModule (copy), Context (copy)
		return ReactModule.useContext(Context)
	end,
	withChatPlacementContext = function(Callback)
		-- upvalues: ReactModule (copy), Consumer (copy)
		return ReactModule.createElement(Consumer, {
			render = function(p1)
				-- upvalues: Callback (copy)
				return Callback(p1)
			end
		})
	end,
	isPlacementInExperience = function(InExperienceDefault): boolean
		-- upvalues: Config (copy)
		return InExperienceDefault == Config.InExperienceFriendsTab or InExperienceDefault == Config.InExperienceDefault
	end
}