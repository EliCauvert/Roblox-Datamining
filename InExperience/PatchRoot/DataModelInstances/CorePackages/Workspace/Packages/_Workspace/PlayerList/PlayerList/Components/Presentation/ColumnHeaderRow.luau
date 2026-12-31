local Parent = script.Parent.Parent.Parent
local Parent1 = Parent.Parent
local ReactModule = require(Parent1.React)
local Text = require(Parent1.Foundation).Text
local LeaderboardRowShellModule = require(Parent.Components.Presentation.LeaderboardRowShell)
local PeopleCellModule = require(Parent.Components.Presentation.PeopleCell)
local _ = require(Parent.Common.computeStatColumns)
local GameTextTranslatorContextModule = require(Parent.Common.GameTextTranslatorContext)
local GetPeopleHeaderLabelModule = require(Parent.Common.getPeopleHeaderLabel)
local FFlagPlayerListLocalizeGameTextModule = require(Parent.Flags.FFlagPlayerListLocalizeGameText)

return ReactModule.memo(function(p1)
	-- upvalues: FFlagPlayerListLocalizeGameTextModule (copy), ReactModule (copy), GameTextTranslatorContextModule (copy), GetPeopleHeaderLabelModule (copy), PeopleCellModule (copy), Text (copy), LeaderboardRowShellModule (copy)
	local UseContextResult = if FFlagPlayerListLocalizeGameTextModule then ReactModule.useContext(GameTextTranslatorContextModule) else nil
	local config = {
		PeopleHeader = ReactModule.createElement(PeopleCellModule, {
			layoutOrder = 1,
			textTag = "size-full text-caption-small text-align-x-left content-emphasis",
			displayName = if FFlagPlayerListLocalizeGameTextModule then GetPeopleHeaderLabelModule() else "People"
		})
	}
	
	for i, value in ipairs(p1.statColumns or {}) do
		config[`StatHeader_{value.name}`] = ReactModule.createElement(Text, {
			tag = "text-caption-small text-align-x-left clip content-emphasis",
			Text = if UseContextResult then UseContextResult(value.name) else value.name,
			Size = UDim2.fromOffset(p1.statWidth, p1.headerHeight),
			LayoutOrder = i + 1
		})
	end
	return ReactModule.createElement(LeaderboardRowShellModule, {
		rowHeight = p1.headerHeight,
		layoutOrder = p1.layoutOrder
	}, config)
end)