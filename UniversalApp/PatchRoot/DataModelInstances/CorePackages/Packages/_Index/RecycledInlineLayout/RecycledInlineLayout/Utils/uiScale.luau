-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return function(Parent): number
	local ScaledScale = 1
	local Parent1 = Parent
	while Parent1 ~= nil and not Parent1:IsA("LayerCollector") do
		local UIScale = Parent1:FindFirstChildWhichIsA("UIScale")
		
		if UIScale ~= nil then
			ScaledScale *= UIScale.Scale
		end
		Parent1 = Parent1.Parent
	end
	return ScaledScale
end