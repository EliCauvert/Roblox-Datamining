-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.1ms ]]

local Players = game:GetService("Players")
local _ = game:GetService("CoreGui")
local UserProfileStore = require(game:GetService("CorePackages").Workspace.Packages.UserProfiles).Stores.UserProfileStore
local T = {}

local function setName(Player: Player, p1, p2)
	-- upvalues: T (copy)
	local InExperienceCombinedName = p2.names.inExperienceCombinedName
	local DisplayName = p2.names.displayName
	
	if p2.names.displayName == Player.DisplayName then
		Player.InternalDisplayName = InExperienceCombinedName
		T[p1].HumanoidDisplayNameChanged = Player:GetPropertyChangedSignal("DisplayName"):Connect(function()
			-- upvalues: DisplayName (copy), Player (copy)
			if DisplayName ~= Player.DisplayName then
				Player.InternalDisplayName = ""
			end
		end)
	end
end

local function checkHumanoid(Player, Character, p1)
	-- upvalues: setName (copy), T (copy)
	local Humanoid = Character:FindFirstChildWhichIsA("Humanoid")
	
	if Humanoid then
		setName(Humanoid, Player, p1)
	end
	T[Player].CharacterHumanoidAdded = Character.ChildAdded:Connect(function(Child: Humanoid)
		-- upvalues: setName (upval), Player (copy), p1 (copy)
		if Child:IsA("Humanoid") then
			setName(Child, Player, p1)
		end
	end)
end

local function setNameOnCharacterAdded(Player: Player, p1)
	-- upvalues: T (copy), checkHumanoid (copy)
	T[Player] = {}
	
	if Player.Character then
		checkHumanoid(Player, Player.Character, p1)
	end
	T[Player].CharacterAdded = Player.CharacterAdded:Connect(function(Character)
		-- upvalues: checkHumanoid (upval), Player (copy), p1 (copy)
		checkHumanoid(Player, Character, p1)
	end)
	T[Player].CharacterRemoving = Player.CharacterRemoving:Connect(function()
		-- upvalues: T (upval), Player (copy)
		local HumanoidDisplayNameChanged = T[Player].HumanoidDisplayNameChanged
		
		if T[Player].CharacterHumanoidAdded then
			T[Player].CharacterHumanoidAdded:Disconnect()
		end
		if HumanoidDisplayNameChanged then
			T[Player].HumanoidDisplayNameChanged:Disconnect()
		end
	end)
end

local function onPlayerAdded(Player: Player)
	-- upvalues: UserProfileStore (copy), setNameOnCharacterAdded (copy)
	UserProfileStore.get().fetchNamesByUserIds({ (tostring(Player.UserId)) }, function(p1)
		-- upvalues: setNameOnCharacterAdded (upval), Player (copy)
		local Data = p1.data
		local HasNames: boolean = #Data > 0 and Data[1].names ~= nil
		
		if p1.status == "success" and HasNames then
			local Entry = Data[1]
			setNameOnCharacterAdded(Player, {
				names = {
					inExperienceCombinedName = Entry.names.getInExperienceCombinedName(false),
					displayName = Entry.names.getDisplayName(false)
				}
			})
		end
	end)
end

local function onPlayerRemoving(Player)
	-- upvalues: T (copy), UserProfileStore (copy)
	local Entry = T[Player]
	
	if T[Player] then
		for _, Connection in pairs(Entry) do
			Connection:Disconnect()
		end
		T[Player] = nil
	end
	UserProfileStore.get().invalidateCachedNamesForUserIds({ (tostring(Player.UserId)) })
end

local function setCurrentPlayersNames()
	-- upvalues: Players (copy), UserProfileStore (copy), setNameOnCharacterAdded (copy)
	local List = {}
	local Players1 = {}
	
	for _, Player in pairs((Players:GetPlayers())) do
		table.insert(List, (tostring(Player.UserId)))
		Players1[tostring(Player.UserId)] = Player
	end
	UserProfileStore.get().fetchNamesByUserIds(List, function(p1)
		-- upvalues: Players1 (copy), setNameOnCharacterAdded (upval)
		local Data = p1.data
		
		if p1.status == "success" then
			for _, Entry in Data do
				local Player = Players1[Entry.userId]
				
				if Player and Entry.names ~= nil then
					setNameOnCharacterAdded(Player, {
						names = {
							inExperienceCombinedName = Entry.names.getInExperienceCombinedName(false),
							displayName = Entry.names.getDisplayName(false)
						}
					})
				end
			end
		end
	end)
end

setCurrentPlayersNames()
Players.PlayerAdded:Connect(onPlayerAdded)
Players.PlayerRemoving:Connect(onPlayerRemoving)