local ReactModule = require(script:FindFirstAncestor("ChatUIPrimitives").Parent.React)
local Context = ReactModule.createContext({})

return {
	Context = Context,
	useOnThreadActivated = function()
		-- upvalues: ReactModule (copy), Context (copy)
		return ReactModule.useContext(Context).onThreadActivated
	end
}