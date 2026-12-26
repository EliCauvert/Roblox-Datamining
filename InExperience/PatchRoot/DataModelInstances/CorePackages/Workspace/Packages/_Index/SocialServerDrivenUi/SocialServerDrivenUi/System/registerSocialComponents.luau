-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local SocialServerDrivenUi = script:FindFirstAncestor("SocialServerDrivenUi")
local Parent = SocialServerDrivenUi.Parent
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local GetSduiComponentRegistryFunction = SduiCoreSystemModule.getSduiComponentRegistry
local SduiComponentType = SduiCoreSystemModule.SduiComponentType
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagSduiRequestFriendshipAction = SharedFlagsModule.FFlagSduiRequestFriendshipAction
local FFlagLuaAppSduiHomeFriendCarousel = SharedFlagsModule.FFlagLuaAppSduiHomeFriendCarousel
local FFlagLuaAppSduiHomePageSupport = SharedFlagsModule.FFlagLuaAppSduiHomePageSupport
local FFlagSduiUserSearchTile = SharedFlagsModule.FFlagSduiUserSearchTile
local FFlagSduiFriendsOwnedChipModule = require(SocialServerDrivenUi.Flags.FFlagSduiFriendsOwnedChip)

return function()
	-- upvalues: SduiComponentType (copy), FFlagLuaAppSduiHomeFriendCarousel (copy), SocialServerDrivenUi (copy), FFlagLuaAppSduiHomePageSupport (copy), FFlagSduiRequestFriendshipAction (copy), FFlagSduiUserSearchTile (copy), FFlagSduiFriendsOwnedChipModule (copy), GetSduiComponentRegistryFunction (copy)
	GetSduiComponentRegistryFunction().registerComponentDefinitions({
		[SduiComponentType.FriendCarousel] = if FFlagLuaAppSduiHomeFriendCarousel then {
			getLazyComponent = function()
				-- upvalues: SocialServerDrivenUi (upval)
				return require(SocialServerDrivenUi.Components.SduiFriendCarousel)
			end
		} else nil,
		[SduiComponentType.PymkCarousel] = if FFlagLuaAppSduiHomePageSupport then {
			getLazyComponent = function()
				-- upvalues: SocialServerDrivenUi (upval)
				return require(SocialServerDrivenUi.Components.SduiPymkCarousel)
			end
		} else nil,
		[SduiComponentType.FriendRequestButton] = if FFlagSduiRequestFriendshipAction then {
			getLazyComponent = function()
				-- upvalues: SocialServerDrivenUi (upval)
				return require(SocialServerDrivenUi.Components.SduiFriendRequestButton)
			end
		} else nil,
		[SduiComponentType.UserSearchTile] = if FFlagSduiUserSearchTile then {
			getLazyComponent = function()
				-- upvalues: SocialServerDrivenUi (upval)
				return require(SocialServerDrivenUi.Components.SduiUserSearchTile)
			end
		} else nil,
		[SduiComponentType.FriendsOwnedChip] = if FFlagSduiFriendsOwnedChipModule then {
			getLazyComponent = function()
				-- upvalues: SocialServerDrivenUi (upval)
				return require(SocialServerDrivenUi.Components.SduiFriendsOwnedChip)
			end
		} else nil
	})
end