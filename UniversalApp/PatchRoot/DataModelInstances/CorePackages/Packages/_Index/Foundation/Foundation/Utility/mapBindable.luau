-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local _ = require(Parent.React)
local ReactIsModule = require(Parent.ReactIs)
local _ = require(Foundation.Components.Types)

return function(p1, Callback)
	-- upvalues: ReactIsModule (copy)
	if ReactIsModule.isBinding(p1) then
		return p1:map(Callback)
	else
		return Callback(p1)
	end
end