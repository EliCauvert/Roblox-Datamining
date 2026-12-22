local Parent = script:FindFirstAncestor("AppChromeContributions").Parent
local CreateHeaderBarActionModule = require(Parent.AppChromeContributions.Generated.View.React.createHeaderBarAction)
local TitleWidgetModule = require(Parent.AppChromeContributions.Generated.View.React.TitleWidget)

return function(p1)
	-- upvalues: CreateHeaderBarActionModule (copy), TitleWidgetModule (copy)
	return {
		HeaderBarAction = CreateHeaderBarActionModule(p1),
		TitleWidget = TitleWidgetModule
	}
end