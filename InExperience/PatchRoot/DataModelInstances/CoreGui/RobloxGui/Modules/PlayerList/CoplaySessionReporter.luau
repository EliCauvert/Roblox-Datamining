-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local TModule = require(CorePackages.Packages.t)
local MessageBus = require(CorePackages.Workspace.Packages.MessageBus).MessageBus
local MessageDescriptor = {
	mid = MessageBus.getMessageId("CoplaySession", "statusChanged"),
	validateParams = TModule.strictInterface({
		universeId = TModule.string,
		isCoplaySession = TModule.boolean
	})
}

local function createCoplaySessionReporter(p1)
	local Connections = {}
	local Flag = false
	local Flag1 = false
	
	local function publish(IsCoplaySession)
		-- upvalues: p1 (copy)
		p1.publish({
			universeId = p1.getUniverseId(),
			isCoplaySession = IsCoplaySession
		})
	end
	
	local function reportFriendStatus(Player, FriendStatus) --[[ Line: 52 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: p1 (copy), Flag (ref), Flag1 (ref), Connections (copy)
		local LocalPlayer = p1.players.LocalPlayer
		
		if Flag and LocalPlayer and LocalPlayer.Parent == p1.players and Player ~= LocalPlayer and Player.Parent == p1.players and FriendStatus == Enum.FriendStatus.Friend then
			Flag1 = true
			Flag = false
			
			for _, Connection in Connections do
				Connection:Disconnect()
			end
			table.clear(Connections)
			p1.publish({ isCoplaySession = true, universeId = p1.getUniverseId() })
		end
	end
	
	local function lookUpFriendStatus(p2, Player)
		-- upvalues: p1 (copy), Flag (ref), Flag1 (ref), Connections (copy), reportFriendStatus (copy)
		local Success, Result = pcall(p2.GetFriendStatus, p2, Player)
		
		if Success then
			reportFriendStatus(Player, Result)
		end
	end
	
	local function checkPlayer(Player)
		-- upvalues: p1 (copy), Flag (ref), lookUpFriendStatus (copy)
		local LocalPlayer = p1.players.LocalPlayer
		
		if Flag and LocalPlayer and LocalPlayer.Parent == p1.players and Player ~= LocalPlayer and Player.Parent == p1.players then
			task.spawn(lookUpFriendStatus, LocalPlayer, Player)
		end
	end
	
	return {
		start = function()
			-- upvalues: p1 (copy), Flag (ref), Flag1 (ref), Connections (copy), reportFriendStatus (copy), checkPlayer (copy), lookUpFriendStatus (copy)
			local LocalPlayer = p1.players.LocalPlayer
			
			if Flag or Flag1 or not LocalPlayer then return end
			Flag = true
			p1.publish({ isCoplaySession = false, universeId = p1.getUniverseId() })
			table.insert(Connections, LocalPlayer.FriendStatusChanged:Connect(reportFriendStatus))
			table.insert(Connections, p1.players.PlayerAdded:Connect(checkPlayer))
			
			for _, Player in p1.players:GetPlayers() do
				local LocalPlayer1 = p1.players.LocalPlayer
				
				if Flag and LocalPlayer1 and LocalPlayer1.Parent == p1.players and Player ~= LocalPlayer1 and Player.Parent == p1.players then
					task.spawn(lookUpFriendStatus, LocalPlayer1, Player)
				end
			end
		end,
		stop = function()
			-- upvalues: Flag (ref), Connections (copy)
			Flag = false
			
			for _, Connection in Connections do
				Connection:Disconnect()
			end
			table.clear(Connections)
		end
	}
end

local v1 = nil

return {
	new = createCoplaySessionReporter,
	getDefault = function()
		-- upvalues: v1 (ref), createCoplaySessionReporter (copy), Players (copy), MessageBus (copy), MessageDescriptor (copy)
		if v1 == nil then
			v1 = createCoplaySessionReporter({
				players = Players,
				getUniverseId = function(): string
					return (tostring(game.GameId))
				end,
				publish = function(MessageDescriptor1)
					-- upvalues: MessageBus (upval), MessageDescriptor (upval)
					MessageBus.publish(MessageDescriptor, MessageDescriptor1)
				end
			})
		end
		return v1
	end,
	MessageDescriptor = MessageDescriptor
}