local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local ReactIsModule = require(Parent.ReactIs)
local Icon = require(Parent.BuilderIcons).Icon
local ColorNamespaceModule = require(Foundation.Enums.ColorNamespace)
local IconModule = require(Foundation.Components.Icon)
local IconSizeModule = require(Foundation.Enums.IconSize)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local _ = require(Foundation.Enums.UserPresence)
local UsePresentationContextFunction = require(Foundation.Providers.Style.PresentationContext).usePresentationContext
local GetBindableValueModule = require(Foundation.Utility.getBindableValue)
local UseCumulativeBackgroundModule = require(Foundation.Utility.useCumulativeBackground)
local config = {
	isEllipsedOverflow = false,
	max = 1e999,
	testId = "--foundation-avatar-group",
	type = require(Foundation.Enums.AvatarGroupType).Spread
}

local function AvatarOverflow(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), AvatarOverflow (copy), UseTokensModule (copy), UsePresentationContextFunction (copy), UseCumulativeBackgroundModule (copy), ColorNamespaceModule (copy), WithCommonPropsModule (copy), IconModule (copy), Icon (copy), IconSizeModule (copy), TextModule (copy), ReactModule (copy), ViewModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(14, AvatarOverflow)
	local UseTokensModuleResult = UseTokensModule()
	local UsePresentationContextResult = UsePresentationContextFunction()
	local UseCumulativeBackgroundModuleResult = UseCumulativeBackgroundModule(p1.backplateStyle, p1.backgroundStyle)
	local TextCaptionSmall: string = if p1.isEllipsed then "text-caption-small" else "text-caption-medium"
	local UseTokensModuleResultEntry = UseTokensModuleResult[UsePresentationContextResult.colorNamespace or ColorNamespaceModule.Color]
	local CgResultEntry = CgResult[3]
	
	if CgResult[1] ~= p1 or CgResult[2] ~= UseCumulativeBackgroundModuleResult then
		CgResultEntry = WithCommonPropsModule(p1, {
			tag = "row align-x-center align-y-center radius-circle",
			Size = p1.Size,
			backgroundStyle = UseCumulativeBackgroundModuleResult
		})
		CgResult[1] = p1
		CgResult[2] = UseCumulativeBackgroundModuleResult
		CgResult[3] = CgResultEntry
	end
	local JsxResult = nil
	if p1.isEllipsed then
		local Text = ("" .. tostring(p1.testId)) .. "--ellipses"
		local CgResultEntry1 = CgResult[11]
		
		if CgResult[9] ~= UseTokensModuleResultEntry.Content.Emphasis or CgResult[10] ~= Text then
			CgResultEntry1 = ReactCompilerRuntimeModule.jsx(IconModule, {
				name = Icon.ThreeDotsHorizontal,
				size = IconSizeModule.XSmall,
				style = UseTokensModuleResultEntry.Content.Emphasis,
				testId = Text
			})
			CgResult[9] = UseTokensModuleResultEntry.Content.Emphasis
			CgResult[10] = Text
			CgResult[11] = CgResultEntry1
		end
		JsxResult = CgResultEntry1
	else
		local Text1 = "+" .. tostring(p1.count)
		local Text2 = "auto-xy text-align-x-center " .. tostring(TextCaptionSmall)
		local Text3 = ("" .. tostring(p1.testId)) .. "--text"
		local CgResultEntry2 = CgResult[8]
		
		if CgResult[4] ~= UseTokensModuleResultEntry.Content.Emphasis or CgResult[5] ~= Text1 or CgResult[6] ~= Text2 or CgResult[7] ~= Text3 then
			CgResultEntry2 = ReactCompilerRuntimeModule.jsx(TextModule, {
				Text = Text1,
				tag = Text2,
				textStyle = UseTokensModuleResultEntry.Content.Emphasis,
				testId = Text3
			})
			CgResult[4] = UseTokensModuleResultEntry.Content.Emphasis
			CgResult[5] = Text1
			CgResult[6] = Text2
			CgResult[7] = Text3
			CgResult[8] = CgResultEntry2
		end
		JsxResult = CgResultEntry2
	end
	local CgResultEntry3 = CgResult[14]
	
	if CgResult[12] ~= CgResultEntry or CgResult[13] ~= JsxResult then
		CgResultEntry3 = ReactModule.createElement(ViewModule, CgResultEntry, JsxResult)
		CgResult[12] = CgResultEntry
		CgResult[13] = JsxResult
		CgResult[14] = CgResultEntry3
	end
	return CgResultEntry3
end

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: WithDefaultsModule (copy), config (copy), UseTokensModule (copy), UsePresentationContextFunction (copy), ColorNamespaceModule (copy), ReactIsModule (copy), GetBindableValueModule (copy), ReactModule (copy), AvatarOverflow (copy), ViewModule (copy), WithCommonPropsModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	local UseTokensModuleResult = UseTokensModule()
	local Shift300 = UseTokensModuleResult[UsePresentationContextFunction().colorNamespace or ColorNamespaceModule.Color].Shift.Shift_300
	local BackplateStyle = WithDefaultsModuleResult.backplateStyle or UseTokensModuleResult.Color.Surface.Surface_0
	local ResolvedSize = WithDefaultsModuleResult.resolvedSize
	local NewResolvedSize = ResolvedSize + WithDefaultsModuleResult.gap
	local Elements = {}
	local _UDim2 = nil
	local ZIndex = nil
	
	for LayoutOrder, avatar in WithDefaultsModuleResult.avatars do
		local Text = tostring(GetBindableValueModule(if ReactIsModule.isBinding(avatar) or typeof(avatar) == "number" then avatar elseif typeof(avatar) == "table" then avatar.userId else avatar))
		_UDim2 = UDim2.fromOffset(NewResolvedSize * (LayoutOrder - 1), 0)
		ZIndex = #WithDefaultsModuleResult.avatars - (LayoutOrder - 1)
		
		if WithDefaultsModuleResult.max < LayoutOrder then
			Elements[LayoutOrder] = ReactModule.createElement(AvatarOverflow, {
				key = "overflow",
				count = #WithDefaultsModuleResult.avatars - WithDefaultsModuleResult.max,
				isEllipsed = WithDefaultsModuleResult.isEllipsedOverflow,
				Size = UDim2.fromOffset(ResolvedSize, ResolvedSize),
				LayoutOrder = LayoutOrder,
				Position = _UDim2,
				ZIndex = ZIndex,
				backgroundStyle = Shift300,
				backplateStyle = BackplateStyle,
				testId = `{WithDefaultsModuleResult.testId}--avatar-overflow`
			})
			break
		else
			Elements[LayoutOrder] = WithDefaultsModuleResult.renderAvatar(avatar, {
				key = Text,
				LayoutOrder = LayoutOrder,
				Position = _UDim2,
				ZIndex = ZIndex,
				testId = `{WithDefaultsModuleResult.testId}--avatar-{Text}`,
				backgroundStyle = Shift300,
				backplateStyle = BackplateStyle
			})
			continue
		end
	end
	return ReactModule.createElement(ViewModule, WithCommonPropsModule(WithDefaultsModuleResult, { tag = "auto-xy", ref = Ref }), Elements)
end))