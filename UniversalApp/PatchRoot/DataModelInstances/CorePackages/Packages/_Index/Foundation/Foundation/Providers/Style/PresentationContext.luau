-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ColorNamespaceModule = require(Foundation.Enums.ColorNamespace)
local ReactModule = require(Parent.React)
local Context = ReactModule.createContext({
	isIconSize = false,
	colorNamespace = ColorNamespaceModule.Color
})

return {
	Provider = Context.Provider,
	usePresentationContext = function()
		-- upvalues: ReactModule (copy), Context (copy)
		return ReactModule.useContext(Context)
	end
}