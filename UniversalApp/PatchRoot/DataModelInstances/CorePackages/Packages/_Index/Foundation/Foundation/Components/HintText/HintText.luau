local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)

local function HintText(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), HintText (copy), ReactModule (copy), TextModule (copy), WithCommonPropsModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(6, HintText)
	local CgResultEntry = CgResult[3]
	
	if CgResult[1] ~= p1 or CgResult[2] ~= Ref then
		local CgResultEntry1 = CgResult[6]
		
		if CgResult[4] ~= p1.hasError or CgResult[5] ~= p1.isDisabled then
			CgResultEntry1 = {
				["size-full-0 auto-y text-caption-small text-align-x-left text-align-y-top text-wrap"] = true,
				["content-action-alert"] = p1.hasError,
				["content-muted"] = p1.isDisabled and not p1.hasError,
				["content-default"] = not p1.isDisabled and not p1.hasError
			}
			local IsDisabled = p1.isDisabled
			CgResult[4] = p1.hasError
			CgResult[5] = IsDisabled
			CgResult[6] = CgResultEntry1
		end
		CgResultEntry = ReactModule.createElement(TextModule, (WithCommonPropsModule(p1, { Text = p1.text, tag = CgResultEntry1, ref = Ref })))
		CgResult[1] = p1
		CgResult[2] = Ref
		CgResult[3] = CgResultEntry
	end
	return CgResultEntry
end

ReactCompilerRuntimeModule.am(HintText, true)

return ReactModule.memo(ReactModule.forwardRef(HintText))