-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local RunService = game:GetService("RunService")
local VRService = game:GetService("VRService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local CorePackages = game:GetService("CorePackages")
local Workspace1 = game:GetService("Workspace")
local GenerateDummyModule = require(script.Parent.Parent.Utility.GenerateDummy)
local CurrentCamera = workspace.CurrentCamera
local FIntSafetyBubbleRadius = require(CorePackages.Workspace.Packages.VrCommon).FIntSafetyBubbleRadius
local ScaledFIntSafetyBubbleTransparencyPercent = require(CorePackages.Workspace.Packages.VrCommon).FIntSafetyBubbleTransparencyPercent * 0.01
local IsNotVRSafetyBubbleModeMatch = true
local Largest = math.max(FIntSafetyBubbleRadius * CurrentCamera.HeadScale, 0.1)
local Character = nil

function initDummy()
	-- upvalues: Character (ref), GenerateDummyModule (copy), Workspace1 (copy)
	Character = GenerateDummyModule(Vector3.new(0, 8.800000190734863, -50.5), Vector3.new(0, 180, 0))
	Character.Parent = Workspace1
end

local function calculateTransparency(_, IsNotVRSafetyBubbleModeMatch): number
	-- upvalues: VRService (copy), CurrentCamera (copy), Character (ref), Largest (copy), ScaledFIntSafetyBubbleTransparencyPercent (copy)
	if IsNotVRSafetyBubbleModeMatch then
		local UserCFrame = VRService:GetUserCFrame(Enum.UserCFrame.Head)
		local Distance: number = ((CurrentCamera.CFrame * UserCFrame).Position - Character.HumanoidRootPart.Position).Magnitude
		local ScaledLargest = Largest * 0.75
		
		return (math.clamp(if Distance < ScaledLargest then ScaledFIntSafetyBubbleTransparencyPercent else (1 - (Distance - ScaledLargest) / (Largest - ScaledLargest)) * ScaledFIntSafetyBubbleTransparencyPercent, 0, 1))
	else
		return 0
	end
end

function EnableSafetyBubbleDummy()
	-- upvalues: Character (ref), UserGameSettings (copy), IsNotVRSafetyBubbleModeMatch (ref), calculateTransparency (copy), RunService (copy)
	initDummy()
	RunService.Stepped:Connect(function()
		-- upvalues: Character (upval), UserGameSettings (upval), IsNotVRSafetyBubbleModeMatch (upval), calculateTransparency (upval)
		local Children = Character:GetChildren()
		IsNotVRSafetyBubbleModeMatch = UserGameSettings.VRSafetyBubbleMode ~= Enum.VRSafetyBubbleMode.Anyone
		
		for _, Player in ipairs(game:GetService("Players"):GetPlayers()) do
			if Player.Character then
				local Transparency = calculateTransparency(Player, IsNotVRSafetyBubbleModeMatch)
				Character.Head.Face.Transparency = Transparency
				
				for i = 1, #Children do
					if Children[i]:IsA("Part") then
						Children[i].Transparency = Transparency
					end
				end
			end
		end
	end)
end

return EnableSafetyBubbleDummy