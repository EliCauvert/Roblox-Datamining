-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local CreateFunction = require(script:FindFirstAncestor("VrCommon").Parent.AppCommonLib).Create
local Granite = Enum.Material.Granite
local Module = {}
Module.__index = Module

function Module.new(UserCFrame)
	-- upvalues: Module (copy), CreateFunction (copy), Granite (copy)
	local Meta = setmetatable({}, Module)
	Meta.userCFrame = UserCFrame
	Meta.model = CreateFunction("Model")({ Name = "RiftController", Archivable = false })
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
	Meta.parts = {}
	local Parent = CreateFunction("Part")({
		Name = "body",
		Anchored = true,
		Size = Vector3.new(0.05000000074505806, 0.05000000074505806, 0.05000000074505806),
		Transparency = 0.25,
		CanCollide = false,
		CanQuery = false,
		CanTouch = false,
		Parent = Meta.model,
		Material = Granite,
		CFrame = Meta.origin.CFrame
	})
	Meta.mesh = CreateFunction("SpecialMesh")({
		Name = "Mesh",
		TextureId = "rbxassetid://9597123835",
		Scale = Vector3.new(0.03200000151991844, 0.03200000151991844, 0.03200000151991844),
		Parent = Parent,
		MeshId = if UserCFrame == Enum.UserCFrame.LeftHand then "rbxassetid://9597097835" else "rbxassetid://9597101144"
	})
	local _ = CreateFunction("Weld")({
		Name = "Weld",
		Parent = Parent,
		Part0 = Meta.origin,
		Part1 = Parent
	})
	Meta.parts.body = Parent
	Meta.model.PrimaryPart = Meta.origin
	
	return Meta
end

function Module:setCFrame(Scale)
	self.model:SetPrimaryPartCFrame(Scale * CFrame.Angles(0.3490658503988659, 0, 0) * CFrame.new(0, -0.03, 0.06))
end

function Module:setCFrameAndScale(Scale, Scale1: number)
	self.model:SetPrimaryPartCFrame(Scale * CFrame.Angles(0.3490658503988659, 0, 0) * CFrame.new(0, -0.03 * Scale1, 0.06 * Scale1))
	self.mesh.Scale = Vector3.new(0.03200000151991844, 0.03200000151991844, 0.03200000151991844) * Scale1
end

function Module:onButtonInputChanged(_, _) end

function Module:onInputBegan(p1)
	self:onButtonInputChanged(p1, true)
end

function Module:onInputChanged(_) end

function Module:onInputEnded(p1)
	self:onButtonInputChanged(p1, false)
end

function Module:onTouchpadModeChanged(_, _) end

return Module