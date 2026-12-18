local Parent = script:FindFirstAncestor("AppChat").Parent
local SignalsModule = require(Parent.Signals)
local TempSharedChatState = require(Parent.SocialCommon).Utils.TempSharedChatState

return function()
	-- upvalues: SignalsModule (copy), TempSharedChatState (copy)
	local Signal, Signal2 = SignalsModule.createSignal({})
	
	local function _(p1)
		-- upvalues: Signal2 (copy), TempSharedChatState (upval)
		Signal2(p1)
		TempSharedChatState.write("windows", p1)
	end
	
	local function applyShared(Windows)
		-- upvalues: Signal2 (copy)
		if type(Windows) ~= "table" then return end
		local List = {}
		
		for _, window in Windows do
			if type(window) == "table" and type(window.userId) == "string" then
				table.insert(List, {
					userId = window.userId,
					openedAt = window.openedAt,
					isCollapsed = window.isCollapsed == true
				})
			end
		end
		Signal2(List)
	end
	
	applyShared(TempSharedChatState.read("windows"))
	TempSharedChatState.subscribe("windows", applyShared)
	
	local function update(Callback)
		-- upvalues: Signal (copy)
		local List = {}
		
		for _, value in Signal(false) do
			table.insert(List, Callback(value))
		end
		return List
	end
	
	local function open(p1, p2)
		-- upvalues: Signal2 (copy), TempSharedChatState (upval), Signal (copy)
		local config = {
			isCollapsed = false,
			userId = p1.userId,
			openedAt = p1.openedAt
		}
		
		if not p2 then
			local list = { config }
			Signal2(list)
			TempSharedChatState.write("windows", list)
			
			return
		end
		local List = {}
		local Flag = false
		
		for _, value in Signal(false) do
			if value.userId == p1.userId then
				Flag = true
				table.insert(List, config)
			else
				table.insert(List, {
					isCollapsed = true,
					userId = value.userId,
					openedAt = value.openedAt
				})
			end
		end
		if not Flag then
			table.insert(List, config)
		end
		Signal2(List)
		TempSharedChatState.write("windows", List)
	end
	
	return {
		getWindows = Signal,
		open = open,
		pin = function(p3, p4)
			-- upvalues: open (copy), update (copy), Signal2 (copy), TempSharedChatState (upval)
			open(p3, p4)
			local UserId = p3.userId
			local UpdateResult = update(function(p5)
				-- upvalues: UserId (copy)
				return if p5.userId == UserId then {
					isCollapsed = true,
					userId = p5.userId,
					openedAt = p5.openedAt
				} else p5
			end)
			Signal2(UpdateResult)
			TempSharedChatState.write("windows", UpdateResult)
		end,
		collapse = function(p3)
			-- upvalues: update (copy), Signal2 (copy), TempSharedChatState (upval)
			local UpdateResult = update(function(p4)
				-- upvalues: p3 (copy)
				return if p4.userId == p3 then {
					isCollapsed = true,
					userId = p4.userId,
					openedAt = p4.openedAt
				} else p4
			end)
			Signal2(UpdateResult)
			TempSharedChatState.write("windows", UpdateResult)
		end,
		expand = function(UserId)
			-- upvalues: update (copy), Signal2 (copy), TempSharedChatState (upval)
			local UpdateResult = update(function(p3)
				-- upvalues: UserId (copy)
				return {
					userId = p3.userId,
					openedAt = p3.openedAt,
					isCollapsed = p3.userId ~= UserId
				}
			end)
			Signal2(UpdateResult)
			TempSharedChatState.write("windows", UpdateResult)
		end,
		close = function(UserId)
			-- upvalues: Signal (copy), Signal2 (copy), TempSharedChatState (upval)
			local List = {}
			
			for _, value in Signal(false) do
				if value.userId ~= UserId then
					table.insert(List, value)
				end
			end
			Signal2(List)
			TempSharedChatState.write("windows", List)
		end,
		closeAll = function()
			-- upvalues: Signal2 (copy), TempSharedChatState (upval)
			local t = {}
			Signal2(t)
			TempSharedChatState.write("windows", t)
		end
	}
end