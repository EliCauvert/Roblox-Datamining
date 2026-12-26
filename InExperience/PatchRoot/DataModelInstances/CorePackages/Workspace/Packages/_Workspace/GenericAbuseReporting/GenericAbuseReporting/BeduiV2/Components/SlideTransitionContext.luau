-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ReactModule = require(script:FindFirstAncestor("GenericAbuseReporting").Parent.React)
local Context = ReactModule.createContext((ReactModule.createBinding(false)))

return {
	Provider = Context.Provider,
	useIsSlideAnimating = function()
		-- upvalues: ReactModule (copy), Context (copy)
		return ReactModule.useContext(Context)
	end
}