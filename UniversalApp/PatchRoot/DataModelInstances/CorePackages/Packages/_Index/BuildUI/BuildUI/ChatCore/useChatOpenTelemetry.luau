local HttpService = game:GetService("HttpService")
local BuildUI = script:FindFirstAncestor("BuildUI")
local ReactModule = require(BuildUI.Parent.React)
local ChatHostModule = require(BuildUI.ChatHost)
local ChatOpenTelemetry = require(BuildUI.CASDataHydration).chatOpenTelemetry

return function(p1)
	-- upvalues: ChatHostModule (copy), ReactModule (copy), HttpService (copy), ChatOpenTelemetry (copy)
	local UseChatHostResult = ChatHostModule.useChatHost()
	local IsManageLifecycle = p1.manageLifecycle ~= false
	local UseRefResult = ReactModule.useRef(nil)
	local ChatOpenId = nil
	
	if p1.chatOpenId == nil then
		if IsManageLifecycle then
			if UseRefResult.current == nil then
				UseRefResult.current = HttpService:GenerateGUID(false)
			end
			ChatOpenId = UseRefResult.current
		else
			ChatOpenId = ChatOpenTelemetry.getChatOpenIdForUniverse(p1.universeId)
		end
	else
		ChatOpenId = p1.chatOpenId
	end
	if IsManageLifecycle and ChatOpenId ~= nil then
		ChatOpenTelemetry.open(ChatOpenId, p1.universeId)
		
		if p1.universeId ~= nil then
			ChatOpenTelemetry.setUniverseId(ChatOpenId, p1.universeId)
		end
	end
	if ChatOpenId ~= nil then
		ChatOpenTelemetry.setSessionId(ChatOpenId, p1.sessionId)
	end
	ReactModule.useEffect(function()
		-- upvalues: IsManageLifecycle (copy), ChatOpenId (ref), ChatOpenTelemetry (upval)
		if IsManageLifecycle and ChatOpenId ~= nil then
			local ChatOpenId1 = ChatOpenId
			
			return function()
				-- upvalues: ChatOpenTelemetry (upval), ChatOpenId1 (copy)
				ChatOpenTelemetry.close(ChatOpenId1)
			end
		else
			return nil
		end
	end, { IsManageLifecycle, ChatOpenId })
	local UseRefResult1 = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: ChatOpenId (ref), p1 (copy), UseRefResult1 (copy), ChatHostModule (upval), UseChatHostResult (copy)
		if ChatOpenId == nil or p1.sessionId == nil or p1.sessionId == "" then return end
		local Current = UseRefResult1.current
		
		if Current == nil or Current.chatOpenId ~= ChatOpenId or Current.sessionId ~= p1.sessionId then
			UseRefResult1.current = { chatOpenId = ChatOpenId, sessionId = p1.sessionId }
			local Observer = ChatHostModule.chatTelemetry.getObserver()
			
			if Observer.onChatSessionLinked ~= nil then
				Observer.onChatSessionLinked({
					application = UseChatHostResult.application,
					universeId = p1.universeId,
					placeId = p1.placeId,
					sessionId = p1.sessionId,
					chatOpenId = ChatOpenId
				})
			end
		end
	end, {
		ChatOpenId,
		p1.sessionId,
		p1.universeId,
		p1.placeId,
		UseChatHostResult.application
	})
	
	return ChatOpenId
end