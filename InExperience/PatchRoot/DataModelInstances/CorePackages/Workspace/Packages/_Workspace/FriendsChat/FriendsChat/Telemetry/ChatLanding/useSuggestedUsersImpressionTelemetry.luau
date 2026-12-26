-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local ReactModule = require(Parent.React)
local ChatLandingTelemetryLayerModule = require(Parent.AppChat.ChatLandingTelemetryLayer)
local _ = require(Parent.AppChat.ConversationListTrailingItems)
local UseTelemetryModule = require(Parent.AppChat.useTelemetry)
local SuggestedUsersTelemetryEventsModule = require(script.Parent.SuggestedUsersTelemetryEvents)

local function countSuggestedUsersBySource(Current)
	local Config = { friendRequestCount = 0, inServerCount = 0 }
	
	if Current == nil then
		return Config
	end
	for _, Value in Current do
		if Value.kind == "suggestedUser" then
			if Value.source == "friendRequest" then
				Config.friendRequestCount += 1
			elseif Value.source == "inServer" then
				Config.inServerCount += 1
			end
		end
	end
	return Config
end

return function(Current)
	-- upvalues: UseTelemetryModule (copy), ChatLandingTelemetryLayerModule (copy), ReactModule (copy), countSuggestedUsersBySource (copy), SuggestedUsersTelemetryEventsModule (copy)
	local UseTelemetryModuleResult = UseTelemetryModule(ChatLandingTelemetryLayerModule.Context)
	local UseRefResult = ReactModule.useRef(UseTelemetryModuleResult.emit)
	UseRefResult.current = UseTelemetryModuleResult.emit
	local UseRefResult1 = ReactModule.useRef(Current)
	UseRefResult1.current = Current
	local UseRefResult2 = ReactModule.useRef(false)
	
	return ReactModule.useCallback(function()
		-- upvalues: UseRefResult2 (copy), countSuggestedUsersBySource (upval), UseRefResult1 (copy), UseRefResult (copy), SuggestedUsersTelemetryEventsModule (upval)
		if UseRefResult2.current then return end
		local CountSuggestedUsersBySourceResult = countSuggestedUsersBySource(UseRefResult1.current)
		
		if CountSuggestedUsersBySourceResult.friendRequestCount ~= 0 or CountSuggestedUsersBySourceResult.inServerCount ~= 0 then
			UseRefResult2.current = true
			UseRefResult.current(SuggestedUsersTelemetryEventsModule.SuggestedUsersRendered, CountSuggestedUsersBySourceResult)
		end
	end, {})
end