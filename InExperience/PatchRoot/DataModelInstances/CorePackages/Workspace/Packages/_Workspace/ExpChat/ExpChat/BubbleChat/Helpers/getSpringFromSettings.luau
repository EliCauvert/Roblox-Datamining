-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local OtterModule = require(script:FindFirstAncestor("ExpChat").Parent.Otter)

return function(p1, p2)
	-- upvalues: OtterModule (copy)
	local SizeAnimation = if p2 == "size" then p1.SizeAnimation else p1.TransparencyAnimation
	
	if SizeAnimation.Enabled == false then
		return OtterModule.instant
	else
		local Data = {
			dampingRatio = SizeAnimation.SpringDampingRatio,
			frequency = SizeAnimation.SpringFrequency
		}
		
		return function(p3)
			-- upvalues: OtterModule (upval), Data (copy)
			return OtterModule.spring(p3, Data)
		end
	end
end