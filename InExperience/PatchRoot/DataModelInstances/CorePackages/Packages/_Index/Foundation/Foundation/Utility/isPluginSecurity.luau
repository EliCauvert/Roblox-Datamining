-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local WrappersModule = require(script:FindFirstAncestor("Foundation").Utility.Wrappers)

return function()
	-- upvalues: WrappersModule (copy)
	local CoreGui = WrappersModule.Services.CoreGui
	local Success, _ = pcall(function()
		-- upvalues: CoreGui (copy)
		local _ = CoreGui:GetChildren()
	end)
	
	return Success
end