local Parent = script:FindFirstAncestor("RobloxApp").Parent
local UniversalAppRootModule = require(Parent.UniversalAppRoot.View.React.UniversalAppRoot)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local RobloxAppModule = require(Parent.RobloxApp.RobloxApp)
local RegisterAppSduiModule = require(Parent.AppSdui.View.React.registerAppSdui)

return function(p1)
	-- upvalues: TypedReactModule (copy), RobloxAppModule (copy), RegisterAppSduiModule (copy), UniversalAppRootModule (copy)
	local UseMemoResult = TypedReactModule.useMemo(function()
		-- upvalues: RobloxAppModule (upval), RegisterAppSduiModule (upval), p1 (copy)
		return RobloxAppModule.createRobloxApp({
			sduiRegistrations = RegisterAppSduiModule,
			startupWatch = p1.watch,
			registry = p1.registry,
			pageStrings = p1.pageStrings
		})
	end, { p1.registry, p1.pageStrings })
	TypedReactModule.useEffect(function()
		-- upvalues: UseMemoResult (copy)
		return function()
			-- upvalues: UseMemoResult (upval)
			UseMemoResult.destroy()
		end
	end, { UseMemoResult })
	
	return TypedReactModule.createElement(UniversalAppRootModule, { app = UseMemoResult.app })
end