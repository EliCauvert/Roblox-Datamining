-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local GetNextToastCoordinatorModule = require(Moments.Engagement.GetNextToastCoordinator)

return function(p1, p2)
	-- upvalues: ReactModule (copy), SignalsModule (copy), GetNextToastCoordinatorModule (copy)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval)
		local Signal, Signal2 = SignalsModule.createSignal(false)
		
		return { get = Signal, set = Signal2 }
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: UseMemoResult (copy), p2 (copy)
		UseMemoResult.set(p2)
	end, { UseMemoResult, p2 })
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), GetNextToastCoordinatorModule (upval), UseMemoResult (copy)
		if p1 then
			return GetNextToastCoordinatorModule(false).markSurfaceVisible(UseMemoResult.get)
		else
			return nil
		end
	end, { UseMemoResult, p1 })
end