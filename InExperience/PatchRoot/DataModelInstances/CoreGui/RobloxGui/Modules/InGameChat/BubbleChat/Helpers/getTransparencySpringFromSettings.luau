-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local OtterModule = require(game:GetService("CorePackages").Packages.Otter)

return function(p1)
	-- upvalues: OtterModule (copy)
	local TransparencyAnimation = p1.TransparencyAnimation
	
	if TransparencyAnimation.Enabled then
		local Data = {
			dampingRatio = TransparencyAnimation.SpringDampingRatio,
			frequency = TransparencyAnimation.SpringFrequency
		}
		
		return function(p2)
			-- upvalues: OtterModule (upval), Data (copy)
			return OtterModule.spring(p2, Data)
		end
	else
		return OtterModule.instant
	end
end