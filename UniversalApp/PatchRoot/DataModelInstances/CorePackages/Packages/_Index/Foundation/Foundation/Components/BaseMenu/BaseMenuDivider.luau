local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local _ = require(Foundation.Parent.React)
local ViewModule = require(Foundation.Components.View)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)

local function BaseMenuDivider(Frame: Frame)
	-- upvalues: ReactCompilerRuntimeModule (copy), BaseMenuDivider (copy), UseTokensModule (copy), ViewModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(5, BaseMenuDivider)
	local UseTokensModuleResult = UseTokensModule()
	local _UDim2 = UDim2.new(1, 0, 0, UseTokensModuleResult.Stroke.Standard)
	local Default = UseTokensModuleResult.Color.Stroke.Default
	local _ = CgResult[4]
	local CgResultEntry = CgResult[5]
	
	if CgResult[1] ~= Frame.LayoutOrder or CgResult[2] ~= Default or CgResult[3] ~= _UDim2 then
		local JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, { tag = "grow size-0-full", backgroundStyle = Default })
		CgResultEntry = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = "row flex-x-fill",
			testId = "--foundation-menu-divider-item",
			LayoutOrder = Frame.LayoutOrder,
			Size = _UDim2
		}, JsxResult)
		CgResult[1] = Frame.LayoutOrder
		CgResult[2] = Default
		CgResult[3] = _UDim2
		CgResult[4] = JsxResult
		CgResult[5] = CgResultEntry
	end
	return CgResultEntry
end

return BaseMenuDivider