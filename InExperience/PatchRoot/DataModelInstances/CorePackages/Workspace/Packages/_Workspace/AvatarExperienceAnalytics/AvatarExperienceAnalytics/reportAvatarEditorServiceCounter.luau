-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local SendAXCounterV2Module = require(script.Parent.sendAXCounterV2)
local AvatarEditorServiceCounterStatus = require(script.Parent.Constants).AVATAR_EDITOR_SERVICE_COUNTER_STATUS

return function(p1, Status, p2)
	-- upvalues: AvatarEditorServiceCounterStatus (copy), SendAXCounterV2Module (copy)
	local Data = { status = Status }
	
	if Status == AvatarEditorServiceCounterStatus.Error and p2 ~= nil then
		Data.message = string.sub(if typeof(p2) == "EnumItem" then p2.Name else tostring(p2), 1, 256)
	end
	SendAXCounterV2Module(p1, Data)
end