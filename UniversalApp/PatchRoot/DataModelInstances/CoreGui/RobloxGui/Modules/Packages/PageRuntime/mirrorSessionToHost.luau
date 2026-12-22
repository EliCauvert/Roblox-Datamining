local Parent = script:FindFirstAncestor("PageRuntime").Parent
local SessionsModule = require(Parent.Sessionization.Generated.Sessions)
local PageRuntime = require(Parent.Host.createLogger)("PageRuntime")
local config = {
	Games = SessionsModule.discoverPageSessionInfo,
	Home = SessionsModule.homePageSessionInfo
}

return function(p1, Callback1, p2, p3, Callback)
	-- upvalues: config (copy), PageRuntime (copy)
	local Entry = config[p2.page]
	
	if Entry == nil then
		PageRuntime.warning(`session mirror: no session node for page {p2.page}`, { page = p2.page })
		
		return
	else
		p1.effect(function(p4)
			-- upvalues: Callback (copy), Callback1 (copy), p3 (copy), p2 (copy), Entry (copy)
			local CallbackResult = if Callback then Callback(p4) else nil
			local SessionId = if Callback then if CallbackResult then CallbackResult.sessionId else "" else Callback1(p4)
			
			if SessionId == "" or SessionId == p3.sessionId then return end
			p3.sessionId = SessionId
			local config = { [p2.metadataKey] = SessionId }
			local RequestId = if CallbackResult then CallbackResult.requestId else nil
			
			if p2.requestIdKey and RequestId then
				config[p2.requestIdKey] = RequestId
			end
			Entry.set(config)
		end)
	end
end