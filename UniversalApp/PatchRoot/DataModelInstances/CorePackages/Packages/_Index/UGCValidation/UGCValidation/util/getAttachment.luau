-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(Object, ChildNames)
	local Child = nil
	for _, ChildName in pairs(ChildNames) do
		Child = Object:FindFirstChild(ChildName)
		
		if Child then
			return if Child:IsA("Attachment") then Child else Child
		end
	end
	return nil
end