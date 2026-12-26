-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return function()
	if game:GetEngineFeature("FilePickerServiceEnabled") then
		return game:GetService("FilePickerService")
	else
		return nil
	end
end