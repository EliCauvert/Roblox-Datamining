-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local Parent = script:FindFirstAncestor("AppChat").Parent
local ReactModule = require(Parent.React)
local CryoModule = require(Parent.Cryo)
local FoundationModule = require(Parent.Foundation)
local GetTextSizeFunction = require(Parent.Style).GetTextSize
local Enums = FoundationModule.Enums
local UseMessageFtuxTooltipModule = require(script.Parent.useMessageFtuxTooltip)
local MessageFtuxTooltipVariantModule = require(script.Parent.MessageFtuxTooltipVariant)
local Data = {
	isReversed = false,
	variant = MessageFtuxTooltipVariantModule.None
}

local function v8(p1)
	-- upvalues: CryoModule (copy), Data (copy), FoundationModule (copy), UseMessageFtuxTooltipModule (copy), ReactModule (copy), GetTextSizeFunction (copy), Enums (copy)
	local UnionResult = CryoModule.Dictionary.union(Data, p1)
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local UseMessageFtuxTooltipModuleResult = UseMessageFtuxTooltipModule(UnionResult.variant)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	ReactModule.useEffect(function()
		-- upvalues: UseTokensResult (copy), GetTextSizeFunction (upval), UseMessageFtuxTooltipModuleResult (copy), UseStateResult2 (copy), UnionResult (copy), UseStateResult2_1 (copy)
		local TitleSmall = UseTokensResult.Typography.TitleSmall
		local NewX = GetTextSizeFunction(UseMessageFtuxTooltipModuleResult.text, TitleSmall.FontSize, TitleSmall.Font, Vector2.new(10000, 10000)).X + UseTokensResult.Padding.Small * 2
		UseStateResult2(if UnionResult.messageRef.current then UnionResult.messageRef.current.AbsoluteSize.X < NewX else false)
		UseStateResult2_1(true)
	end, {
		UseMessageFtuxTooltipModuleResult.text,
		UseTokensResult,
		UnionResult.messageRef
	})
	local UseMemoResult, UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: UseStateResult (copy), UnionResult (copy), Enums (upval), UseTokensResult (copy)
		local Start = if UseStateResult then if UnionResult.isReversed then Enums.PopoverAlign.Start else Enums.PopoverAlign.End elseif UnionResult.isReversed then Enums.PopoverAlign.End else Enums.PopoverAlign.Start
		
		if UseStateResult then
			return Start, 0
		elseif UnionResult.isReversed then
			return Start, UseTokensResult.Padding.Medium
		else
			return Start, -UseTokensResult.Padding.Medium
		end
	end, { UseStateResult, UnionResult.isReversed, UseTokensResult })
	
	return if UseMessageFtuxTooltipModuleResult.isDismissed then nil else ReactModule.createElement(FoundationModule.Popover.Root, { isOpen = UseStateResult1 }, {
		Anchor = ReactModule.createElement(FoundationModule.Popover.Anchor, { anchorRef = UnionResult.messageRef }),
		Content = ReactModule.createElement(FoundationModule.Popover.Content, {
			hasArrow = true,
			side = {
				position = FoundationModule.Enums.PopoverSide.Bottom,
				offset = -UseTokensResult.Padding.Small
			},
			align = { position = UseMemoResult, offset = UseMemoResult2 },
			radius = FoundationModule.Enums.Radius.Small,
			backgroundStyle = UseTokensResult.Color.Content.Emphasis,
			onPressedOutside = UseMessageFtuxTooltipModuleResult.handleDismiss
		}, {
			TooltipText = ReactModule.createElement(FoundationModule.Text, {
				tag = "auto-xy padding-x-small padding-y-xsmall text-title-small content-inverse-emphasis",
				Text = UseMessageFtuxTooltipModuleResult.text
			})
		})
	})
end

return ReactModule.memo(function(p1)
	-- upvalues: Data (copy), MessageFtuxTooltipVariantModule (copy), ReactModule (copy), v8 (copy)
	local Variant = p1.variant or Data.variant
	
	return if Variant == MessageFtuxTooltipVariantModule.None then nil else ReactModule.createElement(v8, p1)
end)