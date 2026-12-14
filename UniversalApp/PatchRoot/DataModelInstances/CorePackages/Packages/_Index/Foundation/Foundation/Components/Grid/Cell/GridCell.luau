local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local DashModule = require(Parent.Dash)
local ReactModule = require(Parent.React)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local GetGridSizeTagModule = require(Foundation.Utility.getGridSizeTag)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local config = { size = 1, testId = "--foundation-grid--cell" }

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), DashModule (copy), ReactModule (copy), GetGridSizeTagModule (copy), ViewModule (copy)
	local WithDefaultsModuleResult1 = nil
	local CResult = ReactCompilerRuntimeModule.c(3)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	WithDefaultsModuleResult1 = WithDefaultsModuleResult
	local AssignResult = DashModule.assign(DashModule.omit(WithDefaultsModuleResult1, { "size" }), {
		tag = table.concat({
			ReactModule.useMemo(function()
				-- upvalues: GetGridSizeTagModule (upval), WithDefaultsModuleResult1 (ref)
				return GetGridSizeTagModule(WithDefaultsModuleResult1.size)
			end, { WithDefaultsModuleResult1.size }),
			WithDefaultsModuleResult1.tag
		}, " "),
		ref = Ref
	})
	local Children = WithDefaultsModuleResult1.children
	local Children1 = WithDefaultsModuleResult.children
	local CResultEntry = CResult[3]
	
	if CResult[1] ~= Children1 or CResult[2] ~= AssignResult then
		CResultEntry = ReactModule.createElement(ViewModule, AssignResult, Children)
		CResult[1] = Children1
		CResult[2] = AssignResult
		CResult[3] = CResultEntry
	end
	return CResultEntry
end))