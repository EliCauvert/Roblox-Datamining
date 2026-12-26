-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local _ = require(Parent.React)
local ReactIsModule = require(Parent.ReactIs)
local _ = require(Foundation.Components.Types)

return function(p1, p2)
	-- upvalues: ReactIsModule (copy)
	if ReactIsModule.isBinding(p1) then
		return p1:map(function(p3)
			-- upvalues: p2 (copy)
			return p3[p2]
		end)
	else
		return p1[p2]
	end
end