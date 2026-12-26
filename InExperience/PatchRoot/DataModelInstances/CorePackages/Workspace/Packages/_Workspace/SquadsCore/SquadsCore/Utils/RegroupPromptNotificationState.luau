-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local GuiService = game:GetService("GuiService")
local Active = nil
local Active1 = nil
local Module = {
	setActive = function(Value, Value1)
		-- upvalues: Active (ref), Active1 (ref)
		Active = Value
		Active1 = Value1
	end,
	getActiveNotifId = function()
		-- upvalues: Active (ref)
		return Active
	end,
	getActiveSquadId = function()
		-- upvalues: Active1 (ref)
		return Active1
	end,
	clearActive = function(NotificationId)
		-- upvalues: Active (ref), Active1 (ref)
		if NotificationId == nil or Active == NotificationId then
			Active = nil
			Active1 = nil
		end
	end
}

function Module.dismissNotification(NotificationId)
	-- upvalues: GuiService (copy), Module (copy)
	if NotificationId ~= nil then
		pcall(function()
			-- upvalues: GuiService (upval), NotificationId (copy)
			GuiService:DismissNotification(NotificationId)
		end)
		Module.clearActive(NotificationId)
	end
end

return Module