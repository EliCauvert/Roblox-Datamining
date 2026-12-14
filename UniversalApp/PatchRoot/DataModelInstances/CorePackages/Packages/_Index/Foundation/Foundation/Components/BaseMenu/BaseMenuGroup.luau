local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local BaseMenuContextModule = require(script.Parent.BaseMenuContext)
local BaseMenuDividerModule = require(script.Parent.BaseMenuDivider)
local BaseMenuTitleItemModule = require(script.Parent.BaseMenuTitleItem)
local ViewModule = require(Foundation.Components.View)
local config = {
	XSmall = "padding-xsmall",
	Small = "padding-small",
	Medium = "padding-small",
	Large = "padding-small"
}

local function BaseMenuGroup(Frame: Frame)
	-- upvalues: ReactCompilerRuntimeModule (copy), ReactModule (copy), BaseMenuContextModule (copy), BaseMenuDividerModule (copy), config (copy), BaseMenuTitleItemModule (copy), ViewModule (copy)
	local CResult = ReactCompilerRuntimeModule.c(15)
	local UseContextResult = ReactModule.useContext(BaseMenuContextModule)
	local Divider = nil
	
	if Frame.LayoutOrder == 1 then
		Divider = nil
	else
		local LayoutOrderDelta = Frame.LayoutOrder * 2 - 1
		local CResultEntry = CResult[2]
		
		if CResult[1] ~= LayoutOrderDelta then
			CResultEntry = ReactCompilerRuntimeModule.jsx(BaseMenuDividerModule, { LayoutOrder = LayoutOrderDelta })
			CResult[1] = LayoutOrderDelta
			CResult[2] = CResultEntry
		end
		Divider = CResultEntry
	end
	local ScaledLayoutOrder = Frame.LayoutOrder * 2
	local Text = "col gap-xxsmall size-full-0 auto-y " .. tostring(config[UseContextResult.size])
	local Title = nil
	
	if Frame.title then
		local CResultEntry = CResult[7]
		
		if CResult[3] ~= Frame.menuHasCheck or CResult[4] ~= Frame.menuHasLeading or CResult[5] ~= Frame.title or CResult[6] ~= UseContextResult.size then
			CResultEntry = ReactCompilerRuntimeModule.jsx(BaseMenuTitleItemModule, {
				text = Frame.title,
				size = UseContextResult.size,
				menuHasLeading = Frame.menuHasLeading,
				menuHasCheck = Frame.menuHasCheck
			})
			local MenuHasLeading = Frame.menuHasLeading
			local Title1 = Frame.title
			local Size = UseContextResult.size
			CResult[3] = Frame.menuHasCheck
			CResult[4] = MenuHasLeading
			CResult[5] = Title1
			CResult[6] = Size
			CResult[7] = CResultEntry
		end
		Title = CResultEntry
	else
		Title = nil
	end
	local _ = CResult[13]
	local _ = CResult[14]
	local CResultEntry = CResult[15]
	
	if CResult[8] ~= Frame.children or CResult[9] ~= Divider or CResult[10] ~= ScaledLayoutOrder or CResult[11] ~= Text or CResult[12] ~= Title then
		local Element = ReactModule.createElement(ReactModule.Fragment, nil, Frame.children)
		local JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, { LayoutOrder = ScaledLayoutOrder, tag = Text }, { Title = Title, Items = Element })
		CResultEntry = ReactModule.createElement(ReactModule.Fragment, nil, { Divider = Divider, Group = JsxResult })
		CResult[8] = Frame.children
		CResult[9] = Divider
		CResult[10] = ScaledLayoutOrder
		CResult[11] = Text
		CResult[12] = Title
		CResult[13] = Element
		CResult[14] = JsxResult
		CResult[15] = CResultEntry
	end
	return CResultEntry
end

ReactCompilerRuntimeModule.am(BaseMenuGroup, {
	"LayoutOrder",
	"children",
	"menuHasCheck",
	"menuHasLeading",
	"title"
})

return BaseMenuGroup