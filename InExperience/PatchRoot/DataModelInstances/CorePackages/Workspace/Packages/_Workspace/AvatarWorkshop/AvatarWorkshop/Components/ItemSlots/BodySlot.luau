local Players = game:GetService("Players")
local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local ReactModule = require(AvatarWorkshop.Parent.React)
local HumanoidDescriptionAssetsModule = require(AvatarWorkshop.Utils.HumanoidDescriptionAssets)
local FFlagAvatarWorkshopSlotsHeadShapeModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopSlotsHeadShape)
local _Color3 = Color3.fromRGB(218, 203, 173)
local _Color3_1 = Color3.fromRGB(163, 162, 165)

local function createBodyDescription(p1)
	-- upvalues: FFlagAvatarWorkshopSlotsHeadShapeModule (copy), HumanoidDescriptionAssetsModule (copy), _Color3_1 (copy)
	local HumanoidDescription = Instance.new("HumanoidDescription")
	HumanoidDescription.Head = p1.head
	HumanoidDescription.Torso = p1.torso
	HumanoidDescription.RightArm = p1.rightArm
	HumanoidDescription.LeftArm = p1.leftArm
	HumanoidDescription.RightLeg = p1.rightLeg
	HumanoidDescription.LeftLeg = p1.leftLeg
	
	if FFlagAvatarWorkshopSlotsHeadShapeModule and p1.headShape then
		local HeadPartDescription = HumanoidDescriptionAssetsModule.getHeadPartDescription(HumanoidDescription)
		
		if HeadPartDescription then
			HeadPartDescription.HeadShape = p1.headShape
		end
	end
	HumanoidDescription.HeadColor = _Color3_1
	HumanoidDescription.TorsoColor = _Color3_1
	HumanoidDescription.RightArmColor = _Color3_1
	HumanoidDescription.LeftArmColor = _Color3_1
	HumanoidDescription.RightLegColor = _Color3_1
	HumanoidDescription.LeftLegColor = _Color3_1
	
	return HumanoidDescription
end

return function(p1)
	-- upvalues: ReactModule (copy), FFlagAvatarWorkshopSlotsHeadShapeModule (copy), Players (copy), createBodyDescription (copy), _Color3 (copy)
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseRefResult2 = ReactModule.useRef(nil)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(CFrame.new())
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseRefResult (copy), UseRefResult2 (copy)
		if UseRefResult.current then
			UseRefResult.current.CurrentCamera = UseRefResult2.current
		end
	end, {})
	local Head = p1.head
	local Torso = p1.torso
	local RightArm = p1.rightArm
	local LeftArm = p1.leftArm
	local RightLeg = p1.rightLeg
	local LeftLeg = p1.leftLeg
	local HeadShape = if FFlagAvatarWorkshopSlotsHeadShapeModule then p1.headShape else nil
	ReactModule.useEffect(function()
		-- upvalues: Players (upval), createBodyDescription (upval), Head (copy), Torso (copy), RightArm (copy), LeftArm (copy), RightLeg (copy), LeftLeg (copy), HeadShape (copy), UseRefResult1 (copy), UseBindingResult2 (copy)
		local Flag = false
		task.spawn(function()
			-- upvalues: Players (upval), createBodyDescription (upval), Head (upval), Torso (upval), RightArm (upval), LeftArm (upval), RightLeg (upval), LeftLeg (upval), HeadShape (upval), UseRefResult1 (upval), Flag (ref), UseBindingResult2 (upval)
			local Success, Result = pcall(function()
				-- upvalues: Players (upval), createBodyDescription (upval), Head (upval), Torso (upval), RightArm (upval), LeftArm (upval), RightLeg (upval), LeftLeg (upval), HeadShape (upval)
				return Players:CreateHumanoidModelFromDescriptionAsync(createBodyDescription({
					head = Head,
					torso = Torso,
					rightArm = RightArm,
					leftArm = LeftArm,
					rightLeg = RightLeg,
					leftLeg = LeftLeg,
					headShape = HeadShape
				}), Enum.HumanoidRigType.R15)
			end)
			local Result1 = if Success then Result else nil
			local Current = UseRefResult1.current
			
			if not Flag and Current ~= nil then
				Current:ClearAllChildren()
				
				if not Result1 then
					warn("Players:CreateHumanoidModelFromDescriptionAsync error:", Result)
					
					return
				end
				local HumanoidRootPart = Result1:FindFirstChild("HumanoidRootPart")
				
				if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then
					HumanoidRootPart.Anchored = true
				end
				Result1:PivotTo(CFrame.new())
				local Pivot = Result1:GetPivot()
				UseBindingResult2(CFrame.new(Pivot.Position + Pivot.LookVector * 6, Pivot.Position) - vector.create(0, 0.75, 0))
				Result1.Parent = Current
				
				return
			elseif Result1 then
				Result1:Destroy()
			end
		end)
		
		return function()
			-- upvalues: Flag (ref)
			Flag = true
		end
	end, {
		Head, Torso, RightArm, LeftArm, RightLeg, LeftLeg,
		if FFlagAvatarWorkshopSlotsHeadShapeModule then HeadShape or "" else nil
	})
	
	return ReactModule.createElement("ViewportFrame", {
		BackgroundTransparency = 1,
		LightDirection = vector.create(-1, -1, 2),
		Size = UDim2.fromScale(1, 1),
		LightColor = _Color3,
		ref = UseRefResult
	}, {
		WorldModel = ReactModule.createElement("WorldModel", { ref = UseRefResult1 }),
		Camera = ReactModule.createElement("Camera", {
			CameraType = Enum.CameraType.Scriptable,
			CFrame = UseBindingResult,
			ref = UseRefResult2
		})
	})
end