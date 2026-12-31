local ReactModule = require(script:FindFirstAncestor("ChatUIPrimitives").Parent.React)
local _ = require(script.Parent.Parent.Types)
local Context = ReactModule.createContext({})

return {
	Context = Context,
	useOnReactionToggled = function()
		-- upvalues: ReactModule (copy), Context (copy)
		return ReactModule.useContext(Context).onReactionToggled
	end,
	useReactionOptions = function()
		-- upvalues: ReactModule (copy), Context (copy)
		return ReactModule.useContext(Context).reactionOptions
	end,
	useCanAddReactions = function(): boolean
		-- upvalues: ReactModule (copy), Context (copy)
		return ReactModule.useContext(Context).canAddReactions ~= false
	end
}