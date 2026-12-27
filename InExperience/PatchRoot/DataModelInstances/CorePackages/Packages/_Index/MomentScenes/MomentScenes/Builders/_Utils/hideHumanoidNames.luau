local function _(p1)
	p1.NameOcclusion = Enum.NameOcclusion.OccludeAll
	p1.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
	p1.NameDisplayDistance = 0
end

return function(Humanoid: Humanoid)
	if Humanoid:IsA("Humanoid") then
		Humanoid.NameOcclusion = Enum.NameOcclusion.OccludeAll
		Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
		Humanoid.NameDisplayDistance = 0
	end
	for _, Humanoid1 in Humanoid:GetDescendants() do
		if Humanoid1:IsA("Humanoid") then
			Humanoid1.NameOcclusion = Enum.NameOcclusion.OccludeAll
			Humanoid1.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
			Humanoid1.NameDisplayDistance = 0
		end
	end
end