-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local CreateNextOrderFunction = require(Parent.ReactUtils).createNextOrder
local FFlagExpChatTextChannelWindowPlayerRoles = require(Parent.SharedFlags).FFlagExpChatTextChannelWindowPlayerRoles
local FFlagExpChatMessageListInlineMetricsModule = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListInlineMetrics)
local _ = require(script.Parent.Parent.Types)
local UseIdentityNameStyleModule = require(script.Parent.useIdentityNameStyle)
local TextBadgeModule = require(script.Parent.TextBadge)
local T = {}
local Size500500StrokeStandardStrokeDefaultRadiusCircle: string = if FFlagExpChatMessageListInlineMetricsModule then "size-500-500 stroke-standard stroke-default radius-circle" else "size-400-400 stroke-standard stroke-default radius-circle"

return function(Frame)
	-- upvalues: CreateNextOrderFunction (copy), SignalsReactModule (copy), UseIdentityNameStyleModule (copy), T (copy), FFlagExpChatTextChannelWindowPlayerRoles (copy), ReactModule (copy), SignalsModule (copy), TextBadgeModule (copy), FoundationModule (copy), FFlagExpChatMessageListInlineMetricsModule (copy), Size500500StrokeStandardStrokeDefaultRadiusCircle (copy)
	local NextOrder = CreateNextOrderFunction()
	local UseSignalBindingResult = SignalsReactModule.useSignalBinding(Frame.getIdentity)
	local UseIdentityNameStyleModuleResult = UseIdentityNameStyleModule(UseSignalBindingResult)
	local UseSignalStateResult = if FFlagExpChatTextChannelWindowPlayerRoles then SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), Frame (copy), T (upval)
		return SignalsModule.createComputed(function(p1)
			-- upvalues: Frame (upval), T (upval)
			local Identity = Frame.getIdentity(p1)
			
			return if Identity and Identity.roles then Identity.roles else T
		end)
	end, { Frame.getIdentity }))) else T
	local Enabled: boolean = FFlagExpChatTextChannelWindowPlayerRoles and #UseSignalStateResult > 0
	local Elements = nil
	
	if Enabled then
		Elements = {}
		
		for LayoutOrder, Value in UseSignalStateResult do
			Elements["role" .. LayoutOrder] = ReactModule.createElement(TextBadgeModule, {
				text = Value.displayText,
				color = Value.color,
				LayoutOrder = LayoutOrder
			})
		end
	end
	return ReactModule.createElement(FoundationModule.View, {
		tag = "row align-x-left align-y-center gap-xsmall auto-xy",
		LayoutOrder = Frame.LayoutOrder
	}, {
		avatar = if FFlagExpChatMessageListInlineMetricsModule and Frame.showAvatar == false then nil else ReactModule.createElement(FoundationModule.Image, {
			tag = Size500500StrokeStandardStrokeDefaultRadiusCircle,
			testId = if FFlagExpChatMessageListInlineMetricsModule then "identity-inline-avatar" else nil,
			Image = UseSignalBindingResult:map(function(p1)
				return if p1 and p1.avatarContent then p1.avatarContent else ""
			end),
			LayoutOrder = NextOrder()
		}),
		displayName = ReactModule.createElement(FoundationModule.Text, {
			tag = "auto-xy",
			Text = UseSignalBindingResult:map(function(p1)
				-- upvalues: Enabled (copy)
				return if p1 then if Enabled then p1.displayName else `{p1.displayName}:` else ""
			end),
			textStyle = UseIdentityNameStyleModuleResult,
			LayoutOrder = NextOrder()
		}),
		roles = if Enabled then ReactModule.createElement(FoundationModule.View, {
			tag = "row align-y-center gap-xxsmall auto-xy",
			LayoutOrder = NextOrder()
		}, {
			badges = ReactModule.createElement(FoundationModule.View, {
				tag = "row align-y-center gap-xsmall auto-xy",
				LayoutOrder = 1
			}, Elements),
			colon = ReactModule.createElement(FoundationModule.Text, {
				tag = "auto-xy",
				Text = ":",
				LayoutOrder = 2,
				textStyle = UseIdentityNameStyleModuleResult
			})
		}) else nil
	})
end