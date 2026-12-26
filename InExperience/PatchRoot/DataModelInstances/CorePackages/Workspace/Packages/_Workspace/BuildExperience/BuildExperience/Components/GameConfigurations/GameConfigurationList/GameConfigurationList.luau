-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.2ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local FFlagBuildExperienceConfigurationRowTelemetryModule = require(BuildExperience.Flags.FFlagBuildExperienceConfigurationRowTelemetry)
local FFlagBuildExperienceSuggestedContentRatingModule = require(BuildExperience.Flags.FFlagBuildExperienceSuggestedContentRating)
local Icon = FoundationModule.Icon
local List = FoundationModule.List
local Text = FoundationModule.Text
local View = FoundationModule.View
local IconSize = FoundationModule.Enums.IconSize
local InputSize = FoundationModule.Enums.InputSize

local function GameConfigurationListItem(Frame: Frame)
	-- upvalues: FFlagBuildExperienceConfigurationRowTelemetryModule (copy), ReactModule (copy), Icon (copy), IconSize (copy), List (copy)
	local Row = Frame.row
	local IsIsDisabled = Row.isDisabled == true
	local OnActivatedFunction = Row.onActivated
	local OnRowActivated = if FFlagBuildExperienceConfigurationRowTelemetryModule then Frame.onRowActivated else nil
	local Id = Row.id
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: FFlagBuildExperienceConfigurationRowTelemetryModule (upval), OnRowActivated (copy), Id (copy), OnActivatedFunction (copy)
		if FFlagBuildExperienceConfigurationRowTelemetryModule and OnRowActivated ~= nil then
			OnRowActivated(Id)
		end
		if OnActivatedFunction ~= nil then
			OnActivatedFunction()
		end
	end, {
		OnActivatedFunction,
		OnRowActivated,
		if FFlagBuildExperienceConfigurationRowTelemetryModule then Id else nil
	})
	local Element = ReactModule.createElement(List.Item, {
		LayoutOrder = Frame.LayoutOrder,
		title = Row.title,
		description = Row.description,
		trailing = if Row.trailingIcon then ReactModule.createElement(Icon, {
			tag = "auto-xy content-default",
			name = Row.trailingIcon,
			size = IconSize.Large,
			testId = `{Frame.testId}-trailing-icon`
		}) else nil,
		onActivated = if OnActivatedFunction == nil or IsIsDisabled then nil else UseResult,
		testId = Frame.testId
	})
	
	if IsIsDisabled then
		return ReactModule.createElement("CanvasGroup", {
			BackgroundTransparency = 1,
			GroupTransparency = 0.5,
			LayoutOrder = Frame.LayoutOrder,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y
		}, { Item = Element })
	else
		return Element
	end
end

return function(p1)
	-- upvalues: ReactModule (copy), GameConfigurationListItem (copy), FFlagBuildExperienceConfigurationRowTelemetryModule (copy), View (copy), Text (copy), FFlagBuildExperienceSuggestedContentRatingModule (copy), List (copy), InputSize (copy)
	local TestId = p1.testId or "game-configuration-list"
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p1 (copy), ReactModule (upval), GameConfigurationListItem (upval), FFlagBuildExperienceConfigurationRowTelemetryModule (upval), TestId (copy)
		local Elements = {}
		
		for LayoutOrder, Row in p1.rows do
			Elements[Row.id] = ReactModule.createElement(GameConfigurationListItem, {
				LayoutOrder = LayoutOrder,
				row = Row,
				onRowActivated = if FFlagBuildExperienceConfigurationRowTelemetryModule then p1.onRowActivated else nil,
				testId = `{TestId}-row-{Row.id}`
			})
		end
		return Elements
	end, {
		p1.rows,
		TestId,
		if FFlagBuildExperienceConfigurationRowTelemetryModule then p1.onRowActivated else nil
	})
	
	return ReactModule.createElement(View, {
		tag = "col gap-medium size-full-0 auto-y",
		LayoutOrder = p1.layoutOrder,
		testId = TestId
	}, {
		Header = ReactModule.createElement(View, {
			LayoutOrder = 1,
			tag = "col gap-xsmall size-full-0 auto-y"
		}, {
			Title = ReactModule.createElement(Text, {
				LayoutOrder = 1,
				tag = "size-full-0 auto-y text-title-large text-align-x-left content-default",
				Text = p1.title,
				testId = `{TestId}-title`
			}),
			Body = if p1.body then ReactModule.createElement(Text, {
				LayoutOrder = 2,
				tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-default",
				Text = p1.body,
				testId = `{TestId}-body`
			}) else nil
		}),
		BeforeRows = if FFlagBuildExperienceSuggestedContentRatingModule then p1.beforeRows else nil,
		Rows = ReactModule.createElement(List.Root, {
			isContained = true,
			LayoutOrder = if FFlagBuildExperienceSuggestedContentRatingModule and p1.beforeRows ~= nil then 3 else 2,
			hasDivider = { hasDivider = true, isInset = false },
			size = InputSize.Medium
		}, UseMemoResult)
	})
end