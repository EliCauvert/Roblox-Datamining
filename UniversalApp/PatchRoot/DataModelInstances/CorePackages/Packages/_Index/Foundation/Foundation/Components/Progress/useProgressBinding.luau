-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local _ = require(Parent.React)
local ReactIsModule = require(Parent.ReactIs)
local _ = require(Foundation.Components.Types)

return function(A: number)
	-- upvalues: ReactIsModule (copy)
	if ReactIsModule.isBinding(A) then
		return A:map(function(A: number): number
			return (math.clamp(A / 100, 0, 1))
		end), A == nil
	else
		return if A == nil then nil else math.clamp(A / 100, 0, 1), A == nil
	end
end