-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("Foundation").Parent
local DashModule = require(Parent.Dash)
local ReactModule = require(Parent.React)
local None = DashModule.None
local Context = ReactModule.createContext(None)

return {
	Provider = Context.Provider,
	useStyleSheet = function()
		-- upvalues: ReactModule (copy), Context (copy), None (copy)
		local UseContextResult = ReactModule.useContext(Context)
		
		return if UseContextResult == None then nil else UseContextResult
	end
}