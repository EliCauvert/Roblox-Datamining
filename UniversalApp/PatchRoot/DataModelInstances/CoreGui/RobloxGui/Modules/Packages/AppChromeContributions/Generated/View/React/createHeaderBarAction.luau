local Parent = script:FindFirstAncestor("AppChromeContributions").Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local AppChromeContributionsErrorsModule = require(script.Parent.Parent.Parent.AppChromeContributionsErrors)
local HeaderActionWidgetsModule = require(script.Parent.headerActionWidgets)
local AppChromeContributions = require(Parent.Host.createLogger)("AppChromeContributions")

return function(Callback)
	-- upvalues: HeaderActionWidgetsModule (copy), AppChromeContributions (copy), AppChromeContributionsErrorsModule (copy), TypedReactModule (copy)
	return TypedReactModule.memo(function(p1)
		-- upvalues: HeaderActionWidgetsModule (upval), AppChromeContributions (upval), AppChromeContributionsErrorsModule (upval), Callback (copy), TypedReactModule (upval)
		local HeaderActionWidgetsModuleEntry = HeaderActionWidgetsModule[p1.action]
		
		if HeaderActionWidgetsModuleEntry == nil then
			local Message: string = `no top bar widget for header action "{p0.action}" (AppChromeContributions headerWidgets)`
			AppChromeContributions.warning(Message)
			AppChromeContributionsErrorsModule.report("unknownWidget", Message, nil)
			
			return nil
		else
			return TypedReactModule.createElement(HeaderActionWidgetsModuleEntry(), {
				action = p1.action,
				entryKey = p1.entryKey,
				headerKey = p1.headerKey,
				form = p1.form,
				shell = p1.shell,
				widgets = Callback(p1.headerKey)
			})
		end
	end)
end