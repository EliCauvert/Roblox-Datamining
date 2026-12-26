-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local function hideHumanoid(Humanoid) --[[ Line: 8 | Recovered 2 calls inlined by the compiler ]]
	Humanoid.NameOcclusion = Enum.NameOcclusion.OccludeAll
	Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
	Humanoid.NameDisplayDistance = 0
end

return function(Humanoid: Humanoid)
	-- upvalues: hideHumanoid (copy)
	if Humanoid:IsA("Humanoid") then
		hideHumanoid(Humanoid)
	end
	for _, Humanoid1 in Humanoid:GetDescendants() do
		if Humanoid1:IsA("Humanoid") then
			hideHumanoid(Humanoid1)
		end
	end
end