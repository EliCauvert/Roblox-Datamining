-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local AvatarExperienceControlBar = script:FindFirstAncestor("AvatarExperienceControlBar")
local Parent = AvatarExperienceControlBar.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local ReactOtterModule = require(Parent.ReactOtter)
local UseSemanticTokensModule = require(AvatarExperienceControlBar.Hooks.useSemanticTokens)
local _ = require(AvatarExperienceControlBar.ControlBarTypes)
local IconTextButtonModule = require(AvatarExperienceControlBar.Components.Buttons.IconTextButton)
local ColorTextButtonModule = require(AvatarExperienceControlBar.Components.Buttons.ColorTextButton)
local AXDisableControlBarMenuAnimation = game:DefineFastFlag("AXDisableControlBarMenuAnimation", false)
local Config = { dampingRatio = 1, frequency = 5 }

return function(Frame: Frame)
	-- upvalues: UseSemanticTokensModule (copy), ReactModule (copy), ReactOtterModule (copy), Config (copy), IconTextButtonModule (copy), ColorTextButtonModule (copy), FoundationModule (copy), AXDisableControlBarMenuAnimation (copy)
	local UseSemanticTokensModuleResult = UseSemanticTokensModule()
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(0)
	local Enabled = #Frame.items > 0
	local UseRefResult = ReactModule.useRef(nil)
	local Radius = Frame.radius or UseSemanticTokensModuleResult.defaultIconTextMenuRadius
	local UseResult = ReactModule.useCallback(function(Frame)
		-- upvalues: UseBindingResult2 (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), Enabled (copy), Config (upval)
		local AbsoluteSize = Frame.AbsoluteSize
		UseBindingResult2(AbsoluteSize.X)
		UseAnimatedBindingResult2(ReactOtterModule.spring(if Enabled then AbsoluteSize.Y else 0, Config))
	end, { Enabled })
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Frame (copy), ReactModule (upval), IconTextButtonModule (upval), ColorTextButtonModule (upval)
		local Elements = {}
		
		for LayoutOrder, Item in Frame.items do
			if Item.type == "icon" then
				Elements[`IconTextMenuItem-{Item.id}`] = ReactModule.createElement(IconTextButtonModule, {
					icon = Item.icon,
					text = Item.text,
					iconSize = Item.iconSize,
					disabled = Item.disabled,
					onActivated = function()
						-- upvalues: Frame (upval), Item (copy)
						if Frame.onItemActivated then
							Frame.onItemActivated(Item.id)
						end
						if Item.onActivated then
							Item.onActivated()
						end
					end,
					Visible = Item.visible,
					LayoutOrder = LayoutOrder
				})
			elseif Item.type == "color" then
				Elements[`IconTextMenuItem-{Item.id}`] = ReactModule.createElement(ColorTextButtonModule, {
					colors = Item.colors,
					colorSize = Item.colorSize,
					size = Item.size,
					text = Item.text,
					disabled = Item.disabled,
					onActivated = function()
						-- upvalues: Frame (upval), Item (copy)
						if Frame.onItemActivated then
							Frame.onItemActivated(Item.id)
						end
						if Item.onActivated then
							Item.onActivated()
						end
					end,
					Visible = Item.visible,
					LayoutOrder = LayoutOrder
				})
			end
		end
		return Elements
	end, { Frame.items, Frame.onItemActivated })
	
	return ReactModule.createElement(FoundationModule.View, {
		tag = "clip",
		Name = "IconTextMenu-Animation-Container",
		Size = if AXDisableControlBarMenuAnimation then nil else ReactModule.joinBindings({ X = UseBindingResult, Y = UseAnimatedBindingResult }):map(function(Vector): UDim2
			return UDim2.fromOffset(Vector.X, (math.round(Vector.Y)))
		end),
		AutomaticSize = if AXDisableControlBarMenuAnimation then Enum.AutomaticSize.XY else nil,
		Position = Frame.Position,
		AnchorPoint = Frame.AnchorPoint,
		LayoutOrder = Frame.LayoutOrder
	}, {
		MenuContent = if #Frame.items > 0 then ReactModule.createElement(FoundationModule.View, {
			tag = "auto-xy clip col clip padding-xsmall gap-xsmall",
			backgroundStyle = UseSemanticTokensModuleResult.menuBackgroundStyle,
			cornerRadius = UDim.new(0, Radius),
			ref = UseRefResult,
			onAbsoluteSizeChanged = UseResult
		}, UseMemoResult) else nil
	})
end