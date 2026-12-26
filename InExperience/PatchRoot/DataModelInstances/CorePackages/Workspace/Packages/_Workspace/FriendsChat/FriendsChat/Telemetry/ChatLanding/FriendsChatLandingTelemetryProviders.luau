-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local ReactModule = require(Parent.React)
local ChatLandingTelemetryLayerModule = require(Parent.AppChat.ChatLandingTelemetryLayer)
local ChatLandingTelemetryStateModule = require(Parent.AppChat.ChatLandingTelemetryState)
local UseGetAndSetRefModule = require(Parent.AppChat.useGetAndSetRef)

return function(p1)
	-- upvalues: UseGetAndSetRefModule (copy), ReactModule (copy), ChatLandingTelemetryStateModule (copy), ChatLandingTelemetryLayerModule (copy)
	local UseGetAndSetRefModuleResult, UseGetAndSetRefModuleResult2 = UseGetAndSetRefModule({})
	
	return ReactModule.createElement(ChatLandingTelemetryStateModule.Provider, {
		value = {
			get = UseGetAndSetRefModuleResult,
			set = UseGetAndSetRefModuleResult2
		}
	}, {
		Layer = ReactModule.createElement(ChatLandingTelemetryLayerModule.Provider, {
			value = ReactModule.useCallback(function()
				-- upvalues: UseGetAndSetRefModuleResult (copy)
				local UseGetAndSetRefModuleResultResult = UseGetAndSetRefModuleResult()
				
				return {
					chatLandingListCount = UseGetAndSetRefModuleResultResult.chatLandingListCount,
					pendingConversationCount = UseGetAndSetRefModuleResultResult.pendingConversationCount,
					unfilteredConversationCount = UseGetAndSetRefModuleResultResult.unfilteredConversationCount,
					searchSessionId = UseGetAndSetRefModuleResultResult.searchSessionId,
					activeFilters = UseGetAndSetRefModuleResultResult.activeFilters
				}
			end, { UseGetAndSetRefModuleResult })
		}, p1.children)
	})
end