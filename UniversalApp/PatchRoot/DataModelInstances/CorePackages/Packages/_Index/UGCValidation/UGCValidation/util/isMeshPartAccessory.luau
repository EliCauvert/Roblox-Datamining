-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(Accessory: Accessory): boolean
	if Accessory:IsA("Accessory") then
		local Handle = Accessory:FindFirstChild("Handle")
		
		if Handle and Handle:IsA("MeshPart") then
			return true
		end
	end
	return false
end