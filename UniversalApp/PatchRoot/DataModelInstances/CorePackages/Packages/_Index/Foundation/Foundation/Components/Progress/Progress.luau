local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local DashModule = require(Parent.Dash)
local ReactModule = require(Parent.React)
local ProgressBarModule = require(script.Parent.ProgressBar)
local ProgressCircleModule = require(script.Parent.ProgressCircle)
local ProgressShapeModule = require(Foundation.Enums.ProgressShape)
local _ = require(Foundation.Enums.ProgressSize)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local _ = require(Foundation.Providers.Style.Tokens)
local config = { testId = "--foundation-progress" }

local function Progress(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), Progress (copy), WithDefaultsModule (copy), config (copy), ProgressShapeModule (copy), ReactModule (copy), ProgressCircleModule (copy), DashModule (copy), ProgressBarModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(12, Progress)
	local CgResultEntry = CgResult[2]
	
	if CgResult[1] ~= p1 then
		CgResultEntry = WithDefaultsModule(p1, config)
		CgResult[1] = p1
		CgResult[2] = CgResultEntry
	end
	if CgResultEntry.shape == ProgressShapeModule.Circle then
		local CgResultEntry1 = CgResult[10]
		
		if CgResult[8] ~= Ref or CgResult[9] ~= CgResultEntry then
			local CgResultEntry3 = CgResult[12]
			
			if CgResult[11] ~= Ref then
				CgResultEntry3 = { ref = Ref }
				CgResult[11] = Ref
				CgResult[12] = CgResultEntry3
			end
			CgResultEntry1 = ReactModule.createElement(ProgressCircleModule, (DashModule.join(CgResultEntry, CgResultEntry3)))
			CgResult[8] = Ref
			CgResult[9] = CgResultEntry
			CgResult[10] = CgResultEntry1
		end
		return CgResultEntry1
	else
		local CgResultEntry2 = CgResult[5]
		
		if CgResult[3] ~= Ref or CgResult[4] ~= CgResultEntry then
			local CgResultEntry4 = CgResult[7]
			
			if CgResult[6] ~= Ref then
				CgResultEntry4 = { ref = Ref }
				CgResult[6] = Ref
				CgResult[7] = CgResultEntry4
			end
			CgResultEntry2 = ReactModule.createElement(ProgressBarModule, (DashModule.join(CgResultEntry, CgResultEntry4)))
			CgResult[3] = Ref
			CgResult[4] = CgResultEntry
			CgResult[5] = CgResultEntry2
		end
		return CgResultEntry2
	end
end

ReactCompilerRuntimeModule.am(Progress, true)

return ReactModule.memo(ReactModule.forwardRef(Progress))