-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

game:DefineFastFlag("LuaAppEnableDataModelStreamForConsoles", false)

return function()
	local List = { "ws://localhost:5051", "ws://10.0.2.2:5051" }
	
	if game:GetFastFlag("LuaAppEnableDataModelStreamForConsoles") then
		table.insert(List, "ws://10.110.101.185:5051")
	end
	return List
end