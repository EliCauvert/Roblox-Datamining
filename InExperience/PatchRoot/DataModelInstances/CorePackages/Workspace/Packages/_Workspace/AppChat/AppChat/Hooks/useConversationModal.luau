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