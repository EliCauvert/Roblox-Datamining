local SocialCommon = script:FindFirstAncestor("SocialCommon")
local Parent = SocialCommon.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local _ = require(SocialCommon.Enums.ChatEntryOption)
local Checkbox = FoundationModule.Checkbox
local Text = FoundationModule.Text
local View = FoundationModule.View

return function(p1)
	-- upvalues: ReactModule (copy), Checkbox (copy), View (copy), Text (copy)
	local Elements = {}
	
	for LayoutOrder, option in p1.options do
		Elements[option.option] = ReactModule.createElement(Checkbox, {
			isChecked = option.isChecked,
			label = option.label,
			onActivated = function(p2)
				-- upvalues: p1 (copy), option (copy)
				p1.onToggleOption(option.option, p2)
			end,
			LayoutOrder = LayoutOrder,
			testId = `chat-entry-debug-config-{option.option}`
		})
	end
	return ReactModule.createElement(View, {
		tag = "col auto-y size-full-0 gap-small padding-large",
		testId = "chat-entry-debug-config",
		LayoutOrder = p1.layoutOrder
	}, {
		Title = ReactModule.createElement(Text, {
			tag = "auto-xy text-heading-small content-emphasis",
			LayoutOrder = 1,
			Text = p1.title
		}),
		Description = ReactModule.createElement(Text, {
			tag = "size-full-0 auto-y text-wrap text-body-small content-muted",
			LayoutOrder = 2,
			Text = p1.description
		}),
		Options = ReactModule.createElement(View, {
			tag = "col auto-y size-full-0 gap-small",
			LayoutOrder = 3
		}, Elements)
	})
end