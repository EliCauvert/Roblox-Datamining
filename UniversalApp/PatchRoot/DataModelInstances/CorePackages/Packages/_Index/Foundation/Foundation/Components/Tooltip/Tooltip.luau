local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local UserInputService = require(Foundation.Utility.Wrappers).Services.UserInputService
local ConstantsModule = require(Foundation.Constants)
local FlagsModule = require(Foundation.Utility.Flags)
local LoggerModule = require(Foundation.Utility.Logger)
local PopoverAlignModule = require(Foundation.Enums.PopoverAlign)
local PopoverContextModule = require(Foundation.Components.Popover.PopoverContext)
local PopoverSideModule = require(Foundation.Enums.PopoverSide)
local RadiusModule = require(Foundation.Enums.Radius)
local SpatialContextsModule = require(Foundation.Providers.Spatial.SpatialContexts)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseScaledValueModule = require(Foundation.Utility.useScaledValue)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local PopoverModule = require(Foundation.Components.Popover)
local Frozen = table.freeze({
	tier = require(Foundation.Enums.TransientTier).TetheredTooltip
})
local config = {
	hasArrow = true,
	testId = "--foundation-tooltip",
	align = PopoverAlignModule.Start,
	side = PopoverSideModule.Right
}

local function AnchorWrapper(p1)
	-- upvalues: ReactModule (copy), PopoverContextModule (copy), LoggerModule (copy), PopoverModule (copy), WithCommonPropsModule (copy)
	local UseContextResult = ReactModule.useContext(PopoverContextModule)
	local UseRefResult = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: UseContextResult (copy), LoggerModule (upval), UseRefResult (copy), p1 (copy)
		if UseContextResult.anchor ~= nil then
			if typeof(UseContextResult.anchor) ~= "Instance" then
				LoggerModule:warning("MeasurableRef cannot be an anchor for the tooltip")
				
				return
			end
			UseRefResult.current = UseContextResult.anchor:GetPropertyChangedSignal("GuiState"):Connect(function()
				-- upvalues: p1 (upval), UseContextResult (upval)
				p1.onHover(UseContextResult.anchor.GuiState == Enum.GuiState.Hover)
			end)
		end
		return function()
			-- upvalues: UseRefResult (upval)
			if UseRefResult.current ~= nil then
				UseRefResult.current:Disconnect()
			end
		end
	end, { UseContextResult.anchor, p1.onHover })
	
	return ReactModule.createElement(PopoverModule.Anchor, WithCommonPropsModule(p1, {}), p1.children)
end

return ReactModule.memo(function(p1)
	-- upvalues: WithDefaultsModule (copy), config (copy), ReactModule (copy), UseTokensModule (copy), UseScaledValueModule (copy), ConstantsModule (copy), UserInputService (copy), PopoverModule (copy), RadiusModule (copy), ViewModule (copy), TextModule (copy), AnchorWrapper (copy), WithCommonPropsModule (copy), FlagsModule (copy), SpatialContextsModule (copy), Frozen (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseTokensModuleResult = UseTokensModule()
	local IsNotTextMatch: boolean = WithDefaultsModuleResult.text ~= nil and WithDefaultsModuleResult.text ~= ""
	local UseMemoResult = ReactModule.useMemo(function(): string?
		-- upvalues: WithDefaultsModuleResult (copy), UserInputService (upval)
		if WithDefaultsModuleResult.shortcut == nil then
			return nil
		end
		local Text = ""
		
		for i, value in WithDefaultsModuleResult.shortcut do
			local StringForKeyCode = UserInputService:GetStringForKeyCode(value)
			
			if StringForKeyCode == nil or StringForKeyCode == "" then
				StringForKeyCode = value.Name
			end
			if i > 1 then
				Text ..= " + "
			end
			Text ..= StringForKeyCode
		end
		return Text
	end, { WithDefaultsModuleResult.shortcut })
	local Element = ReactModule.createElement(PopoverModule.Content, {
		selectionGroup = false,
		hasArrow = WithDefaultsModuleResult.hasArrow,
		align = WithDefaultsModuleResult.align,
		side = {
			position = WithDefaultsModuleResult.side,
			offset = UseTokensModuleResult.Size.Size_200
		},
		radius = RadiusModule.Small,
		backgroundStyle = UseTokensModuleResult.Inverse.Surface.Surface_0,
		onPressedOutside = function()
			-- upvalues: UseStateResult2 (copy)
			UseStateResult2(false)
		end
	}, ReactModule.createElement(ViewModule, {
		tag = "col gap-xsmall auto-xy",
		padding = if IsNotTextMatch then {
			top = UDim.new(0, UseTokensModuleResult.Size.Size_150),
			bottom = UDim.new(0, UseTokensModuleResult.Size.Size_200),
			left = UDim.new(0, UseTokensModuleResult.Size.Size_200),
			right = UDim.new(0, UseTokensModuleResult.Size.Size_200)
		} else {
			top = UDim.new(0, UseTokensModuleResult.Size.Size_100),
			bottom = UDim.new(0, UseTokensModuleResult.Size.Size_150),
			left = UDim.new(0, UseTokensModuleResult.Size.Size_150),
			right = UDim.new(0, UseTokensModuleResult.Size.Size_150)
		},
		sizeConstraint = {
			MaxSize = Vector2.new(UseScaledValueModule(ConstantsModule.TOOLTIP_MAX_WIDTH), 1e999)
		}
	}, {
		Header = if WithDefaultsModuleResult.title == "" and not WithDefaultsModuleResult.shortcut then nil else ReactModule.createElement(ViewModule, {
			LayoutOrder = 1,
			tag = "row flex-between gap-small size-full-0 auto-y"
		}, {
			Title = if WithDefaultsModuleResult.title == "" then nil else ReactModule.createElement(TextModule, {
				LayoutOrder = 1,
				Text = WithDefaultsModuleResult.title,
				tag = {
					["shrink auto-xy text-truncate-end content-inverse-emphasis"] = true,
					["text-caption-medium"] = IsNotTextMatch,
					["text-body-small"] = not IsNotTextMatch
				},
				testId = `{WithDefaultsModuleResult.testId}--title`
			}),
			Shortcut = if WithDefaultsModuleResult.shortcut then ReactModule.createElement(TextModule, {
				LayoutOrder = 2,
				tag = "auto-xy text-body-small content-inverse-muted",
				Text = UseMemoResult,
				testId = `{WithDefaultsModuleResult.testId}--shortcut`
			}) else nil
		}),
		Text = if WithDefaultsModuleResult.text and WithDefaultsModuleResult.text ~= "" then ReactModule.createElement(TextModule, {
			LayoutOrder = 2,
			tag = "auto-xy text-body-small text-wrap text-align-x-left content-inverse-default",
			Text = WithDefaultsModuleResult.text,
			testId = `{WithDefaultsModuleResult.testId}--text`
		}) else nil
	}))
	
	return ReactModule.createElement(PopoverModule.Root, {
		isOpen = UseStateResult,
		testId = WithDefaultsModuleResult.testId
	}, {
		Anchor = ReactModule.createElement(AnchorWrapper, WithCommonPropsModule(WithDefaultsModuleResult, { onHover = UseStateResult2 }), WithDefaultsModuleResult.children),
		Content = if FlagsModule.FoundationSpatialModelV2 then ReactModule.createElement(SpatialContextsModule.TetheredTierContext.Provider, { value = Frozen }, Element) else Element
	})
end)