local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local InternalInputGroupModule = require(Foundation.Components.InternalInputGroup)
local _ = require(Foundation.Components.Types)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local config = { testId = "--foundation-checkbox-group" }

local function CheckboxGroup(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), CheckboxGroup (copy), WithDefaultsModule (copy), config (copy), WithCommonPropsModule (copy), ReactModule (copy), InternalInputGroupModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(8, CheckboxGroup)
	local CgResultEntry = CgResult[2]
	
	if CgResult[1] ~= p1 then
		CgResultEntry = WithDefaultsModule(p1, config)
		CgResult[1] = p1
		CgResult[2] = CgResultEntry
	end
	local CgResultEntry1 = CgResult[5]
	
	if CgResult[3] ~= Ref or CgResult[4] ~= CgResultEntry then
		CgResultEntry1 = WithCommonPropsModule(CgResultEntry, {
			legend = CgResultEntry.legend,
			size = CgResultEntry.size,
			placement = CgResultEntry.placement,
			ref = Ref
		})
		CgResult[3] = Ref
		CgResult[4] = CgResultEntry
		CgResult[5] = CgResultEntry1
	end
	local Children = CgResultEntry.children
	local CgResultEntry2 = CgResult[8]
	
	if CgResult[6] ~= Children or CgResult[7] ~= CgResultEntry1 then
		CgResultEntry2 = ReactModule.createElement(InternalInputGroupModule, CgResultEntry1, Children)
		CgResult[6] = Children
		CgResult[7] = CgResultEntry1
		CgResult[8] = CgResultEntry2
	end
	return CgResultEntry2
end

ReactCompilerRuntimeModule.am(CheckboxGroup, true)

return ReactModule.memo(ReactModule.forwardRef(CheckboxGroup))