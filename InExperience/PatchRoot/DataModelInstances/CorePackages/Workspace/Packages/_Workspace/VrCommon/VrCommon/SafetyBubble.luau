-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.5ms ]]

local Parent = script:FindFirstAncestor("VrCommon").Parent
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local Players = game:GetService("Players")
local VRService = game:GetService("VRService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local Module = {}
Module.__index = Module
local CreateFunction = require(Parent.AppCommonLib).Create
local FIntSafetyBubbleRadiusModule = require(script.Parent.FIntSafetyBubbleRadius)
local ScaledFIntSafetyBubbleTransparencyPercentModule = require(script.Parent.FIntSafetyBubbleTransparencyPercent) * 0.01

function Module.new()
	-- upvalues: Module (copy), UserGameSettings (copy), CreateFunction (copy), RbxAnalyticsService (copy)
	local Meta = setmetatable({}, Module)
	Meta.subjects = {}
	Meta.mode = UserGameSettings.VRSafetyBubbleMode
	Meta.enabled = Meta.mode ~= Enum.VRSafetyBubbleMode.Anyone
	Meta.updateCadence = 0.2
	Meta.Toggled = CreateFunction("BindableEvent")({ Name = "SafetyBubbleToggled" })
	UserGameSettings:GetPropertyChangedSignal("VRSafetyBubbleMode"):Connect(function()
		-- upvalues: Meta (copy), UserGameSettings (upval), RbxAnalyticsService (upval)
		Meta.mode = UserGameSettings.VRSafetyBubbleMode
		local IsNotModeMatch = Meta.mode ~= Enum.VRSafetyBubbleMode.Anyone
		
		if Meta.enabled ~= IsNotModeMatch then
			Meta.enabled = IsNotModeMatch
			Meta.Toggled:Fire()
			RbxAnalyticsService:ReportCounter("VR-SafetyBubble-" .. (if IsNotModeMatch then "On" else "Off"))
		end
	end)
	
	return Meta
end

function Module:ToggleEnabled()
	-- upvalues: UserGameSettings (copy)
	UserGameSettings.VRSafetyBubbleMode = self.enabled and Enum.VRSafetyBubbleMode.Anyone or Enum.VRSafetyBubbleMode.NoOne
end

function Module:HasToolAncestor(Parent)
	return Parent ~= nil and Parent.Parent ~= nil and (Parent.Parent:IsA("Tool") or self:HasToolAncestor(Parent.Parent))
end

function Module.IsValidPartToModify(p1, Object): boolean
	return if Object:IsA("BasePart") or Object:IsA("Decal") then not p1:HasToolAncestor(Object) else false
end

function Module:CachePartsRecursive(Object, SubjectIndex)
	if Object then
		if self:IsValidPartToModify(Object) then
			self.subjects[SubjectIndex].cachedParts[Object] = true
			self.subjects[SubjectIndex].transparencyDirty = true
		end
		for _, Child in pairs(Object:GetChildren()) do
			self:CachePartsRecursive(Child, SubjectIndex)
		end
	end
end

function Module:TeardownTransparency(SubjectIndex)
	for i, _ in pairs(self.subjects[SubjectIndex].cachedParts) do
		i.LocalTransparencyModifier = 0
	end
	self.subjects[SubjectIndex].cachedParts = {}
	self.subjects[SubjectIndex].transparencyDirty = true
	self.subjects[SubjectIndex].lastTransparency = nil
	
	if self.subjects[SubjectIndex].descendantAddedConn then
		self.subjects[SubjectIndex].descendantAddedConn:disconnect()
		self.subjects[SubjectIndex].descendantAddedConn = nil
	end
	if self.subjects[SubjectIndex].descendantRemovingConn then
		self.subjects[SubjectIndex].descendantRemovingConn:disconnect()
		self.subjects[SubjectIndex].descendantRemovingConn = nil
	end
	for i1, ToolDescendantAddedConn in pairs(self.subjects[SubjectIndex].toolDescendantAddedConns) do
		ToolDescendantAddedConn:Disconnect()
		self.subjects[SubjectIndex].toolDescendantAddedConns[i1] = nil
	end
	for i2, ToolDescendantRemovingConn in pairs(self.subjects[SubjectIndex].toolDescendantRemovingConns) do
		ToolDescendantRemovingConn:Disconnect()
		self.subjects[SubjectIndex].toolDescendantRemovingConns[i2] = nil
	end
end

function Module:GetSubjectIndex(Character): number
	local CountSubjects = #self.subjects
	local Index = 1
	while Index <= CountSubjects do
		if self.subjects[Index].character == Character then
			return Index
		end
		Index += 1
	end
	return 0
end

function Module:SubjectExists(Character): boolean
	return self:GetSubjectIndex(Character) > 0
end

function Module:SetupTransparency(Character)
	local SubjectIndex = self:GetSubjectIndex(Character)
	
	if SubjectIndex == 0 then return end
	if self.subjects[SubjectIndex].descendantAddedConn then
		self.subjects[SubjectIndex].descendantAddedConn:disconnect()
	end
	self.subjects[SubjectIndex].descendantAddedConn = Character.DescendantAdded:Connect(function(Descendant)
		-- upvalues: SubjectIndex (ref), self (copy), Character (copy)
		SubjectIndex = self:GetSubjectIndex(Character)
		
		if SubjectIndex == 0 then return end
		if self:IsValidPartToModify(Descendant) then
			self.subjects[SubjectIndex].cachedParts[Descendant] = true
			self.subjects[SubjectIndex].transparencyDirty = true
		end
	end)
	
	if self.descendantRemovingConn then
		self.descendantRemovingConn:disconnect()
	end
	self.descendantRemovingConn = Character.DescendantRemoving:connect(function(Descendant)
		-- upvalues: SubjectIndex (ref), self (copy), Character (copy)
		SubjectIndex = self:GetSubjectIndex(Character)
		
		if SubjectIndex == 0 then return end
		if self.subjects[SubjectIndex] and self.subjects[SubjectIndex].cachedParts[Descendant] then
			self.subjects[SubjectIndex].cachedParts[Descendant] = nil
			Descendant.LocalTransparencyModifier = 0
		end
	end)
	self:CachePartsRecursive(Character, SubjectIndex)
end

function Module:AddSubject(Character)
	local CountSubjects = #self.subjects
	local Index = 1
	while Index <= CountSubjects do
		if self.subjects[Index].character == Character then return end
		Index += 1
	end
	table.insert(self.subjects, {
		transparencyDirty = false,
		lastTransparency = nil,
		descendantAddedConn = nil,
		descendantRemovingConn = nil,
		character = nil,
		toolDescendantAddedConns = {},
		toolDescendantRemovingConns = {},
		cachedParts = {}
	})
	self.subjects[Index].character = Character
	self:SetupTransparency(Character)
end

function Module:update(p1)
	-- upvalues: FIntSafetyBubbleRadiusModule (copy), VRService (copy), Players (copy), ScaledFIntSafetyBubbleTransparencyPercentModule (copy)
	local CurrentCamera = workspace.CurrentCamera
	
	if not CurrentCamera then return end
	if self.enabled then
		local Largest = math.max(FIntSafetyBubbleRadiusModule * CurrentCamera.HeadScale, 0.1)
		local Character = nil
		local NewLargest = Largest + 3
		local UserCFrame = VRService:GetUserCFrame(Enum.UserCFrame.Head)
		local ScaledUserCFrame = CurrentCamera.CFrame * UserCFrame
		self.updateCadence -= p1
		
		if self.updateCadence <= 0 then
			self.updateCadence = 0.2
			
			for _, Player in pairs(Players:GetPlayers()) do
				if Player.Character and Player ~= Players.LocalPlayer then
					if self.mode == Enum.VRSafetyBubbleMode.OnlyFriends and Players.LocalPlayer:IsFriendsWithAsync(Player.UserId) then
						local SubjectIndex: number = self:GetSubjectIndex(Player.Character)
						
						if SubjectIndex > 0 then
							self:TeardownTransparency(SubjectIndex)
							table.remove(self.subjects, SubjectIndex)
						end
					elseif not self:SubjectExists(Player.Character) and Player.Character then
						local BoundingCFrame, BoundingSize = Player.Character:GetBoundingBox()
						local MagnitudeDelta = (BoundingCFrame.Position - ScaledUserCFrame.Position).Magnitude - BoundingSize.Z
						
						if MagnitudeDelta < NewLargest then
							NewLargest = MagnitudeDelta
							Character = Player.Character
						end
					end
				end
			end
			if Character then
				self:AddSubject(Character)
			end
		end
		if not self.subjects or #self.subjects == 0 then return end
		local CountSubjects = #self.subjects
		while CountSubjects > 0 do
			local BoundingCFrame1, BoundingSize1 = self.subjects[CountSubjects].character:GetBoundingBox()
			
			if Largest * 2 < (BoundingCFrame1.Position - ScaledUserCFrame.Position).Magnitude - BoundingSize1.Z then
				self:TeardownTransparency(CountSubjects)
				table.remove(self.subjects, CountSubjects)
			end
			CountSubjects -= 1
		end
		local CountSubjects1 = #self.subjects
		local Index = 1
		while Index <= CountSubjects1 do
			local Value = 0
			local Character1 = self.subjects[Index].character
			local Distance = nil
			
			if Character1.PrimaryPart then
				Distance = (Vector3.new(Character1:GetPrimaryPartCFrame().p.x, ScaledUserCFrame.Position.Y, Character1:GetPrimaryPartCFrame().p.z) - ScaledUserCFrame.Position).Magnitude
			else
				local BoundingCFrame2, BoundingSize2 = Character1:GetBoundingBox()
				Distance = (BoundingCFrame2.Position - ScaledUserCFrame.Position).Magnitude - BoundingSize2.Z
			end
			if Distance < Largest then
				if CountSubjects1 > 3 then
					Value = 1
				else
					local ScaledLargest = Largest * 0.75
					Value = if Distance < ScaledLargest then ScaledFIntSafetyBubbleTransparencyPercentModule else (1 - (Distance - ScaledLargest) / (Largest - ScaledLargest)) * ScaledFIntSafetyBubbleTransparencyPercentModule
				end
			end
			if not self.subjects[Index].lastTransparency then
				self.subjects[Index].transparencyDirty = true
			end
			local ClampedValue = math.clamp(Value, 0, 1)
			
			if self.subjects[Index].transparencyDirty or self.subjects[Index].lastTransparency ~= ClampedValue then
				for i, _ in pairs(self.subjects[Index].cachedParts) do
					i.LocalTransparencyModifier = ClampedValue
				end
				self.subjects[Index].transparencyDirty = false
				self.subjects[Index].lastTransparency = ClampedValue
			end
			local Tool = Character1:FindFirstChildOfClass("Tool")
			
			if Tool then
				for _, Part in pairs(Tool:GetChildren()) do
					if Part:IsA("BasePart") then
						Part.LocalTransparencyModifier = ClampedValue
					end
				end
			end
			Index += 1
		end
	else
		if self.subjects and #self.subjects > 0 then
			for i = 1, #self.subjects do
				self:TeardownTransparency(i)
			end
			self.subjects = {}
		end
	end
end

return Module