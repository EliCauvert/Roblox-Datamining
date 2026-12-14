local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local _ = require(Foundation.Enums.ControlState)
local _ = require(Foundation.Enums.InputSize)
local UseBaseMenuItemVariantsModule = require(script.Parent.useBaseMenuItemVariants)

local function BaseMenuTitleItem(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), BaseMenuTitleItem (copy), UseBaseMenuItemVariantsModule (copy), UseTokensModule (copy), WithCommonPropsModule (copy), TextModule (copy), ReactModule (copy), ViewModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(15, BaseMenuTitleItem)
	local UseBaseMenuItemVariantsModuleResult = UseBaseMenuItemVariantsModule(UseTokensModule(), p1.size, false)
	local PaddingLeftWithoutCheck = if p1.menuHasCheck == true then (UseBaseMenuItemVariantsModuleResult.container.paddingLeftWithCheck or 0) + (UseBaseMenuItemVariantsModuleResult.title.checkColumnWidth or 0) else UseBaseMenuItemVariantsModuleResult.container.paddingLeftWithoutCheck or 0
	local PaddingRight = UseBaseMenuItemVariantsModuleResult.container.paddingRight or 0
	local Tag = UseBaseMenuItemVariantsModuleResult.container.tag
	local CgResultEntry = CgResult[6]
	
	if CgResult[1] ~= p1 or CgResult[2] ~= Ref or CgResult[3] ~= Tag or CgResult[4] ~= PaddingLeftWithoutCheck or CgResult[5] ~= PaddingRight then
		local Text = "row align-y-center " .. tostring(UseBaseMenuItemVariantsModuleResult.container.tag)
		local _UDim = UDim.new(0, PaddingLeftWithoutCheck)
		local _UDim1 = UDim.new(0, PaddingRight)
		local CgResultEntry1 = CgResult[9]
		
		if CgResult[7] ~= _UDim or CgResult[8] ~= _UDim1 then
			CgResultEntry1 = { left = _UDim, right = _UDim1 }
			CgResult[7] = _UDim
			CgResult[8] = _UDim1
			CgResult[9] = CgResultEntry1
		end
		CgResultEntry = WithCommonPropsModule(p1, { tag = Text, padding = CgResultEntry1, ref = Ref })
		CgResult[1] = p1
		CgResult[2] = Ref
		CgResult[3] = Tag
		CgResult[4] = PaddingLeftWithoutCheck
		CgResult[5] = PaddingRight
		CgResult[6] = CgResultEntry
	end
	local Tag1 = UseBaseMenuItemVariantsModuleResult.title.tag
	local CgResultEntry2 = CgResult[12]
	
	if CgResult[10] ~= p1.text or CgResult[11] ~= Tag1 then
		CgResultEntry2 = ReactCompilerRuntimeModule.jsx(TextModule, { Text = p1.text, tag = Tag1 })
		CgResult[10] = p1.text
		CgResult[11] = Tag1
		CgResult[12] = CgResultEntry2
	end
	local CgResultEntry3 = CgResult[15]
	
	if CgResult[13] ~= CgResultEntry or CgResult[14] ~= CgResultEntry2 then
		CgResultEntry3 = ReactModule.createElement(ViewModule, CgResultEntry, CgResultEntry2)
		CgResult[13] = CgResultEntry
		CgResult[14] = CgResultEntry2
		CgResult[15] = CgResultEntry3
	end
	return CgResultEntry3
end

return ReactModule.memo(ReactModule.forwardRef(BaseMenuTitleItem))