-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.2ms ]]

return function()
	local CurrentCamera = workspace.CurrentCamera
	
	return if CurrentCamera then CurrentCamera.ViewportSize else nil
end