local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local UseExperienceDetailsModule = require(Moments.Hooks.useExperienceDetails)
local Text = FoundationModule.Text

return function(Frame)
	-- upvalues: UseExperienceDetailsModule (copy), ReactModule (copy), Text (copy)
	local UseExperienceDetailsModuleResult = UseExperienceDetailsModule(if Frame.title == "" then Frame.universeId else nil)
	local Name = if Frame.title == "" then UseExperienceDetailsModuleResult.name or "" else Frame.title
	
	return if Name == "" then nil else ReactModule.createElement(Text, {
		tag = "size-full-0 auto-y text-label-medium text-align-x-left text-truncate-end content-emphasis",
		testId = "--moments-search-experience-caption",
		LayoutOrder = Frame.LayoutOrder,
		Text = Name
	})
end