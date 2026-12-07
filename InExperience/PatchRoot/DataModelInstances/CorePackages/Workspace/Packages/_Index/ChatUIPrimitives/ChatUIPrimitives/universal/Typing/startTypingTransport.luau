local DebugModule = require(script.Parent.Debug)
local GetTypingTransportModule = require(script.Parent.getTypingTransport)

return function()
	-- upvalues: GetTypingTransportModule (copy), DebugModule (copy)
	local TypingTransportModule = GetTypingTransportModule()
	DebugModule.gate("startTransport", {
		hasTransport = TypingTransportModule ~= nil,
		hasStart = TypingTransportModule ~= nil and TypingTransportModule.start ~= nil
	})
	
	if TypingTransportModule and TypingTransportModule.start then
		TypingTransportModule.start()
	end
end