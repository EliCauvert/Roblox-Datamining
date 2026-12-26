-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = require(script.Parent.Parent.Types)

return function(Object)
	return function(_)
		-- upvalues: Object (copy)
		local ObjectClone = Object:Clone()
		local Humanoid = ObjectClone:FindFirstChildOfClass("Humanoid")
		
		return {
			model = ObjectClone,
			humanoid = Humanoid,
			animator = if Humanoid then Humanoid:FindFirstChildOfClass("Animator") else nil
		}
	end
end