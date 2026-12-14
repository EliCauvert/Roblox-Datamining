local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local _ = require(Foundation.Parent.React)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)

local function PopoverArrow(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), PopoverArrow (copy), ViewModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(6, PopoverArrow)
	local _UDim2 = UDim2.fromOffset(p1.size, p1.size)
	local CgResultEntry = CgResult[6]
	
	if CgResult[1] ~= p1.ZIndex or CgResult[2] ~= p1.backgroundStyle or CgResult[3] ~= p1.position or CgResult[4] ~= p1.testId or CgResult[5] ~= _UDim2 then
		CgResultEntry = ReactCompilerRuntimeModule.jsx(ViewModule, {
			Rotation = 45,
			tag = "anchor-center-center",
			Size = _UDim2,
			Position = p1.position,
			ZIndex = p1.ZIndex,
			backgroundStyle = p1.backgroundStyle,
			testId = p1.testId
		})
		local BackgroundStyle = p1.backgroundStyle
		local Position = p1.position
		local TestId = p1.testId
		CgResult[1] = p1.ZIndex
		CgResult[2] = BackgroundStyle
		CgResult[3] = Position
		CgResult[4] = TestId
		CgResult[5] = _UDim2
		CgResult[6] = CgResultEntry
	end
	return CgResultEntry
end

ReactCompilerRuntimeModule.am(PopoverArrow, {
	"ZIndex",
	"backgroundStyle",
	"position",
	"size",
	"testId"
})

return PopoverArrow