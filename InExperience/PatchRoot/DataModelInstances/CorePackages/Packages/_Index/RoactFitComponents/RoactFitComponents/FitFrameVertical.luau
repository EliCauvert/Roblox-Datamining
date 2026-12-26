-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script.Parent.Parent
local CryoModule = require(Parent.Cryo)
local RoactModule = require(Parent.Roact)
local FitFrameOnAxisModule = require(script.Parent.FitFrameOnAxis)
local IsRoact17Module = require(script.Parent.isRoact17)

return RoactModule.forwardRef(function(p1, p2)
	-- upvalues: IsRoact17Module (copy), RoactModule (copy), CryoModule (copy), FitFrameOnAxisModule (copy)
	local p3 = p1 or {}
	local Width = p3.width
	local ForwardedRef = if IsRoact17Module() then "forwardedRef" else RoactModule.Ref
	local JoinResult = CryoModule.Dictionary.join(p3, {
		axis = FitFrameOnAxisModule.Axis.Vertical,
		minimumSize = UDim2.new(Width, UDim.new(0, 0)),
		[ForwardedRef] = p2,
		width = CryoModule.None
	})
	
	return RoactModule.createElement(FitFrameOnAxisModule, JoinResult)
end)