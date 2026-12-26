-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ReactModule = require(game:GetService("CorePackages").Packages.React)
local Players = game:GetService("Players")

return function()
	-- upvalues: ReactModule (copy), Players (copy)
	return ReactModule.useMemo(function()
		-- upvalues: Players (upval)
		local LocalPlayer = Players.LocalPlayer
		while not LocalPlayer do
			Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
			LocalPlayer = Players.LocalPlayer
		end
		assert(LocalPlayer ~= nil)
		
		return LocalPlayer
	end)
end