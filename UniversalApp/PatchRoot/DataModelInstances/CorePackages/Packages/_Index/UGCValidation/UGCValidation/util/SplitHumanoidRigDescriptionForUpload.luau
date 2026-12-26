-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local ConstantsModule = require(script.Parent.Parent.Constants)

return {
	fixUploadInstance = function(Object)
		-- upvalues: ConstantsModule (copy)
		local HumanoidRigDescription = Object:FindFirstChildWhichIsA("HumanoidRigDescription")
		
		if not HumanoidRigDescription then return end
		for _, R15BodyPart in ConstantsModule.R15_BODY_PARTS do
			local Child = Object:FindFirstChild(R15BodyPart)
			
			if Child then
				local HumanoidRigDescription1 = Child:FindFirstChildWhichIsA("HumanoidRigDescription")
				local HumanoidRigDescription2 = nil
				
				if HumanoidRigDescription1 == nil then
					HumanoidRigDescription2 = Instance.new("HumanoidRigDescription")
					HumanoidRigDescription2.Parent = Child
				else
					HumanoidRigDescription2 = HumanoidRigDescription1
				end
				if Child.Name == "LowerTorso" then
					HumanoidRigDescription2.OriginOffset = HumanoidRigDescription.OriginOffset
				end
				for _, ContainedJointLabel in HumanoidRigDescription2:GetContainedJointLabels(R15BodyPart) do
					local Joint = HumanoidRigDescription:GetJoint(ContainedJointLabel)
					
					if Joint then
						if Joint:IsA("AnimationConstraint") then
							if not Joint.Attachment0 or not Joint.Attachment0:IsDescendantOf(Child) then
								if Joint.Attachment1 and Joint.Attachment1:IsDescendantOf(Child) then
									HumanoidRigDescription2:SetJoint(ContainedJointLabel, Joint.Attachment1)
								else
									continue
								end
							else
								HumanoidRigDescription2:SetJoint(ContainedJointLabel, Joint.Attachment0)
							end
						else
							HumanoidRigDescription2:SetJoint(ContainedJointLabel, Joint)
						end
						HumanoidRigDescription2:SetTposeAdjustment(ContainedJointLabel, HumanoidRigDescription:GetTposeAdjustment(ContainedJointLabel))
						HumanoidRigDescription2:SetJointSize(ContainedJointLabel, HumanoidRigDescription:GetJointSize(ContainedJointLabel))
						HumanoidRigDescription2:SetJointRangeMin(ContainedJointLabel, HumanoidRigDescription:GetJointRangeMin(ContainedJointLabel))
						HumanoidRigDescription2:SetJointRangeMax(ContainedJointLabel, HumanoidRigDescription:GetJointRangeMax(ContainedJointLabel))
					end
				end
			end
		end
		local LeftHand = Object:FindFirstChild("LeftHand")
		local RightHand = Object:FindFirstChild("RightHand")
		
		for _, DigitsRigDescription in HumanoidRigDescription:GetChildren() do
			if DigitsRigDescription:IsA("DigitsRigDescription") then
				if DigitsRigDescription.Side == Enum.DigitsRigDescriptionSide.Left and LeftHand then
					DigitsRigDescription:Clone().Parent = LeftHand
				elseif DigitsRigDescription.Side == Enum.DigitsRigDescriptionSide.Right and RightHand then
					DigitsRigDescription:Clone().Parent = RightHand
				end
			end
		end
	end
}