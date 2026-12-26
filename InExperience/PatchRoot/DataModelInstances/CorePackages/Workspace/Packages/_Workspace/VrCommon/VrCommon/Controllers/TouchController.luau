-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.3ms ]]

local VrCommon = script:FindFirstAncestor("VrCommon")
local CreateFunction = require(VrCommon.Parent.AppCommonLib).Create
local FIntVRTouchControllerTransparencyModule = require(VrCommon.Flags.FIntVRTouchControllerTransparency)
local Map = {
	[Enum.UserCFrame.RightHand] = {
		Body = {
			meshId = "rbxassetid://12954883737",
			textureId = "rbxassetid://12954905146",
			offset = CFrame.new(0, 0, 0) * CFrame.Angles(0, math.pi, 0)
		},
		Grip = {
			meshId = "rbxassetid://12954884971",
			textureId = "rbxassetid://12954905146",
			offset = CFrame.new(0.015, -0.078, 0.005) * CFrame.Angles(0, math.pi, 0),
			moveOffset = CFrame.new(-0.01, 0.005, 0) * CFrame.Angles(0, 0, -0.12217304763960307)
		},
		Stick = {
			meshId = "rbxassetid://12954884012",
			textureId = "rbxassetid://12954905146",
			offset = CFrame.new(0.056, 0.027, -0.074) * CFrame.Angles(0, math.pi, 0),
			moveOffset = CFrame.new(0, -0.001, 0)
		},
		Trigger = {
			meshId = "rbxassetid://12954885295",
			textureId = "rbxassetid://12954905146",
			offset = CFrame.new(0.014, -0.049, -0.131) * CFrame.Angles(0, math.pi, 0)
		},
		MenuButton = {
			meshId = "rbxassetid://12954884231",
			textureId = "rbxassetid://12954905146",
			offset = CFrame.new(0.07, 0.017, -0.017) * CFrame.Angles(0, math.pi, 0),
			moveOffset = CFrame.new(0, -0.001, 0)
		},
		ButtonA = {
			meshId = "rbxassetid://12954884749",
			textureId = "rbxassetid://12954905146",
			offset = CFrame.new(0.011, 0.014, -0.026) * CFrame.Angles(0, math.pi, 0),
			moveOffset = CFrame.new(0, -0.005, 0)
		},
		ButtonB = {
			meshId = "rbxassetid://12954884464",
			textureId = "rbxassetid://12954905146",
			offset = CFrame.new(-0.013, 0.015, -0.07) * CFrame.Angles(0, math.pi, 0),
			moveOffset = CFrame.new(0, -0.005, 0)
		}
	},
	[Enum.UserCFrame.LeftHand] = {
		Body = {
			meshId = "rbxassetid://12954878407",
			textureId = "rbxassetid://12954905425",
			offset = CFrame.new(0, 0, 0) * CFrame.Angles(0, math.pi, 0)
		},
		Grip = {
			meshId = "rbxassetid://12954878772",
			textureId = "rbxassetid://12954905425",
			offset = CFrame.new(-0.015, -0.078, 0.005) * CFrame.Angles(0, math.pi, 0),
			moveOffset = CFrame.new(0.0125, 0.005, 0.001)
		},
		Stick = {
			meshId = "rbxassetid://12954879211",
			textureId = "rbxassetid://12954905425",
			offset = CFrame.new(-0.056, 0.027, -0.074) * CFrame.Angles(0, math.pi, 0),
			moveOffset = CFrame.new(0, -0.001, 0)
		},
		Trigger = {
			meshId = "rbxassetid://12954878599",
			textureId = "rbxassetid://12954905425",
			offset = CFrame.new(-0.014, -0.049, -0.131) * CFrame.Angles(0, math.pi, 0)
		},
		MenuButton = {
			meshId = "rbxassetid://12954879390",
			textureId = "rbxassetid://12954905425",
			offset = CFrame.new(-0.07, 0.017, -0.017) * CFrame.Angles(0, math.pi, 0),
			moveOffset = CFrame.new(0, -0.001, 0)
		},
		ButtonX = {
			meshId = "rbxassetid://12954879064",
			textureId = "rbxassetid://12954905425",
			offset = CFrame.new(-0.011, 0.013, -0.026) * CFrame.Angles(0, math.pi, 0),
			moveOffset = CFrame.new(0, -0.005, 0)
		},
		ButtonY = {
			meshId = "rbxassetid://12954878913",
			textureId = "rbxassetid://12954905425",
			offset = CFrame.new(0.013, 0.015, -0.07) * CFrame.Angles(0, math.pi, 0),
			moveOffset = CFrame.new(0, -0.005, 0)
		}
	}
}
local Map1 = {
	[Enum.KeyCode.ButtonL1] = "Grip",
	[Enum.KeyCode.ButtonL2] = "Trigger",
	[Enum.KeyCode.ButtonL3] = "Stick",
	[Enum.KeyCode.ButtonR1] = "Grip",
	[Enum.KeyCode.ButtonR2] = "Trigger",
	[Enum.KeyCode.ButtonR3] = "Stick",
	[Enum.KeyCode.Thumbstick1] = "Stick",
	[Enum.KeyCode.Thumbstick2] = "Stick",
	[Enum.KeyCode.ButtonSelect] = "MenuButton",
	[Enum.KeyCode.ButtonStart] = "MenuButton",
	[Enum.KeyCode.ButtonA] = "ButtonA",
	[Enum.KeyCode.ButtonB] = "ButtonB",
	[Enum.KeyCode.ButtonX] = "ButtonX",
	[Enum.KeyCode.ButtonY] = "ButtonY"
}
local Granite = Enum.Material.Granite
local Module = {}
Module.__index = Module

function Module.new(UserCFrame)
	-- upvalues: Module (copy), CreateFunction (copy), Map (copy), Granite (copy), FIntVRTouchControllerTransparencyModule (copy)
	local Meta = setmetatable({}, Module)
	Meta.userCFrame = UserCFrame
	Meta.model = CreateFunction("Model")({ Name = "TouchController", Archivable = false })
	Meta.origin = CreateFunction("Part")({
		Name = "Origin",
		Anchored = true,
		Transparency = 1,
		Size = Vector3.new(0.05000000074505806, 0.05000000074505806, 0.05000000074505806),
		CanCollide = false,
		CanQuery = false,
		CanTouch = false,
		Parent = Meta.model
	})
	Meta.scale = 1
	Meta.parts = {}
	
	for Name, Value in pairs(Map[UserCFrame]) do
		local ScaledScale: vector = Vector3.new(0.03200000151991844, 0.03200000151991844, 0.03200000151991844)
		
		if Value.scale then
			ScaledScale *= Value.scale
		end
		local Parent = CreateFunction("Part")({
			Anchored = true,
			CanCollide = false,
			CanQuery = false,
			CanTouch = false,
			Parent = Meta.model,
			Name = Name,
			Material = Granite,
			Size = Value.size or Vector3.new(0.05000000074505806, 0.05000000074505806, 0.05000000074505806),
			CFrame = Meta.origin.CFrame * Value.offset,
			Transparency = FIntVRTouchControllerTransparencyModule / 100
		})
		local _ = CreateFunction("SpecialMesh")({
			Name = "Mesh",
			Parent = Parent,
			MeshId = Value.meshId,
			TextureId = Value.textureId,
			Scale = ScaledScale
		})
		local _ = CreateFunction("Weld")({
			Name = "Weld",
			Parent = Parent,
			Part0 = Meta.origin,
			Part1 = Parent,
			C0 = Value.offset
		})
		Meta.parts[Name] = Parent
	end
	Meta.model.PrimaryPart = Meta.origin
	
	return Meta
end

function Module:setCFrame(Scale)
	if self.userCFrame == Enum.UserCFrame.RightHand then
		self.model:SetPrimaryPartCFrame(Scale * CFrame.Angles(0.3490658503988659, 0, 0) * CFrame.new(-0.03, 0.08, -0.06))
	else
		self.model:SetPrimaryPartCFrame(Scale * CFrame.Angles(0.3490658503988659, 0, 0) * CFrame.new(0.03, 0.08, -0.06))
	end
end

function Module:setCFrameAndScale(Scale, Scale1: number)
	-- upvalues: Map (copy)
	self.model:SetPrimaryPartCFrame(Scale * CFrame.Angles(0.3490658503988659, 0, 0) * CFrame.new(-0.03 * Scale1 * (if self.userCFrame == Enum.UserCFrame.RightHand then 1 else -1), 0.08 * Scale1, -0.06 * Scale1))
	
	if self.scale ~= Scale1 then
		self.scale = Scale1
		
		for i, Value in pairs(Map[self.userCFrame]) do
			local Part = self.parts[i]
			
			if Part then
				local ScaledScale: vector = Vector3.new(0.03200000151991844, 0.03200000151991844, 0.03200000151991844)
				
				if Value.scale then
					ScaledScale *= Value.scale
				end
				local Mesh = Part:FindFirstChild("Mesh")
				local Weld = Part:FindFirstChild("Weld")
				local Offset = Value.offset
				local ScaledOffset = CFrame.new(Offset.p * self.scale) * (Offset - Offset.p)
				Part.CFrame = self.origin.CFrame * ScaledOffset
				
				if Mesh then
					Mesh.Scale = ScaledScale * self.scale
				end
				if Weld then
					Weld.C0 = ScaledOffset
				end
			end
		end
	end
end

function Module:setButtonState(p1, p2)
	-- upvalues: Map (copy)
	local Entry = Map[self.userCFrame][p1]
	
	if not Entry then return end
	local Offset = Entry.offset
	local MoveOffset = Entry.moveOffset
	
	if Offset and MoveOffset then
		local ScaledOffset = CFrame.new(Offset.p * self.scale) * (Offset - Offset.p)
		local ScaledMoveOffset = CFrame.new(MoveOffset.p * self.scale) * (MoveOffset - MoveOffset.p)
		local Part = self.parts[p1]
		
		if Part then
			local Mesh = Part:FindFirstChild("Mesh")
			local Weld = Part:FindFirstChild("Weld")
			
			if Weld then
				if p2 then
					Part.CFrame = self.origin.CFrame * ScaledOffset * ScaledMoveOffset
					Weld.C0 = ScaledOffset * ScaledMoveOffset
				else
					Part.CFrame = self.origin.CFrame * ScaledOffset
					Weld.C0 = ScaledOffset
				end
			end
			if Mesh then
				if p2 then
					Mesh.VertexColor = Vector3.new(0.5, 0.5, 0.5)
					
					return
				end
				Mesh.VertexColor = Vector3.new(1, 1, 1)
			end
		end
	end
end

function Module:setTriggerState(Z: number)
	-- upvalues: Map (copy)
	local Offset = Map[self.userCFrame].Trigger.offset
	local ScaledOffset = CFrame.new(Offset.p * self.scale) * (Offset - Offset.p)
	local Trigger = self.parts.Trigger
	local Weld = Trigger:FindFirstChild("Weld")
	
	if Weld then
		local ScaledScale = Vector3.new(0, 0.05000000074505806, 0.02500000037252903) * self.scale
		local ScaledScaledOffset = ScaledOffset * CFrame.new(ScaledScale) * CFrame.Angles(Z * 0.3490658503988659 + 0, 0, 0) * CFrame.new(-ScaledScale)
		Trigger.CFrame = self.origin.CFrame * ScaledScaledOffset
		Weld.C0 = ScaledScaledOffset
	end
end

function Module:setStickState(Position)
	-- upvalues: Map (copy)
	local Offset = Map[self.userCFrame].Stick.offset
	local ScaledOffset = CFrame.new(Offset.p * self.scale) * (Offset - Offset.p)
	local Stick = self.parts.Stick
	local Weld = Stick:FindFirstChild("Weld")
	
	if Weld then
		local ScaledScale = Vector3.new(-0.0007999999797903001, -0.026900000870227814, 0.0013000000035390258) * self.scale
		local ScaledScaledOffset = ScaledOffset * CFrame.new(ScaledScale) * CFrame.Angles(Position.Y * 0.3490658503988659 + 0, 0, Position.X * 0.3490658503988659 + 0) * CFrame.new(-ScaledScale)
		Stick.CFrame = self.origin.CFrame * ScaledScaledOffset
		Weld.C0 = ScaledScaledOffset
	end
end

function Module:onInputPositionChanged(Input)
	if self.userCFrame == Enum.UserCFrame.RightHand and Input.KeyCode == Enum.KeyCode.ButtonR2 or self.userCFrame == Enum.UserCFrame.LeftHand and Input.KeyCode == Enum.KeyCode.ButtonL2 then
		self:setTriggerState(Input.Position.Z)
		
		return
	end
	if self.userCFrame == Enum.UserCFrame.RightHand and Input.KeyCode == Enum.KeyCode.Thumbstick2 or self.userCFrame == Enum.UserCFrame.LeftHand and Input.KeyCode == Enum.KeyCode.Thumbstick1 then
		self:setStickState(Input.Position)
	end
end

function Module:onButtonInputChanged(Input, p1)
	-- upvalues: Map1 (copy)
	if self.userCFrame == Enum.UserCFrame.LeftHand and Input.KeyCode == Enum.KeyCode.ButtonL1 or self.userCFrame == Enum.UserCFrame.RightHand and Input.KeyCode == Enum.KeyCode.ButtonR1 or self.userCFrame == Enum.UserCFrame.LeftHand and Input.KeyCode == Enum.KeyCode.ButtonL3 or self.userCFrame == Enum.UserCFrame.RightHand and Input.KeyCode == Enum.KeyCode.ButtonR3 or self.userCFrame == Enum.UserCFrame.LeftHand and Input.KeyCode == Enum.KeyCode.ButtonSelect or self.userCFrame == Enum.UserCFrame.RightHand and Input.KeyCode == Enum.KeyCode.ButtonStart or Input.KeyCode == Enum.KeyCode.ButtonA or Input.KeyCode == Enum.KeyCode.ButtonB or Input.KeyCode == Enum.KeyCode.ButtonX or Input.KeyCode == Enum.KeyCode.ButtonY then
		self:setButtonState(Map1[Input.KeyCode], p1)
	end
end

function Module:onInputBegan(Input)
	self:onButtonInputChanged(Input, true)
end

function Module:onInputChanged(Input)
	self:onInputPositionChanged(Input)
end

function Module:onInputEnded(Input)
	self:onInputPositionChanged(Input)
	self:onButtonInputChanged(Input, false)
end

function Module:onTouchpadModeChanged(_, _) end

function Module:destroy()
	self.model:Destroy()
end

function Module.getButtonPart(p1, p2)
	-- upvalues: Map1 (copy)
	local Entry = Map1[p2]
	
	return if Entry then p1.parts[Entry] else nil
end

return Module