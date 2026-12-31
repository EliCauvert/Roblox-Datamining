local ReactModule = require(script:FindFirstAncestor("BuildUI").Parent.React)
local ChatHostContextModule = require(script.Parent.ChatHostContext)
local _ = require(script.Parent.types)

return function()
	-- upvalues: ReactModule (copy), ChatHostContextModule (copy)
	local UseContextResult = ReactModule.useContext(ChatHostContextModule)
	assert(UseContextResult ~= nil, "useChatHost must be called inside a ChatHostProvider")
	
	return UseContextResult
end