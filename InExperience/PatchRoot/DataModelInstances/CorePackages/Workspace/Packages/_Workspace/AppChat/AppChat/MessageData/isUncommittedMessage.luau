local MessageStatus = require(script.Parent.Enums).MessageStatus
local _ = require(script.Parent.Types)

return function(p1): boolean
	-- upvalues: MessageStatus (copy)
	if p1 then
		local Status = p1.status
		
		return Status == MessageStatus.Pending or (Status == MessageStatus.Failed or Status == MessageStatus.Moderated)
	else
		return false
	end
end