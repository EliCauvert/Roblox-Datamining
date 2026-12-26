-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script:FindFirstAncestor("MomentsCommon").Parent
local ReactModule = require(Parent.React)
local StoreContext = require(Parent.RoactRodux).StoreContext

return function()
	-- upvalues: ReactModule (copy), StoreContext (copy)
	local UseContextResult = ReactModule.useContext(StoreContext)
	assert(UseContextResult, "useDispatch and useSelector can only be called from a descendant of the Rodux Store Provider")
	
	return UseContextResult
end