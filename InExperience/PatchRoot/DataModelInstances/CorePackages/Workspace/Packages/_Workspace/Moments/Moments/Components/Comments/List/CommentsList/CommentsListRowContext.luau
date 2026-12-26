-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local _ = require(Parent.Foundation)
local _ = require(Parent.MomentsTypes)
local ReactModule = require(Parent.React)
local Context = ReactModule.createContext(nil)

return {
	CommentsListRowContext = Context,
	useCommentsListRow = function()
		-- upvalues: ReactModule (copy), Context (copy)
		local UseContextResult = ReactModule.useContext(Context)
		assert(UseContextResult ~= nil, "Comments list rows must render inside CommentsListRowContext")
		
		return UseContextResult
	end
}