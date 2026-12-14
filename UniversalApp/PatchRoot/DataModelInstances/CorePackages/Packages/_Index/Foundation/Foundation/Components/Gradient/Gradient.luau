local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local _ = require(script:FindFirstAncestor("Foundation").Parent.React)

local function Gradient(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), Gradient (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(3, Gradient)
	local Rotation: number = if p1.fillDirection == Enum.FillDirection.Vertical then 90 else 0
	local CgResultEntry = CgResult[3]
	
	if CgResult[1] ~= p1.top or CgResult[2] ~= Rotation then
		CgResultEntry = ReactCompilerRuntimeModule.el("UIGradient", {
			Rotation = Rotation,
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, if p1.top then 0 else 1),
				NumberSequenceKeypoint.new(0.5, if p1.top then 0 else 1),
				NumberSequenceKeypoint.new(0.50001, if p1.top then 1 else 0),
				NumberSequenceKeypoint.new(1, if p1.top then 1 else 0)
			})
		}, nil, ReactCompilerRuntimeModule.PK)
		CgResult[1] = p1.top
		CgResult[2] = Rotation
		CgResult[3] = CgResultEntry
	end
	return CgResultEntry
end

ReactCompilerRuntimeModule.am(Gradient, { "fillDirection", "top" })

return Gradient