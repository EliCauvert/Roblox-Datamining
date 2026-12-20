local Parent = script:FindFirstAncestor("SduiPage").Parent
local CreateFunction = require(Parent.PageRuntime.LoadTimer).create
local GetSduiLoadTimerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLoadTimer
local GetSduiRouteInfoModule = require(script.Parent.getSduiRouteInfo)

local function present(Callback)
	local function _(p1)
		-- upvalues: Callback (copy)
		return function()
			-- upvalues: Callback (upval), p1 (copy)
			local CallbackResult = Callback()
			
			if CallbackResult then
				CallbackResult.mark(p1)
			end
		end
	end
	
	local _ = function(p1)
		-- upvalues: Callback (copy)
		return function()
			-- upvalues: Callback (upval), p1 (copy)
			local CallbackResult = Callback()
			
			if CallbackResult then
				CallbackResult.mark(p1)
				CallbackResult.finish()
			end
		end
	end
	
	local _ = function(p1)
		-- upvalues: Callback (copy)
		return function(p2)
			-- upvalues: Callback (upval), p1 (copy)
			local CallbackResult = Callback()
			
			if CallbackResult then
				CallbackResult.set(p1, p2)
			end
		end
	end
	
	local v1 = "UiRequestQueued"
	
	local function LogUiRequestQueued()
		-- upvalues: Callback (copy), v1 (copy)
		local CallbackResult = Callback()
		
		if CallbackResult then
			CallbackResult.mark(v1)
		end
	end
	
	local v2 = "UiRequestSent"
	
	local function LogUiRequestSent()
		-- upvalues: Callback (copy), v2 (copy)
		local CallbackResult = Callback()
		
		if CallbackResult then
			CallbackResult.mark(v2)
		end
	end
	
	local v3 = "UiResponseReceived"
	
	local function LogUiResponseReceived()
		-- upvalues: Callback (copy), v3 (copy)
		local CallbackResult = Callback()
		
		if CallbackResult then
			CallbackResult.mark(v3)
		end
	end
	
	local v4 = "ResponseDecodeBegin"
	
	local function LogResponseDecodeBegin()
		-- upvalues: Callback (copy), v4 (copy)
		local CallbackResult = Callback()
		
		if CallbackResult then
			CallbackResult.mark(v4)
		end
	end
	
	local v5 = "ResponseDecodeEnd"
	
	local function LogResponseDecodeEnd()
		-- upvalues: Callback (copy), v5 (copy)
		local CallbackResult = Callback()
		
		if CallbackResult then
			CallbackResult.mark(v5)
		end
	end
	
	local v6 = "ResponseDataUpdateEnd"
	
	local function LogResponseDataUpdateEnd()
		-- upvalues: Callback (copy), v6 (copy)
		local CallbackResult = Callback()
		
		if CallbackResult then
			CallbackResult.mark(v6)
		end
	end
	
	local v7 = "SduiTreeBuildBegin"
	
	local function LogSduiTreeBuildBegin()
		-- upvalues: Callback (copy), v7 (copy)
		local CallbackResult = Callback()
		
		if CallbackResult then
			CallbackResult.mark(v7)
		end
	end
	
	local v8 = "SduiTreeBuildEnd"
	
	local function LogSduiTreeBuildEnd()
		-- upvalues: Callback (copy), v8 (copy)
		local CallbackResult = Callback()
		
		if CallbackResult then
			CallbackResult.mark(v8)
		end
	end
	
	local v9 = "SduiClientHintsBegin"
	
	local function LogSduiClientHintsBegin()
		-- upvalues: Callback (copy), v9 (copy)
		local CallbackResult = Callback()
		
		if CallbackResult then
			CallbackResult.mark(v9)
		end
	end
	
	local v10 = "SduiClientHintsEnd"
	
	local function LogSduiClientHintsEnd()
		-- upvalues: Callback (copy), v10 (copy)
		local CallbackResult = Callback()
		
		if CallbackResult then
			CallbackResult.mark(v10)
		end
	end
	
	local v11 = "SduiComponentMounted"
	
	local function LogComponentMounted()
		-- upvalues: Callback (copy), v11 (copy)
		local CallbackResult = Callback()
		
		if CallbackResult then
			CallbackResult.mark(v11)
		end
	end
	
	local v12 = "SduiComponentReady"
	
	local function LogComponentReady()
		-- upvalues: Callback (copy), v12 (copy)
		local CallbackResult = Callback()
		
		if CallbackResult then
			CallbackResult.mark(v12)
			CallbackResult.finish()
		end
	end
	
	local v13 = "RefreshComplete"
	
	local function LogRefreshComplete()
		-- upvalues: Callback (copy), v13 (copy)
		local CallbackResult = Callback()
		
		if CallbackResult then
			CallbackResult.mark(v13)
			CallbackResult.finish()
		end
	end
	
	local v14 = "requestStatus"
	
	return {
		start = function(p1)
			-- upvalues: Callback (copy)
			local CallbackResult = Callback()
			
			if CallbackResult then
				CallbackResult.start(p1)
			end
		end,
		finish = function()
			-- upvalues: Callback (copy)
			local CallbackResult = Callback()
			
			if CallbackResult then
				CallbackResult.finish()
			end
		end,
		logUiRequestQueued = LogUiRequestQueued,
		logUiRequestSent = LogUiRequestSent,
		logUiResponseReceived = LogUiResponseReceived,
		logUiStreamChunkReceived = function()
			-- upvalues: Callback (copy)
			local CallbackResult = Callback()
			
			if CallbackResult and CallbackResult.markedAt("UiStreamChunkReceived") == nil then
				CallbackResult.mark("UiStreamChunkReceived")
			end
		end,
		logResponseDecodeBegin = LogResponseDecodeBegin,
		logResponseDecodeEnd = LogResponseDecodeEnd,
		logResponseDataUpdateBegin = function()
			-- upvalues: Callback (copy)
			local CallbackResult = Callback()
			
			if CallbackResult and CallbackResult.markedAt("ResponseDataUpdateBegin") == nil then
				CallbackResult.mark("ResponseDataUpdateBegin")
			end
		end,
		logResponseDataUpdateEnd = LogResponseDataUpdateEnd,
		logSduiTreeBuildBegin = LogSduiTreeBuildBegin,
		logSduiTreeBuildEnd = LogSduiTreeBuildEnd,
		logSduiClientHintsBegin = LogSduiClientHintsBegin,
		logSduiClientHintsEnd = LogSduiClientHintsEnd,
		logComponentMounted = LogComponentMounted,
		logComponentReady = LogComponentReady,
		logRefreshComplete = LogRefreshComplete,
		updateRequestStatus = function(p1)
			-- upvalues: Callback (copy), v14 (copy)
			local CallbackResult = Callback()
			
			if CallbackResult then
				CallbackResult.set(v14, p1)
			end
		end
	}
end

return {
	present = present,
	wrap = function(Timer)
		-- upvalues: present (copy)
		local Copy = table.clone((present(function()
			-- upvalues: Timer (copy)
			return Timer
		end)))
		Copy.timer = Timer
		
		return Copy
	end,
	sink = function(p1, p2)
		-- upvalues: GetSduiLoadTimerFunction (copy)
		return {
			done = function(p3)
				-- upvalues: GetSduiLoadTimerFunction (upval), p1 (copy), p2 (copy)
				if p3.finished then
					GetSduiLoadTimerFunction().report(p1, p2, p3)
				end
			end
		}
	end,
	create = function(p1, p2)
		-- upvalues: CreateFunction (copy), GetSduiRouteInfoModule (copy), GetSduiLoadTimerFunction (copy), present (copy)
		local CreateResult = CreateFunction()
		local SduiRouteInfoModule = GetSduiRouteInfoModule(p2)
		
		if SduiRouteInfoModule ~= nil and SduiRouteInfoModule.entry ~= nil then
			local Name = SduiRouteInfoModule.entry.name
			CreateResult.addSink({
				done = function(p3)
					-- upvalues: GetSduiLoadTimerFunction (upval), p1 (copy), Name (copy)
					if p3.finished then
						GetSduiLoadTimerFunction().report(p1, Name, p3)
					end
				end
			})
		end
		local Copy = table.clone((present(function()
			-- upvalues: CreateResult (copy)
			return CreateResult
		end)))
		Copy.timer = CreateResult
		
		return Copy
	end
}