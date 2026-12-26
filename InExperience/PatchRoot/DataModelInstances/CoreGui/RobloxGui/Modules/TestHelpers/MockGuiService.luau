-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	local BindableEvent = Instance.new("BindableEvent")
	local Data = {
		MenuIsOpen = false,
		broadcasts = {},
		NativeClose = {
			Connect = function(_, Callback)
				-- upvalues: BindableEvent (copy)
				return BindableEvent.Event:Connect(Callback)
			end
		},
		openedMenus = {}
	}
	setmetatable(Data, { __index = Module })
	
	return Data
end

function Module:SetMenuIsOpen(p1, Value)
	if p1 then
		table.insert(self.openedMenus, Value)
	else
		local FoundIndex: number? = table.find(self.openedMenus, Value)
		
		if FoundIndex then
			table.remove(self.openedMenus, FoundIndex)
		end
	end
	self.MenuIsOpen = #self.openedMenus > 0
end

function Module:BroadcastNotification(Data, Notification)
	table.insert(self.broadcasts, { data = Data, notification = Notification })
end

function Module:GetNotificationTypeList()
	return { NATIVE_EXIT = 35, RESTART_APP = 41 }
end

return Module