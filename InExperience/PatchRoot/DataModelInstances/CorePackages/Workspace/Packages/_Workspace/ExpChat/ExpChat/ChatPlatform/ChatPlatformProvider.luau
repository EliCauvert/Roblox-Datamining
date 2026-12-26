-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local RoactUtilsModule = require(Parent.RoactUtils)
local SharedFlagsModule = require(Parent.SharedFlags)
local ChatUIPrimitivesModule = require(Parent.ChatUIPrimitives)
local ConfigModule = require(ExpChat.Config)
local ClientSettingsModule = require(ExpChat.ClientSettings)
local ClientSettingsUtilityModule = require(ExpChat.ClientSettings.ClientSettingsUtility)
local GetChatConfigurationStoreModule = require(ExpChat.Stores.GetChatConfigurationStore)
local GetTransparencyStoreModule = require(ExpChat.Stores.GetTransparencyStore)
local GetChatLayoutStoreModule = require(ExpChat.Stores.GetChatLayoutStore)
local Provider = require(Parent.ExpChatIntegration.ChatPlatformContext).Provider
local UsePropSignalFunction = ChatUIPrimitivesModule.Hooks.usePropSignal
local UseSelectorFunction = RoactUtilsModule.Hooks.RoactRodux.useSelector
local FFlagExpChatUseChatConfigStore = SharedFlagsModule.FFlagExpChatUseChatConfigStore
local FFlagFriendsChatSuggestedUsersXSmallRows = SharedFlagsModule.FFlagFriendsChatSuggestedUsersXSmallRows
local ChatWindowInfo = {
	ChatWindowBackgroundColor3 = ConfigModule.ChatWindowBackgroundColor3,
	ChatWindowBackgroundTransparency = ConfigModule.ChatWindowBackgroundTransparency,
	ChatWindowMaxWidth = ConfigModule.ChatWindowMaxWidth,
	ChatWindowMaxHeight = ConfigModule.ChatWindowMaxHeight
}

local function makeInterpolators(UseContextResult)
	-- upvalues: ClientSettingsUtilityModule (copy)
	return {
		getBackgroundColor = function(p1)
			-- upvalues: ClientSettingsUtilityModule (upval), UseContextResult (copy)
			return ClientSettingsUtilityModule.getBackgroundColor(p1, UseContextResult)
		end,
		getBackgroundTransparency = function(p1)
			-- upvalues: ClientSettingsUtilityModule (upval), UseContextResult (copy)
			return ClientSettingsUtilityModule.getBackgroundTransparency(p1, UseContextResult)
		end
	}
end

return function(p1)
	-- upvalues: ReactModule (copy), ClientSettingsModule (copy), FFlagExpChatUseChatConfigStore (copy), SignalsReactModule (copy), GetChatConfigurationStoreModule (copy), UseSelectorFunction (copy), makeInterpolators (copy), UsePropSignalFunction (copy), FFlagFriendsChatSuggestedUsersXSmallRows (copy), GetChatLayoutStoreModule (copy), ChatWindowInfo (copy), GetTransparencyStoreModule (copy), Provider (copy)
	local UseContextResult = ReactModule.useContext(ClientSettingsModule)
	local UseSignalStateResult = if FFlagExpChatUseChatConfigStore then SignalsReactModule.useSignalState(GetChatConfigurationStoreModule(false).getChatInputBarSettings) else UseSelectorFunction(function(p2)
		return p2.ChatLayout.ChatInputBarSettings
	end)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: makeInterpolators (upval), UseContextResult (copy)
		return (makeInterpolators(UseContextResult))
	end, { UseContextResult })
	local UsePropSignalResult = UsePropSignalFunction(UseSignalStateResult)
	local UsePropSignalResult1 = UsePropSignalFunction(UseMemoResult)
	
	return ReactModule.createElement(Provider, {
		value = ReactModule.useMemo(function()
			-- upvalues: FFlagFriendsChatSuggestedUsersXSmallRows (upval), GetChatLayoutStoreModule (upval), UsePropSignalResult (copy), ChatWindowInfo (upval), UsePropSignalResult1 (copy), GetTransparencyStoreModule (upval)
			return {
				getChatWindowWidth = if FFlagFriendsChatSuggestedUsersXSmallRows then GetChatLayoutStoreModule(false).getChatWindowWidth else nil,
				getChatInputBarSettings = UsePropSignalResult,
				chatWindowSettings = ChatWindowInfo,
				getInterpolators = UsePropSignalResult1,
				getTransparencyStore = GetTransparencyStoreModule
			}
		end, { UsePropSignalResult, UsePropSignalResult1 })
	}, p1.children)
end