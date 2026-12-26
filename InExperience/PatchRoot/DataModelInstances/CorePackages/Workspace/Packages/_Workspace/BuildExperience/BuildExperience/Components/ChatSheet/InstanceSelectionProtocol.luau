-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

local HttpService = game:GetService("HttpService")
local MessageBusService = game:GetService("MessageBusService")
local BuildExperienceMessageId = MessageBusService:GetMessageId("BuildExperience", "instanceSelectionRequest")
local BuildExperienceMessageId1 = MessageBusService:GetMessageId("BuildExperience", "instanceSelectionResult")

local function getActiveRequest()
	-- upvalues: MessageBusService (copy), BuildExperienceMessageId (copy)
	local Last = MessageBusService:GetLast(BuildExperienceMessageId)
	
	return if typeof(Last) == "table" and Last.active == true and typeof(Last.requestId) == "string" and Last.requestId ~= "" then Last else nil
end

local function defaultDependencies()
	-- upvalues: HttpService (copy), getActiveRequest (copy), MessageBusService (copy), BuildExperienceMessageId (copy), BuildExperienceMessageId1 (copy)
	local ExperienceStateCaptureService = game:GetService("ExperienceStateCaptureService")
	
	return {
		canEnterCaptureMode = function()
			-- upvalues: ExperienceStateCaptureService (copy)
			return not game:GetEngineFeature("ExperienceStateCaptureMinMemEnabled") or ExperienceStateCaptureService:CanEnterCaptureMode()
		end,
		createRequestId = function()
			-- upvalues: HttpService (upval)
			return HttpService:GenerateGUID(false)
		end,
		getActiveRequest = getActiveRequest,
		publishRequest = function(p1)
			-- upvalues: MessageBusService (upval), BuildExperienceMessageId (upval)
			MessageBusService:Publish(BuildExperienceMessageId, p1)
		end,
		publishResult = function(p1)
			-- upvalues: MessageBusService (upval), BuildExperienceMessageId1 (upval)
			MessageBusService:Publish(BuildExperienceMessageId1, p1)
		end,
		subscribeToResult = function(Callback)
			-- upvalues: MessageBusService (upval), BuildExperienceMessageId1 (upval)
			return MessageBusService:Subscribe(BuildExperienceMessageId1, Callback, false, false)
		end,
		subscribeToCaptureModeExit = function(Callback)
			-- upvalues: ExperienceStateCaptureService (copy)
			if game:GetEngineFeature("ExperienceStateCaptureIsInBackground") then
				return ExperienceStateCaptureService:GetPropertyChangedSignal("IsInBackground"):Connect(function()
					-- upvalues: ExperienceStateCaptureService (upval), Callback (copy)
					if not ExperienceStateCaptureService.IsInBackground then
						Callback()
					end
				end)
			else
				return nil
			end
		end,
		toggleCaptureMode = function()
			-- upvalues: ExperienceStateCaptureService (copy)
			ExperienceStateCaptureService:ToggleCaptureMode()
		end
	}
end

return {
	beginSelection = function(Callback, p1)
		-- upvalues: defaultDependencies (copy)
		local p2 = p1 or defaultDependencies()
		
		if not p2.canEnterCaptureMode() then
			return false
		end
		local RequestId = p2.createRequestId()
		local Connection = nil
		local Connection1 = nil
		
		local function disconnect() --[[ Line: 92 | Recovered 3 calls inlined by the compiler ]]
			-- upvalues: Connection (ref), Connection1 (ref)
			Connection:Disconnect()
			
			if Connection1 ~= nil then
				Connection1:Disconnect()
			end
		end
		
		Connection = p2.subscribeToResult(function(p3)
			-- upvalues: RequestId (copy), Connection (ref), Connection1 (ref), Callback (copy), disconnect (copy)
			if typeof(p3) ~= "table" or p3.requestId ~= RequestId then return end
			disconnect()
			Callback(p3)
		end)
		Connection1 = p2.subscribeToCaptureModeExit(function()
			-- upvalues: p2 (copy), RequestId (copy), Connection1 (ref), Connection (ref), Callback (copy), disconnect (copy)
			local ActiveRequest = p2.getActiveRequest()
			
			if ActiveRequest == nil or ActiveRequest.requestId ~= RequestId then
				Connection1:Disconnect()
				
				return
			end
			disconnect()
			p2.publishRequest({ active = false, requestId = RequestId })
			Callback({ status = "cancelled", requestId = RequestId })
		end)
		p2.publishRequest({ active = true, requestId = RequestId })
		local Success = pcall(p2.toggleCaptureMode)
		
		if not Success then
			disconnect()
			p2.publishRequest({ active = false, requestId = RequestId })
		end
		return Success
	end,
	finishSelection = function(p1, p2): boolean
		-- upvalues: defaultDependencies (copy)
		local p3 = p2 or defaultDependencies()
		local ActiveRequest = p3.getActiveRequest()
		
		if ActiveRequest == nil then
			return false
		else
			p3.publishResult({
				requestId = ActiveRequest.requestId,
				status = p1.status,
				path = p1.path,
				displayName = p1.displayName,
				className = p1.className
			})
			p3.publishRequest({ active = false, requestId = ActiveRequest.requestId })
			p3.toggleCaptureMode()
			
			return true
		end
	end,
	getActiveRequest = getActiveRequest
}