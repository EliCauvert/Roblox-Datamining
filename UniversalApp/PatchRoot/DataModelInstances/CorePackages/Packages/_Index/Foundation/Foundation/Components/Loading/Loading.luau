local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local IconModule = require(Foundation.Components.Icon)
local ViewModule = require(Foundation.Components.View)
local _ = require(Foundation.Components.Types)
local UseRotationModule = require(Foundation.Utility.useRotation)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local config = {
	testId = "--foundation-loading",
	size = require(Foundation.Enums.IconSize).Large
}

local function Loading(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), Loading (copy), WithDefaultsModule (copy), config (copy), UseRotationModule (copy), UseTokensModule (copy), WithCommonPropsModule (copy), ReactModule (copy), IconModule (copy), ViewModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(14, Loading)
	local CgResultEntry = CgResult[2]
	
	if CgResult[1] ~= p1 then
		CgResultEntry = WithDefaultsModule(p1, config)
		CgResult[1] = p1
		CgResult[2] = CgResultEntry
	end
	local UseRotationModuleResult = UseRotationModule()
	local Size = CgResultEntry.size
	local Emphasis = UseTokensModule().DarkMode.Content.Emphasis
	local Text = ("" .. tostring(CgResultEntry.testId)) .. "--icon"
	local CgResultEntry1 = CgResult[8]
	
	if CgResult[3] ~= Ref or CgResult[4] ~= Size or CgResult[5] ~= UseRotationModuleResult or CgResult[6] ~= Emphasis or CgResult[7] ~= Text then
		CgResultEntry1 = {
			name = "icons/graphic/loadingspinner",
			size = Size,
			style = Emphasis,
			Rotation = UseRotationModuleResult,
			ref = Ref,
			testId = Text
		}
		CgResult[3] = Ref
		CgResult[4] = Size
		CgResult[5] = UseRotationModuleResult
		CgResult[6] = Emphasis
		CgResult[7] = Text
		CgResult[8] = CgResultEntry1
	end
	local CgResultEntry2 = CgResult[10]
	
	if CgResult[9] ~= CgResultEntry then
		CgResultEntry2 = WithCommonPropsModule(CgResultEntry, { tag = "auto-xy" })
		CgResult[9] = CgResultEntry
		CgResult[10] = CgResultEntry2
	end
	local _ = CgResult[13]
	local CgResultEntry3 = CgResult[14]
	
	if CgResult[11] ~= CgResultEntry1 or CgResult[12] ~= CgResultEntry2 then
		local Element = ReactModule.createElement(IconModule, CgResultEntry1)
		CgResultEntry3 = ReactModule.createElement(ViewModule, CgResultEntry2, { Icon = Element })
		CgResult[11] = CgResultEntry1
		CgResult[12] = CgResultEntry2
		CgResult[13] = Element
		CgResult[14] = CgResultEntry3
	end
	return CgResultEntry3
end

return ReactModule.memo(ReactModule.forwardRef(Loading))