-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.8ms ]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local GuiService = game:GetService("GuiService")
local Module = {
	initStarted = false,
	TestModel = nil,
	hrp = nil,
	humanoid = nil,
	player = nil
}

function Module.Init()
	-- upvalues: Module (copy), Players (copy), RunService (copy)
	if Module.initStarted then return end
	Module.initStarted = true
	local PlayersLocalPlayerNotFound = Module.WaitForExpression(function()
		-- upvalues: Players (upval)
		return Players.LocalPlayer
	end, 10, "Players.LocalPlayer not found")
	Module.player = PlayersLocalPlayerNotFound
	
	if PlayersLocalPlayerNotFound.Character == nil and RunService:IsServer() then
		PlayersLocalPlayerNotFound:LoadCharacterAsync()
	end
	Module.WaitForExpression(function()
		-- upvalues: PlayersLocalPlayerNotFound (copy)
		return PlayersLocalPlayerNotFound.Character
	end, 10, "LocalPlayer.Character not found")
	Module.hrp = PlayersLocalPlayerNotFound.Character:WaitForChild("HumanoidRootPart")
	Module.humanoid = PlayersLocalPlayerNotFound.Character:WaitForChild("Humanoid")
	
	if Module.TestModel == nil then
		Module.TestModel = Instance.new("Model")
		Module.TestModel.Name = "_TestContainer"
		Module.TestModel.Parent = workspace
	end
	Module.PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
end

function Module.AddInstance(p1)
	-- upvalues: Module (copy)
	local NewInstance = Instance.new(p1)
	NewInstance.Parent = Module.TestModel
	
	return NewInstance
end

function Module.CleanUpAfterTest()
	-- upvalues: Module (copy)
	Module.TestModel:ClearAllChildren()
end

function Module.SetCameraFOV(FieldOfView)
	workspace.CurrentCamera.FieldOfView = FieldOfView
end

function Module.IsPartOnscreen(p1)
	local _, OnScreen = workspace.CurrentCamera:WorldToViewportPoint(p1.Position)
	
	return OnScreen
end

function Module.GetPartViewportPixelPosition(Adornee): Vector2
	local ViewportPosition, _ = workspace.CurrentCamera:WorldToViewportPoint(Adornee.Position)
	
	return Vector2.new(ViewportPosition.x, ViewportPosition.y)
end

function Module.MovePlayerToPosition(p1)
	-- upvalues: Module (copy)
	if Module.hrp ~= nil then
		Module.hrp.CFrame = CFrame.new() + p1 + Vector3.new(0, 1 + Module.humanoid.HipHeight, 0)
	end
end

function Module.SetPlayerCamera(Y, Scale)
	-- upvalues: Module (copy)
	local Head = Module.player.Character:WaitForChild("Head", 10)
	local PositionDelta = CFrame.new(Vector3.new(), Y) + Head.Position - Scale * Y.Unit
	local CurrentCamera = workspace.CurrentCamera
	CurrentCamera.CameraType = Enum.CameraType.Scriptable
	CurrentCamera.CFrame = PositionDelta
end

function Module.WaitNFrames(p1)
	-- upvalues: RunService (copy)
	for _ = 1, p1 do
		RunService.RenderStepped:Wait()
	end
end

function Module.WaitWallTime(A: number)
	-- upvalues: Module (copy)
	local CurrentTime = tick()
	
	if A > 2 then
		warn("Requested wait time too long, waiting 2s")
		A = 2
	end
	while true do
		if A < tick() - CurrentTime then return end
		Module.WaitNFrames(1)
	end
end

function Module.WaitGameTime(p2)
	-- upvalues: RunService (copy)
	local Time, _ = RunService.Stepped:Wait()
	local Time1 = Time
	while Time1 - Time < p2 do
		local _
		Time1, _ = RunService.Stepped:Wait()
	end
end

function Module.WaitForExpression(Callback, p3, p4)
	-- upvalues: Module (copy)
	local CurrentTime = tick()
	local CallbackResult = Callback()
	while not CallbackResult and tick() - CurrentTime < p3 do
		Module.WaitNFrames(1)
		CallbackResult = Callback()
	end
	if not CallbackResult then
		error(p4)
	end
	return CallbackResult
end

function Module.GetCornersOfBillboardGui(Frame: Frame)
	-- upvalues: Module (copy), GuiService (copy)
	local PartViewportPixelPosition = Module.GetPartViewportPixelPosition(Frame.Adornee)
	local _Vector2 = Vector2.new(Frame.SizeOffset.x * Frame.AbsoluteSize.x, Frame.SizeOffset.y * Frame.AbsoluteSize.y)
	local NewPartViewportPixelPosition: Vector2 = PartViewportPixelPosition - GuiService:GetGuiInset() + _Vector2
	local AbsoluteSize: number = Frame.AbsoluteSize
	
	return {
		center = NewPartViewportPixelPosition,
		topLeft = NewPartViewportPixelPosition - AbsoluteSize / 2 + Vector2.new(1, 1),
		topRight = NewPartViewportPixelPosition + Vector2.new(AbsoluteSize.x / 2 - 1, -AbsoluteSize.y / 2 + 1),
		bottomRight = NewPartViewportPixelPosition + Vector2.new(AbsoluteSize.x / 2 - 1, AbsoluteSize.y / 2 - 1),
		bottomLeft = NewPartViewportPixelPosition + Vector2.new(-AbsoluteSize.x / 2 + 1, AbsoluteSize.y / 2 - 1)
	}
end

return Module