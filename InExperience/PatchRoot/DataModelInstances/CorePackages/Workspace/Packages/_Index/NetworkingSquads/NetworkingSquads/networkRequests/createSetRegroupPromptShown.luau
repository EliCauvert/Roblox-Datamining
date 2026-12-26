-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local SquadUrlModule = require(script.Parent.Parent.SQUAD_URL)
local _ = require(script.Parent.Parent.networkingSquadTypes)

return function(p1)
	-- upvalues: SquadUrlModule (copy)
	return (p1.roduxNetworking.POST("SetRegroupPromptShown", function(Callback, p2)
		-- upvalues: SquadUrlModule (upval)
		return Callback(SquadUrlModule):path("group-up"):path("v1"):path("set-regroup-prompt-shown"):body({ groupUpId = p2.groupUpId })
	end))
end