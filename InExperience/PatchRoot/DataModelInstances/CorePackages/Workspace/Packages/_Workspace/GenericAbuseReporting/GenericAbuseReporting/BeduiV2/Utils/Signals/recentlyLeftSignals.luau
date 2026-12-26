-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local Players = game:GetService("Players")
local SignalsModule = require(script:FindFirstAncestor("GenericAbuseReporting").Parent.Signals)

local function createRecentlyLeftStore(p1)
	-- upvalues: SignalsModule (copy), Players (copy)
	local Callback = p1 or os.clock
	local Signal, Signal2 = SignalsModule.createSignal({})
	local Computed = SignalsModule.createComputed(function(p2)
		-- upvalues: Signal (copy)
		local T = {}
		
		for i in Signal(p2) do
			T[i] = true
		end
		return T
	end)
	local Flag = false
	
	local function prune(List)
		-- upvalues: Callback (copy)
		local CallbackResult = Callback()
		local T = {}
		
		for i, Value in List do
			if CallbackResult - Value.leftAtClock <= 120 then
				T[i] = Value
			end
		end
		return T
	end
	
	local function handlePlayerRemoving(Player: Player)
		-- upvalues: Players (upval), Signal (copy), Callback (copy), Signal2 (copy), prune (copy)
		local LocalPlayer = Players.LocalPlayer
		
		if not LocalPlayer or Player.UserId ~= LocalPlayer.UserId then
			local Copy = table.clone(Signal(false))
			Copy[tostring(Player.UserId)] = {
				userId = Player.UserId,
				username = Player.Name,
				displayName = Player.DisplayName,
				leftAtClock = Callback()
			}
			Signal2((prune(Copy)))
		end
	end
	
	local function handlePlayerAdded(Player: Player)
		-- upvalues: Signal (copy), Signal2 (copy), prune (copy)
		local SignalResult = Signal(false)
		
		if SignalResult[tostring(Player.UserId)] ~= nil then
			local Copy = table.clone(SignalResult)
			Copy[tostring(Player.UserId)] = nil
			Signal2((prune(Copy)))
		end
	end
	
	return {
		init = function()
			-- upvalues: Flag (ref), Players (upval), handlePlayerRemoving (copy), handlePlayerAdded (copy)
			if not Flag then
				Flag = true
				Players.PlayerRemoving:Connect(handlePlayerRemoving)
				Players.PlayerAdded:Connect(handlePlayerAdded)
			end
		end,
		getRecentlyLeft = function()
			-- upvalues: prune (copy), Signal (copy)
			local List = {}
			
			for _, Value in prune(Signal(false)) do
				table.insert(List, {
					userId = Value.userId,
					username = Value.username,
					displayName = Value.displayName
				})
			end
			return List
		end,
		getRecentlyLeftIds = function()
			-- upvalues: Computed (copy)
			return Computed
		end,
		handlePlayerRemoving = handlePlayerRemoving,
		handlePlayerAdded = handlePlayerAdded
	}
end

local RecentlyLeftStore = createRecentlyLeftStore()

return {
	init = RecentlyLeftStore.init,
	getRecentlyLeft = RecentlyLeftStore.getRecentlyLeft,
	getRecentlyLeftIds = RecentlyLeftStore.getRecentlyLeftIds,
	handlePlayerRemoving = RecentlyLeftStore.handlePlayerRemoving,
	handlePlayerAdded = RecentlyLeftStore.handlePlayerAdded,
	createRecentlyLeftStore = createRecentlyLeftStore
}