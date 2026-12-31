local Parent = script:FindFirstAncestor("SocialCards").Parent
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local FoundationModule = require(Parent.Foundation)
local InputHandlersModule = require(Parent.InputHandlers)
local ReactModule = require(Parent.React)
local Strings = require(Parent.Squads.PartyStatesInChat).Strings
local _ = require(Parent.ReactFocusNavigation)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local Avatar = FoundationModule.Avatar
local Sheet = FoundationModule.Sheet
local Text = FoundationModule.Text
local View = FoundationModule.View
local UseFocusRootFunction = FocusNavigationUtilsModule.useFocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtilsModule.FocusNavigationEventNameEnum
local EventMap = {
	[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
}

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), Strings (copy), ReactModule (copy), FocusNavigationEventNameEnum (copy), InputHandlersModule (copy), UseFocusRootFunction (copy), FocusNavigableSurfaceIdentifierEnum (copy), EventMap (copy), View (copy), Avatar (copy), Text (copy), Sheet (copy), FoundationModule (copy)
	local OnCloseFunction = p1.onClose
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p1 (copy), ReactModule (upval), View (upval), Avatar (upval), Text (upval)
		local Elements = {}
		
		for LayoutOrder, userId in p1.userIds do
			local MembersName: string = `party-members-sheet--member-{userId}`
			Elements[`Member{userId}`] = ReactModule.createElement(View, {
				tag = "row align-x-left align-y-center gap-small size-full-0 auto-y",
				LayoutOrder = LayoutOrder,
				testId = MembersName
			}, {
				Avatar = ReactModule.createElement(Avatar, {
					LayoutOrder = 1,
					userId = userId,
					testId = `{MembersName}--avatar`
				}),
				DisplayName = ReactModule.createElement(Text, {
					LayoutOrder = 2,
					tag = "fill auto-xy text-title-medium text-align-x-left text-truncate-end",
					Text = p1.namesByUserId[tostring(userId)] or "",
					testId = `{MembersName}--name`
				})
			})
		end
		return Elements
	end, { table.concat(p1.userIds, ","), p1.namesByUserId })
	
	return ReactModule.createElement(Sheet.Root, {
		preferCenterSheet = true,
		testId = "party-members-sheet",
		isOpen = p1.isOpen,
		onClose = p1.onClose,
		snapPoints = { 0.4, 0.7 },
		ref = UseFocusRootFunction({
			isAutoFocusRoot = true,
			shouldRestoreFocus = false,
			surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
			eventMap = EventMap,
			eventHandlers = ReactModule.useMemo(function()
				-- upvalues: FocusNavigationEventNameEnum (upval), InputHandlersModule (upval), OnCloseFunction (copy)
				return {
					[FocusNavigationEventNameEnum.NavigateBack] = {
						handler = InputHandlersModule.onRelease(function(p2)
							-- upvalues: OnCloseFunction (upval)
							OnCloseFunction()
							p2:cancel()
						end)
					}
				}
			end, { OnCloseFunction })
		})
	}, {
		Header = ReactModule.createElement(Sheet.Header, {}, {
			Title = ReactModule.createElement(Text, {
				tag = "size-full-0 auto-y text-heading-medium text-align-x-left text-truncate-end",
				testId = "party-members-sheet--title",
				Text = UseLocalizationFunction({ party = Strings.Party.key }).party
			})
		}),
		Content = ReactModule.createElement(Sheet.Content, {}, {
			Loading = if p1.isLoading then ReactModule.createElement(FoundationModule.Loading, { testId = "party-members-sheet--loading" }) else nil,
			Members = if p1.isLoading then nil else ReactModule.createElement(View, {
				tag = "col gap-small size-full-0 auto-y padding-y-small",
				testId = "party-members-sheet--members"
			}, UseMemoResult)
		})
	})
end