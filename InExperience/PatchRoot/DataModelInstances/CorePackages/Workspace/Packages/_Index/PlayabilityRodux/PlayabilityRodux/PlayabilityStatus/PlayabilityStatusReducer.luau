-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local PlayabilityRodux = script:FindFirstAncestor("PlayabilityRodux")
local Immutable = require(PlayabilityRodux.Parent.AppCommonLib).Immutable
local SetPlayabilityStatusModule = require(PlayabilityRodux.PlayabilityStatus.SetPlayabilityStatus)

return function(p1, p2)
	-- upvalues: SetPlayabilityStatusModule (copy), Immutable (copy)
	local p3 = p1 or {}
	
	if p2.type == SetPlayabilityStatusModule.name then
		p3 = Immutable.JoinDictionaries(p3, p2.playabilityStatus)
	end
	return p3
end