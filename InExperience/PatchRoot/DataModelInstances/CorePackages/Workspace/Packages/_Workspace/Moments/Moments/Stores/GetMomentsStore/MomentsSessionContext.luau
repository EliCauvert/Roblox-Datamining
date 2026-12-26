-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ReactModule = require(script:FindFirstAncestor("Moments").Parent.React)
local _ = require(script.Parent.createMomentsStore)
local ParentModule = require(script.Parent)
local Context = ReactModule.createContext(nil)

return {
	MomentsSessionContext = Context,
	useMomentsSession = function()
		-- upvalues: ReactModule (copy), Context (copy), ParentModule (copy)
		local UseContextResult = ReactModule.useContext(Context)
		
		if UseContextResult == nil then
			return ParentModule()
		else
			return UseContextResult
		end
	end
}