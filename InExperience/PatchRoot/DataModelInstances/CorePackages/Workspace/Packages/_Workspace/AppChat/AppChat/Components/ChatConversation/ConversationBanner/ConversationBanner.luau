-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local CryoModule = require(Parent.Cryo)
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local _ = require(AppChat.types)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UseChatPagePaddingModule = require(AppChat.Contexts.ChatPagePadding.useChatPagePadding)
local Data = {
	actionText = "PLACEHOLDER Action",
	bodyText = "PLACEHOLDER Body",
	onActivated = function() end,
	onDismissed = function() end
}

return ReactModule.memo(function(p1)
	-- upvalues: CryoModule (copy), Data (copy), UseTokensFunction (copy), UseChatPagePaddingModule (copy), ReactModule (copy), FoundationModule (copy)
	local UnionResult = CryoModule.Dictionary.union(Data, p1)
	local Medium = UseTokensFunction().Padding.Medium
	local UseChatPagePaddingModuleResult = UseChatPagePaddingModule()
	
	return ReactModule.createElement(FoundationModule.View, {
		tag = "row gap-medium align-y-center size-full-0 auto-y bg-shift-200",
		padding = {
			left = UDim.new(0, UseChatPagePaddingModuleResult.left),
			right = UDim.new(0, UseChatPagePaddingModuleResult.right),
			top = UDim.new(0, Medium),
			bottom = UDim.new(0, Medium)
		},
		LayoutOrder = UnionResult.layoutOrder
	}, {
		BodyText = ReactModule.createElement(FoundationModule.Text, {
			tag = "text-title-medium text-align-x-left text-truncate-end content-emphasis auto-y fill",
			LayoutOrder = 1,
			Text = UnionResult.bodyText
		}),
		ActionContainer = ReactModule.createElement(FoundationModule.View, {
			LayoutOrder = 2,
			tag = "row gap-small align-y-center auto-xy"
		}, {
			ActionButton = ReactModule.createElement(FoundationModule.Button, {
				LayoutOrder = 1,
				text = UnionResult.actionText,
				onActivated = UnionResult.onActivated,
				size = FoundationModule.Enums.InputSize.Small
			}),
			CloseButton = ReactModule.createElement(FoundationModule.View, {
				LayoutOrder = 2,
				tag = "auto-xy x-default-transparent radius-small padding-xsmall",
				onActivated = UnionResult.onDismissed
			}, {
				Icon = ReactModule.createElement(FoundationModule.Icon, {
					size = FoundationModule.Enums.IconSize.Large,
					name = FoundationModule.Enums.IconName.X
				})
			})
		})
	})
end)