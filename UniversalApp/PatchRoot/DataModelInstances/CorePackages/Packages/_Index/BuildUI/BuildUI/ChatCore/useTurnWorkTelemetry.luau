local BuildUI = script:FindFirstAncestor("BuildUI")
local ReactModule = require(BuildUI.Parent.React)
local CASDataHydrationModule = require(BuildUI.CASDataHydration)
local ChatHostModule = require(BuildUI.ChatHost)
local CreateTurnWorkTelemetryModule = require(script.Parent.createTurnWorkTelemetry)
local ChatOpenTelemetry = CASDataHydrationModule.chatOpenTelemetry

return function(p1, p2, Current, p3)
	-- upvalues: ChatHostModule (copy), ReactModule (copy), ChatOpenTelemetry (copy), CreateTurnWorkTelemetryModule (copy)
	local UseChatHostResult = ChatHostModule.useChatHost()
	local UseRefResult = ReactModule.useRef(Current)
	UseRefResult.current = Current
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: ChatOpenTelemetry (upval), UseRefResult (copy), CreateTurnWorkTelemetryModule (upval), ChatHostModule (upval), UseChatHostResult (copy)
		local ChatOpenIdForUniverse = ChatOpenTelemetry.getChatOpenIdForUniverse(UseRefResult.current.universeId)
		
		return CreateTurnWorkTelemetryModule(ChatHostModule.chatTelemetry.getObserver(), function()
			-- upvalues: UseRefResult (upval), ChatOpenIdForUniverse (copy), UseChatHostResult (upval)
			local Current = UseRefResult.current
			local ChatOpenId = Current.chatOpenId or ChatOpenIdForUniverse
			local Application = Current.application or UseChatHostResult.application
			
			if Current.chatOpenId == ChatOpenId and Current.application == Application then
				return Current
			else
				local Copy = table.clone(Current)
				Copy.chatOpenId = ChatOpenId
				Copy.application = Application
				
				return Copy
			end
		end)
	end, { UseChatHostResult.application })
	ReactModule.useEffect(function()
		-- upvalues: p2 (copy), UseMemoResult (copy)
		if p2 then
			UseMemoResult.start()
		end
		return nil
	end, { UseMemoResult, p2 })
	ReactModule.useLayoutEffect(function()
		-- upvalues: p1 (copy), UseMemoResult (copy)
		if p1 then
			UseMemoResult.markTurnDone()
		end
		return nil
	end, { UseMemoResult, p1 })
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseMemoResult (copy), p3 (copy)
		if p1 then
			UseMemoResult.finish(p3 or "completed")
		end
		return nil
	end, { UseMemoResult, p1, p3 })
	ReactModule.useEffect(function()
		-- upvalues: UseMemoResult (copy)
		return function()
			-- upvalues: UseMemoResult (upval)
			UseMemoResult.finish("left")
		end
	end, { UseMemoResult })
	
	return UseMemoResult
end