-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Parent = script.Parent.Parent.Parent
local Parent1 = Parent.Parent
local ReactModule = require(Parent1.React)
local Text = require(Parent1.Foundation).Text
local LeaderboardRowShellModule = require(Parent.Components.Presentation.LeaderboardRowShell)
local PeopleCellModule = require(Parent.Components.Presentation.PeopleCell)
local LeaderboardTextCellModule = require(Parent.Components.Presentation.LeaderboardTextCell)
local FFlagPlayerListContrastingTeamTextModule = require(Parent.Flags.FFlagPlayerListContrastingTeamText)
local _ = require(Parent.Common.computeStatColumns)
local GameTextTranslatorContextModule = require(Parent.Common.GameTextTranslatorContext)
local GetPeopleHeaderLabelModule = require(Parent.Common.getPeopleHeaderLabel)
local FFlagPlayerListLocalizeGameTextModule = require(Parent.Flags.FFlagPlayerListLocalizeGameText)

return ReactModule.memo(function(p1)
	-- upvalues: FFlagPlayerListLocalizeGameTextModule (copy), ReactModule (copy), GameTextTranslatorContextModule (copy), GetPeopleHeaderLabelModule (copy), PeopleCellModule (copy), FFlagPlayerListContrastingTeamTextModule (copy), Text (copy), LeaderboardTextCellModule (copy), LeaderboardRowShellModule (copy)
	local UseContextResult = if FFlagPlayerListLocalizeGameTextModule then ReactModule.useContext(GameTextTranslatorContextModule) else nil
	local PeopleHeaderLabelModule = if FFlagPlayerListLocalizeGameTextModule then GetPeopleHeaderLabelModule() else "People"
	local StatColumns = p1.statColumns or {}
	local Elements = {
		PeopleHeader = ReactModule.createElement(PeopleCellModule, {
			layoutOrder = 1,
			textTag = "size-full text-caption-small text-align-x-left content-emphasis",
			displayName = PeopleHeaderLabelModule
		})
	}
	
	for i, StatColumn in ipairs(StatColumns) do
		if FFlagPlayerListContrastingTeamTextModule then
			Elements[`StatHeader_{StatColumn.name}`] = ReactModule.createElement(Text, {
				tag = "text-caption-small text-align-x-left clip content-emphasis",
				Text = if UseContextResult then UseContextResult(StatColumn.name) else StatColumn.name,
				Size = UDim2.fromOffset(p1.statWidth, p1.headerHeight),
				LayoutOrder = i + 1
			})
		else
			Elements[`StatHeader_{StatColumn.name}`] = ReactModule.createElement(LeaderboardTextCellModule, {
				textTag = "size-full text-caption-small text-align-x-left content-emphasis",
				text = if UseContextResult then UseContextResult(StatColumn.name) else StatColumn.name,
				width = p1.statWidth,
				rowHeight = p1.headerHeight,
				layoutOrder = i + 1
			})
		end
	end
	return ReactModule.createElement(LeaderboardRowShellModule, {
		rowHeight = p1.headerHeight,
		layoutOrder = p1.layoutOrder
	}, Elements)
end)