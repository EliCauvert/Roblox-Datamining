local Parent = script:FindFirstAncestor("AppChromeContributions").Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local AppChromeContributionsErrorsModule = require(script.Parent.Parent.Parent.AppChromeContributionsErrors)
local AppChromeContributions = require(Parent.Host.createLogger)("AppChromeContributions")
local config = {
	robloxLogo = function()
		-- upvalues: Parent (copy)
		return require(Parent.AppChromeContributions.View.React.RobloxLogoHeaderWidget)
	end
}

return TypedReactModule.memo(function(p1)
	-- upvalues: config (copy), AppChromeContributions (copy), AppChromeContributionsErrorsModule (copy), TypedReactModule (copy)
	local Entry = config[p1.widget]
	
	if Entry == nil then
		local Message: string = `no top bar title widget for "{p0.widget}" (AppChromeContributions headerWidgets)`
		AppChromeContributions.warning(Message)
		AppChromeContributionsErrorsModule.report("unknownWidget", Message, nil)
		
		return nil
	else
		return TypedReactModule.createElement(Entry())
	end
end)