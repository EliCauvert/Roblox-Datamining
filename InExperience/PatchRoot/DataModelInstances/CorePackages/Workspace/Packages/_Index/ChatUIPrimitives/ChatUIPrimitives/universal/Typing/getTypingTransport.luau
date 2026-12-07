local Players = game:GetService("Players")
local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local FFlagDebugExpChatTypingIndicatorShowSelfModule = require(ChatUIPrimitives.Flags.FFlagDebugExpChatTypingIndicatorShowSelf)
local FFlagExpChatTypingIndicators = require(ChatUIPrimitives.Parent.SharedFlags).FFlagExpChatTypingIndicators
local DebugModule = require(script.Parent.Debug)
local _ = require(script.Parent.TypingTypes)
local CreateEngineTransportModule = require(script.Parent.createEngineTransport)
local CreateLoopbackTransportModule = require(script.Parent.createLoopbackTransport)
local v1 = nil

return function()
	-- upvalues: v1 (ref), FFlagExpChatTypingIndicators (copy), CreateEngineTransportModule (copy), FFlagDebugExpChatTypingIndicatorShowSelfModule (copy), Players (copy), CreateLoopbackTransportModule (copy), DebugModule (copy)
	if v1 == nil and FFlagExpChatTypingIndicators then
		v1 = CreateEngineTransportModule()
	end
	if v1 == nil and FFlagDebugExpChatTypingIndicatorShowSelfModule then
		local LocalPlayer = Players.LocalPlayer
		
		if LocalPlayer then
			v1 = CreateLoopbackTransportModule(LocalPlayer.UserId)
		end
	end
	return DebugModule.wrapTransport(v1)
end