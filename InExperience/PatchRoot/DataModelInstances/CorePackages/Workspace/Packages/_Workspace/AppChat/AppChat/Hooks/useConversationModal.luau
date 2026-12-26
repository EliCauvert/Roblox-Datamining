-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("AppChat").Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState

return function(Callback, p1)
	-- upvalues: ReactModule (copy), SignalsModule (copy), UseSignalStateFunction (copy)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), p1 (copy), Callback (copy)
		return SignalsModule.createComputed(function(p2)
			-- upvalues: p1 (upval), Callback (upval)
			return if p1 then Callback(p2)[p1] else nil
		end)
	end, { Callback, p1 })
	UseSignalStateFunction(UseMemoResult)
	
	return UseMemoResult(false)
end