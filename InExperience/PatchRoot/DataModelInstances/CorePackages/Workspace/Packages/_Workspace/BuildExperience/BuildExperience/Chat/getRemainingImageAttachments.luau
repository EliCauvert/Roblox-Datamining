local _ = require(script.Parent.chatTypes)
local ChatConstantsModule = require(script.Parent.chatConstants)

return function(p1): number
	-- upvalues: ChatConstantsModule (copy)
	return (math.max(0, ChatConstantsModule.MAX_IMAGE_ATTACHMENTS - #p1))
end