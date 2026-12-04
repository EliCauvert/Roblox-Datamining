local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local ReactModule = require(Parent.React)
local FFlagSduiOptionSelectorFeed = require(Parent.SharedFlags).FFlagSduiOptionSelectorFeed
local OptionSelectorFeedContextModule = require(script.Parent.OptionSelectorFeedContext)
local UseOptionSelectorRowModule = require(script.Parent.useOptionSelectorRow)

return ReactModule.memo(function(p1)
	-- upvalues: FFlagSduiOptionSelectorFeed (copy), ReactModule (copy), OptionSelectorFeedContextModule (copy), UseOptionSelectorRowModule (copy)
	return (UseOptionSelectorRowModule(p1, if FFlagSduiOptionSelectorFeed then ReactModule.useContext(OptionSelectorFeedContextModule) else nil))
end)