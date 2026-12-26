-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local Players = game:GetService("Players")
local Module1 = {}
Module1.__index = Module1

function Module1.new(Player: Player)
	-- upvalues: Module1 (copy)
	local Meta = setmetatable({}, Module1)
	Meta.player = Player
	Meta.characterChangedEvent = Instance.new("BindableEvent")
	Meta.eventQueued = false
	Meta.connections = {}
	Meta.connections.characterAddedConnection = Player.CharacterAdded:Connect(function(Character)
		-- upvalues: Meta (copy)
		Meta:onCharacterChanged(Character)
	end)
	Meta.connections.characterAppearanceChangedConnection = Player.CharacterAppearanceLoaded:Connect(function(Character)
		-- upvalues: Meta (copy)
		Meta:onCharacterChanged(Character)
	end)
	
	if Meta.player.Character then
		Meta:onCharacterChanged(Meta.player.Character)
	end
	return Meta
end

function Module1:removeConnection(p1)
	if self.connections[p1] then
		self.connections[p1]:Disconnect()
		self.connections[p1] = nil
	end
end

function Module1:onCharacterChanged(Character)
	self:removeConnection("descendantAddedConnection")
	self.connections.descendantAddedConnection = Character.DescendantAdded:Connect(function(Descendant)
		-- upvalues: self (copy)
		self:onDescendantAdded(Descendant)
	end)
	self:removeConnection("descendantRemovedConnection")
	self.connections.descendantRemovedConnection = Character.DescendantRemoving:Connect(function(Descendant)
		-- upvalues: self (copy)
		self:onDescendantRemoving(Descendant)
	end)
	
	for _, Descendant in pairs(Character:GetDescendants()) do
		self:onDescendantAdded(Descendant)
	end
	self:fireCharacterChanged()
end

function Module1:onDescendantAdded(NumberValue)
	if NumberValue:IsA("NumberValue") then
		local Text = NumberValue.Name .. "Connection"
		self:removeConnection(Text)
		self.connections[Text] = NumberValue.Changed:Connect(function()
			-- upvalues: self (copy)
			self:fireCharacterChanged()
		end)
	end
	self:fireCharacterChanged()
end

function Module1:onDescendantRemoving(NumberValue)
	if NumberValue:IsA("NumberValue") then
		self:removeConnection(NumberValue.Name .. "Connection")
	end
	self:fireCharacterChanged()
end

function Module1:fireCharacterChanged()
	if not self.eventQueued then
		self.eventQueued = true
		task.delay(0.1, function()
			-- upvalues: self (copy)
			self.eventQueued = false
			local Character = self.player.Character
			
			if Character then
				self.characterChangedEvent:Fire(Character)
			end
		end)
	end
end

local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	local Meta = setmetatable({}, Module)
	Meta.playerConnections = {}
	
	return Meta
end

function Module:connectLocalCharacterChanges(Callback)
	-- upvalues: Players (copy)
	local LocalPlayer = Players.LocalPlayer
	while not LocalPlayer do
		Players.Changed:Wait()
		LocalPlayer = Players.LocalPlayer
	end
	self:connectPlayerCharacterChanges(LocalPlayer, Callback)
end

function Module:connectPlayerCharacterChanges(LocalPlayer, Callback)
	-- upvalues: Module1 (copy)
	if not self.playerConnections[LocalPlayer] then
		self.playerConnections[LocalPlayer] = Module1.new(LocalPlayer)
	end
	self.playerConnections[LocalPlayer].characterChangedEvent.Event:Connect(Callback)
	self.playerConnections[LocalPlayer]:fireCharacterChanged()
end

return Module