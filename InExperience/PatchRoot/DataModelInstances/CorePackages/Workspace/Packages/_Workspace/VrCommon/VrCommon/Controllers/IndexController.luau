-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local Parent = script:FindFirstAncestor("VrCommon").Parent
local OpenXrForWin32EngineFeature = game:GetEngineFeature("OpenXrForWin32")
local CreateFunction = require(Parent.AppCommonLib).Create
local Granite = Enum.Material.Granite
local Scale: vector = if OpenXrForWin32EngineFeature then Vector3.new(3.4000000953674316, 3.4000000953674316, 3.4000000953674316) else Vector3.new(3.5999999046325684, 3.5999999046325684, 3.5999999046325684)
local Module = {}
Module.__index = Module

function Module.new(UserCFrame)
	-- upvalues: Module (copy), CreateFunction (copy), Granite (copy), Scale (copy)
	local Meta = setmetatable({}, Module)
	Meta.userCFrame = UserCFrame
	Meta.model = CreateFunction("Model")({ Name = "IndexController", Archivable = false })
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
		Parent = Parent,
		MeshId = if UserCFrame == Enum.UserCFrame.LeftHand then "rbxassetid://9605099531" else "rbxassetid://9605114549",
		TextureId = if UserCFrame == Enum.UserCFrame.LeftHand then "rbxassetid://9605099774" else "rbxassetid://9605114771",
		Scale = Scale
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
	-- upvalues: OpenXrForWin32EngineFeature (copy)
	if OpenXrForWin32EngineFeature then
		if self.userCFrame == Enum.UserCFrame.RightHand then
			self.model:SetPrimaryPartCFrame(Scale * CFrame.Angles(0.6981317007977318, math.pi, 0) * CFrame.new(-0.1, 0.08, -0.01))
		else
			self.model:SetPrimaryPartCFrame(Scale * CFrame.Angles(0.6981317007977318, math.pi, 0) * CFrame.new(0.1, 0.08, -0.01))
		end
	elseif self.userCFrame == Enum.UserCFrame.RightHand then
		self.model:SetPrimaryPartCFrame(Scale * CFrame.Angles(0.3490658503988659, math.pi, 0) * CFrame.new(-0.1, -0.03, -0.4))
	else
		self.model:SetPrimaryPartCFrame(Scale * CFrame.Angles(0.3490658503988659, math.pi, 0) * CFrame.new(0.1, -0.03, -0.4))
	end
end

function Module:setCFrameAndScale(Scale1, Scale2: number)
	-- upvalues: OpenXrForWin32EngineFeature (copy), Scale (copy)
	local A: number = if self.userCFrame == Enum.UserCFrame.RightHand then 1 else -1
	
	if OpenXrForWin32EngineFeature then
		self.model:SetPrimaryPartCFrame(Scale1 * CFrame.Angles(0.6981317007977318, math.pi, 0) * CFrame.new(-0.1 * Scale2 * A, 0.08 * Scale2, -0.01 * Scale2))
	else
		self.model:SetPrimaryPartCFrame(Scale1 * CFrame.Angles(0.3490658503988659, math.pi, 0) * CFrame.new(-0.1 * Scale2 * A, -0.03 * Scale2, -0.4 * Scale2))
	end
	self.mesh.Scale = Scale * Scale2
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