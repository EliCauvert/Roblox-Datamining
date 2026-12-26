-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.5ms ]]

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ExpressionEntryButtonViewModule = require(script.Parent.ExpressionEntryButtonView)
local ExpressionFlyOutViewModule = require(script.Parent.ExpressionFlyOutView)
local ExpressionTrayFocusRootModule = require(script.Parent.ExpressionTrayFocusRoot)
local ExpressionTabBarModule = require(script.Parent.ExpressionTabBar)
local ExpressionSheetViewModule = require(script.Parent.ExpressionSheetView)
local ExpressionPillViewModule = require(script.Parent.ExpressionPillView)
local ExpressionKeyFunction = require(script.Parent.expressionKey).expressionKey
local _ = require(ChatUIPrimitives.UniversalMessage.Types)
local _ = require(ChatUIPrimitives.Hooks.useLayoutMode)
local GetDefaultCooldownKeyModule = require(ChatUIPrimitives.getDefaultCooldownKey)
local CreateNextOrderFunction = require(Parent.ReactUtils).createNextOrder

local function expressionText(Content) --[[ Line: 56 | Recovered 1 call inlined by the compiler ]]
	return if Content.kind == "plain-text" then Content.text else (if Content.kind == "preset" then Content.text else Content.kind == "emoji" and (Content.unicode or Content.name) or Content.altText) or ""
end

local function buildEntryButton(p1, ButtonRef)
	-- upvalues: ReactModule (copy), ExpressionEntryButtonViewModule (copy), FoundationModule (copy)
	return ReactModule.createElement(ExpressionEntryButtonViewModule, {
		onActivated = p1.onEntryActivated,
		isActive = p1.isOpen,
		size = FoundationModule.Enums.InputSize.Medium,
		buttonRef = ButtonRef
	})
end

local function buildContent(p1, DefaultFocusRef)
	-- upvalues: CreateNextOrderFunction (copy), GetDefaultCooldownKeyModule (copy), ExpressionKeyFunction (copy), ReactModule (copy), ExpressionPillViewModule (copy), FoundationModule (copy), ExpressionTabBarModule (copy), expressionText (copy)
	local v1 = nil
	
	for _, CategoryGroup in p1.categoryGroups do
		if CategoryGroup.categoryGroupId == p1.activeGroupId then
			v1 = CategoryGroup
			break
		end
	end
	local Tabs = {}
	
	for _, CategoryGroup in p1.categoryGroups do
		table.insert(Tabs, {
			id = CategoryGroup.categoryGroupId,
			text = CategoryGroup.name or CategoryGroup.categoryGroupId
		})
	end
	local NextOrder = CreateNextOrderFunction()
	local Elements = {}
	local Flag = false
	
	if v1 then
		for _, Category in v1.categories do
			local Elements1 = {}
			
			for LayoutOrder, Item in Category.items do
				local Content = Item.content
				local DefaultCooldownKeyModule = GetDefaultCooldownKeyModule(Content)
				local CooldownEndsAtByKeyEntry = if DefaultCooldownKeyModule == nil or p1.cooldownEndsAtByKey == nil then nil else p1.cooldownEndsAtByKey[DefaultCooldownKeyModule]
				local NoFlag: boolean = DefaultFocusRef ~= nil and not Flag
				
				if NoFlag then
					Flag = true
				end
				Elements1[ExpressionKeyFunction(Content)] = ReactModule.createElement(ExpressionPillViewModule, {
					text = expressionText(Content),
					content = Content,
					layoutOrder = LayoutOrder,
					cooldownDurationSeconds = p1.cooldownDurationSeconds,
					cooldownEndsAt = CooldownEndsAtByKeyEntry,
					onActivated = p1.onExpressionActivated,
					buttonRef = if NoFlag then DefaultFocusRef else nil
				})
			end
			local NextOrder1 = CreateNextOrderFunction()
			Elements["Category_" .. Category.categoryId] = ReactModule.createElement(FoundationModule.View, {
				tag = "col gap-small size-full-0 auto-y",
				LayoutOrder = NextOrder()
			}, {
				Header = ReactModule.createElement(FoundationModule.Text, {
					tag = "size-full-0 auto-y text-label-medium text-align-x-left content-default",
					LayoutOrder = NextOrder1(),
					Text = Category.name or Category.categoryId
				}),
				Messages = ReactModule.createElement(FoundationModule.View, {
					tag = "size-full-0 auto-y",
					LayoutOrder = NextOrder1(),
					layout = {
						Wraps = true,
						FillDirection = Enum.FillDirection.Horizontal,
						SortOrder = Enum.SortOrder.LayoutOrder,
						Padding = UDim.new(0, 8)
					}
				}, Elements1)
			})
		end
	end
	local FooterText = if v1 and v1.footerText then v1.footerText else p1.footerText
	
	if FooterText then
		Elements.Footer = ReactModule.createElement(FoundationModule.Text, {
			TextWrapped = true,
			tag = "size-full-0 auto-y text-body-small text-align-x-left content-muted",
			LayoutOrder = NextOrder(),
			Text = FooterText,
			selection = if p1.focusNavEnabled == true then { Selectable = true } else nil
		})
	end
	local NextOrder2 = CreateNextOrderFunction()
	
	return ReactModule.createElement(FoundationModule.View, { tag = "col size-full" }, {
		Header = ReactModule.createElement(ExpressionTabBarModule, {
			LayoutOrder = NextOrder2(),
			tabs = Tabs,
			activeTabId = p1.activeGroupId,
			onTabActivated = p1.onGroupActivated,
			onKeyboardActivated = p1.onKeyboardActivated,
			showKeyboardButton = p1.layoutMode == "Tray" and p1.canLocalUserChat,
			focusNavEnabled = p1.focusNavEnabled == true
		}),
		Divider = ReactModule.createElement(FoundationModule.Divider, { LayoutOrder = NextOrder2() }),
		Scroll = ReactModule.createElement(FoundationModule.ScrollView, {
			tag = "grow size-full-0",
			LayoutOrder = NextOrder2(),
			scroll = {
				scrollBarVisibility = FoundationModule.Enums.ScrollBarVisibility.Always,
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
				CanvasSize = UDim2.fromScale(0, 0)
			},
			selection = if p1.focusNavEnabled then { Selectable = false } else nil
		}, {
			Categories = ReactModule.createElement(FoundationModule.View, { tag = "col gap-large size-full-0 auto-y padding-large" }, Elements)
		})
	})
end

local function buildFlyOut(p2, p3)
	-- upvalues: ReactModule (copy), ExpressionFlyOutViewModule (copy), ExpressionEntryButtonViewModule (copy), FoundationModule (copy), buildContent (copy)
	return ReactModule.createElement(ExpressionFlyOutViewModule, {
		isOpen = p2.isOpen,
		focusNavEnabled = p2.focusNavEnabled,
		onPressedOutside = p2.onPressedOutside,
		anchorContent = ReactModule.createElement(ExpressionEntryButtonViewModule, {
			onActivated = p2.onEntryActivated,
			isActive = p2.isOpen,
			size = FoundationModule.Enums.InputSize.Medium,
			buttonRef = if p3 then p3.entryButtonRef else nil
		}),
		content = buildContent(p2, if p3 then p3.defaultFocusRef else nil),
		contentRef = if p3 then p3.containerRef else nil
	})
end

return ReactModule.memo(function(p2)
	-- upvalues: buildEntryButton (copy), ReactModule (copy), ExpressionSheetViewModule (copy), buildContent (copy), ExpressionTrayFocusRootModule (copy), buildFlyOut (copy)
	if not p2.isVisible then
		return nil
	end
	local LayoutMode = p2.layoutMode or "FlyOut"
	local Variant = p2.variant or "entry"
	
	if Variant == "overlay" and LayoutMode ~= "Tray" then
		return nil
	elseif Variant == "entry" and LayoutMode == "Tray" then
		return buildEntryButton(p2, nil)
	elseif Variant == "overlay" then
		return ReactModule.createElement(ExpressionSheetViewModule, {
			isOpen = p2.isOpen,
			onPressedOutside = p2.onPressedOutside,
			content = buildContent(p2, nil)
		})
	elseif p2.focusNavEnabled == true then
		return ReactModule.createElement(ExpressionTrayFocusRootModule, {
			isOpen = p2.isOpen,
			render = function(p3)
				-- upvalues: buildFlyOut (upval), p2 (copy)
				return buildFlyOut(p2, p3)
			end
		})
	else
		return buildFlyOut(p2, nil)
	end
end)