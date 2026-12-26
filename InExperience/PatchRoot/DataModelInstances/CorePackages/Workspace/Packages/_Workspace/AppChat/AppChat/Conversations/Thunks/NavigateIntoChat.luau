-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local NavigateIntoChatModule = require(AppChat.Actions.NavigateIntoChat)
local NavigateToRouteFunction = require(Parent.NavigationRodux).Thunks.NavigateToRoute
local AppPage = require(Parent.RobloxAppEnums).AppPage
local GetFFlagEnableStandaloneAppChatModule = require(AppChat.Flags.getFFlagEnableStandaloneAppChat)
local EnumScreensModule = require(AppChat.EnumScreens)
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if FFlagSignalsNavP3Dispatch then require(Parent.RobloxAppNavigation).NavigationCommands else nil
local List = { { name = AppPage.Chat } }

return function(Params, p1)
	-- upvalues: FFlagSignalsNavP3Dispatch (copy), NavigationCommands (copy), List (copy), NavigateToRouteFunction (copy), NavigateIntoChatModule (copy), GetFFlagEnableStandaloneAppChatModule (copy), EnumScreensModule (copy)
	return function(p2)
		-- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), List (upval), p1 (copy), NavigateToRouteFunction (upval), NavigateIntoChatModule (upval), GetFFlagEnableStandaloneAppChatModule (upval), EnumScreensModule (upval), Params (copy)
		if FFlagSignalsNavP3Dispatch then
			NavigationCommands.to(NavigationCommands.fromLegacyPage(List[#List]), p1)
		else
			p2:dispatch(NavigateToRouteFunction(List, p1))
		end
		p2:dispatch(NavigateIntoChatModule({
			screen = if GetFFlagEnableStandaloneAppChatModule() then EnumScreensModule.ChatConversation else EnumScreensModule.RoactChat,
			params = Params
		}))
	end
end