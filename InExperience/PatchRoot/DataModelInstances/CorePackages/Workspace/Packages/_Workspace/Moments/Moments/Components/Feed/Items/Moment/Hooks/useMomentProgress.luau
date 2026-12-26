-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local SignalsModule = require(script:FindFirstAncestor("Moments").Parent.Signals)
local MomentContextModule = require(script.Parent.Parent.MomentContext)
local Config = { time = 0, duration = 0, ratio = 0 }

return function()
	-- upvalues: MomentContextModule (copy), SignalsModule (copy), Config (copy)
	local UseMomentResult = MomentContextModule.useMoment()
	
	return (SignalsModule.createComputed(function(p1)
		-- upvalues: UseMomentResult (copy), Config (upval)
		local Controller = UseMomentResult.controller
		
		if Controller == nil then
			return Config
		else
			local Position = Controller.getPosition(p1)
			local Duration: number = Controller.getState(p1).duration
			
			return if Duration <= 0 then Config else {
				time = Position,
				duration = Duration,
				ratio = Position / Duration
			}
		end
	end))
end