local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local _ = require(script.Parent.Parent.groupMessages)

local function _(p1)
	return p1.message.sourceMessageId
end

return function(Callback)
	-- upvalues: ReactModule (copy), SignalsModule (copy), SignalsReactModule (copy)
	return SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), Callback (copy)
		return SignalsModule.createComputed(function(p1)
			-- upvalues: Callback (upval)
			return Callback(p1).message.sourceMessageId
		end)
	end, { Callback })))
end