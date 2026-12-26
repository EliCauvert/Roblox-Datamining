-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)

return function(p1, p2)
	-- upvalues: ReactModule (copy), SignalsModule (copy)
	local UseMemoResult, UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), p1 (copy), p2 (copy)
		return SignalsModule.createSignal(p1, p2)
	end, {})
	
	return UseMemoResult, UseMemoResult2
end