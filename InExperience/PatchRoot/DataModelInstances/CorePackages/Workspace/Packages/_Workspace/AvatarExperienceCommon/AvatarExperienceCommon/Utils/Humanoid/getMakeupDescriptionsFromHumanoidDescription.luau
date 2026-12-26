-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

return function(Object)
	local MakeupDescriptions = {}
	
	for _, MakeupDescription in Object:GetChildren() do
		if MakeupDescription:IsA("MakeupDescription") then
			table.insert(MakeupDescriptions, MakeupDescription)
		end
	end
	return MakeupDescriptions
end