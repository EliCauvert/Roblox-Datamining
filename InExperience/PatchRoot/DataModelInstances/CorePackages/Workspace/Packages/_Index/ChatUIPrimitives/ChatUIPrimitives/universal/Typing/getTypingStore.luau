local _ = require(script.Parent.TypingTypes)
local CreateTypingStoreModule = require(script.Parent.createTypingStore)
local GetTypingTransportModule = require(script.Parent.getTypingTransport)
local v1 = nil

return function()
	-- upvalues: v1 (ref), CreateTypingStoreModule (copy), GetTypingTransportModule (copy)
	if v1 then
		return v1
	end
	local TypingStoreModule = CreateTypingStoreModule()
	v1 = TypingStoreModule
	local TypingTransportModule = GetTypingTransportModule()
	
	if TypingTransportModule then
		TypingTransportModule.onSnapshot(TypingStoreModule.applySnapshot)
	end
	return TypingStoreModule
end