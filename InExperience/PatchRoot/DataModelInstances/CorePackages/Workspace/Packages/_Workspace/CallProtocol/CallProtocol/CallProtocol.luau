-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local Parent = script.Parent
local PromiseModule = require(Parent.Parent.Promise)
local CallProtocolConstantsModule = require(Parent.CallProtocolConstants)
local _ = require(Parent.CallProtocolTypes)
local MessageBusService = game:GetService("MessageBusService")
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	return (setmetatable({}, Module))
end

function Module:initCall(CallerId, CalleeId, CallerCombinedName, CalleeCombinedName, Muted, CamEnabled, CallerUniqueIdentifier, p1)
	-- upvalues: MessageBusService (copy), CallProtocolConstantsModule (copy)
	MessageBusService:Publish(CallProtocolConstantsModule.MESSAGE_INIT_CALL, {
		callerId = CallerId,
		calleeId = CalleeId,
		callerCombinedName = CallerCombinedName,
		calleeCombinedName = CalleeCombinedName,
		muted = Muted,
		camEnabled = CamEnabled,
		callerUniqueIdentifier = CallerUniqueIdentifier,
		tag = p1 or ""
	})
end

function Module:answerCall(CallId)
	-- upvalues: MessageBusService (copy), CallProtocolConstantsModule (copy)
	MessageBusService:Publish(CallProtocolConstantsModule.MESSAGE_ANSWER_CALL, { callId = CallId })
end

function Module:answerSuccessCall(CallId)
	-- upvalues: MessageBusService (copy), CallProtocolConstantsModule (copy)
	MessageBusService:Publish(CallProtocolConstantsModule.MESSAGE_ANSWER_SUCCESS_CALL, { callId = CallId })
end

function Module:rejectCall(CallId)
	-- upvalues: MessageBusService (copy), CallProtocolConstantsModule (copy)
	MessageBusService:Publish(CallProtocolConstantsModule.MESSAGE_REJECT_CALL, { callId = CallId })
end

function Module:cancelCall(CallId)
	-- upvalues: MessageBusService (copy), CallProtocolConstantsModule (copy)
	MessageBusService:Publish(CallProtocolConstantsModule.MESSAGE_CANCEL_CALL, { callId = CallId })
end

function Module:teleportSuccessCall(CallId)
	-- upvalues: MessageBusService (copy), CallProtocolConstantsModule (copy)
	MessageBusService:Publish(CallProtocolConstantsModule.MESSAGE_TELEPORT_SUCCESS_CALL, { callId = CallId })
end

function Module:finishCall(CallId)
	-- upvalues: MessageBusService (copy), CallProtocolConstantsModule (copy)
	MessageBusService:Publish(CallProtocolConstantsModule.MESSAGE_FINISH_CALL, { callId = CallId })
end

function Module:getCallState()
	-- upvalues: PromiseModule (copy), MessageBusService (copy), CallProtocolConstantsModule (copy)
	return (PromiseModule.new(function(Callback, _)
		-- upvalues: MessageBusService (upval), CallProtocolConstantsModule (upval)
		MessageBusService:MakeRequest(CallProtocolConstantsModule.NAME, CallProtocolConstantsModule.METHOD_GET_CALL_STATE, {}, function(p1)
			-- upvalues: Callback (copy)
			Callback(p1)
		end, {})
	end))
end

function Module:updateMicAndCamState(Muted, CamEnabled)
	-- upvalues: MessageBusService (copy), CallProtocolConstantsModule (copy)
	local T = {}
	
	if Muted ~= nil then
		T.muted = Muted
	end
	if CamEnabled ~= nil then
		T.camEnabled = CamEnabled
	end
	MessageBusService:Publish(CallProtocolConstantsModule.MESSAGE_UDPATE_MIC_AND_CAM_STATE, T)
end

function Module:listenToHandleInitCall(Callback)
	-- upvalues: MessageBusService (copy), CallProtocolConstantsModule (copy)
	return MessageBusService:Subscribe(CallProtocolConstantsModule.MESSAGE_HANDLE_INIT_CALL, Callback, false, true)
end

function Module:listenToHandleConnectingCall(Callback)
	-- upvalues: MessageBusService (copy), CallProtocolConstantsModule (copy)
	return MessageBusService:Subscribe(CallProtocolConstantsModule.MESSAGE_HANDLE_CONNECTING_CALL, Callback, false, true)
end

function Module:listenToHandleTeleportingCall(Callback)
	-- upvalues: MessageBusService (copy), CallProtocolConstantsModule (copy)
	return MessageBusService:Subscribe(CallProtocolConstantsModule.MESSAGE_HANDLE_TELEPORTING_CALL, Callback, false, true)
end

function Module:listenToHandleActiveCall(Callback)
	-- upvalues: MessageBusService (copy), CallProtocolConstantsModule (copy)
	return MessageBusService:Subscribe(CallProtocolConstantsModule.MESSAGE_HANDLE_ACTIVE_CALL, Callback, false, true)
end

function Module:listenToHandleEndCall(Callback)
	-- upvalues: MessageBusService (copy), CallProtocolConstantsModule (copy)
	return MessageBusService:Subscribe(CallProtocolConstantsModule.MESSAGE_HANDLE_END_CALL, Callback, false, true)
end

function Module:listenToHandleCallMessage(Callback)
	-- upvalues: MessageBusService (copy), CallProtocolConstantsModule (copy)
	return MessageBusService:Subscribe(CallProtocolConstantsModule.MESSAGE_HANDLE_CALL_MESSAGE, Callback, false, true)
end

function Module:listenToHandleMicAndCamChanged(Callback)
	-- upvalues: MessageBusService (copy), CallProtocolConstantsModule (copy)
	return MessageBusService:Subscribe(CallProtocolConstantsModule.MESSAGE_HANDLE_MIC_AND_CAM_CHANGED, Callback, false, true)
end

function Module:listenToHandleTransferCallTeleportLeave(Callback)
	-- upvalues: MessageBusService (copy), CallProtocolConstantsModule (copy)
	return MessageBusService:Subscribe(CallProtocolConstantsModule.MESSAGE_HANDLE_TRANSFER_CALL_TELEPORT_LEAVE, Callback, false, true)
end

function Module:listenToHandleTransferCallTeleportJoin(Callback)
	-- upvalues: MessageBusService (copy), CallProtocolConstantsModule (copy)
	return MessageBusService:Subscribe(CallProtocolConstantsModule.MESSAGE_HANDLE_TRANSFER_CALL_TELEPORT_JOIN, Callback, false, true)
end

Module.default = Module.new()

return Module