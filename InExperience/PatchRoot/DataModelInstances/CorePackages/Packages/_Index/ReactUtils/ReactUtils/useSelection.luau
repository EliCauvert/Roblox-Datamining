-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ReactUtils = script:FindFirstAncestor("ReactUtils")
local ReactModule = require(ReactUtils.Parent.React)
local UseEventConnectionModule = require(ReactUtils.useEventConnection)

return function(p1)
	-- upvalues: ReactModule (copy), UseEventConnectionModule (copy)
	local p2 = p1 or game:GetService("Selection")
	local UseStateResult, UseStateResult2 = ReactModule.useState(function()
		-- upvalues: p2 (copy)
		return p2:Get()
	end)
	UseEventConnectionModule(p2.SelectionChanged, function()
		-- upvalues: UseStateResult2 (copy), p2 (copy)
		UseStateResult2(p2:Get())
	end, {})
	
	return UseStateResult
end