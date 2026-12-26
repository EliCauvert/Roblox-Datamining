-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("ChatUIPrimitives").Parent.React)
local Context = ReactModule.createContext(nil)

return {
	Context = Context,
	useObservingUserId = function()
		-- upvalues: ReactModule (copy), Context (copy)
		return ReactModule.useContext(Context)
	end
}