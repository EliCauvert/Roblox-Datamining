-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local v1 = nil

return function()
	-- upvalues: v1 (ref)
	pcall(function()
		-- upvalues: v1 (upval)
		if v1 == nil then
			local HapticEffect = Instance.new("HapticEffect")
			HapticEffect.Type = Enum.HapticEffectType.UIClick
			HapticEffect.Position = Vector3.new(0, 0, 0)
			HapticEffect.Radius = 100
			HapticEffect.Parent = workspace
			v1 = HapticEffect
		end
		v1:Play()
	end)
end