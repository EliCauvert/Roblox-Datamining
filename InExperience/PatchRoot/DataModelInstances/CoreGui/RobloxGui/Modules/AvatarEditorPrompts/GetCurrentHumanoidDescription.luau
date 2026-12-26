-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Players = game:GetService("Players")
local PromiseModule = require(game:GetService("CorePackages").Packages.Promise)

return function()
	-- upvalues: PromiseModule (copy), Players (copy)
	return PromiseModule.new(function(Callback: (any) -> (), Callback1: () -> ())
		-- upvalues: Players (upval)
		local Success, Result = pcall(function()
			-- upvalues: Players (upval)
			return Players:GetHumanoidDescriptionFromUserIdAsync(Players.LocalPlayer.UserId)
		end)
		
		if Success then
			Callback(Result)
		else
			Callback1()
		end
	end)
end