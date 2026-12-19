local Parent = script:FindFirstAncestor("AppFrameworkDemo").Parent
local UniversalAppRootModule = require(Parent.UniversalAppRoot.View.React.UniversalAppRoot)
local DemoSessionModule = require(Parent.RobloxAppHost.demoSession)
local ConfiguredCreateDemoAppModule = require(Parent.AppFrameworkDemo.configuredCreateDemoApp)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsReactModule = require(Parent.SignalsReact)
local RegisterAppSduiModule = require(Parent.AppSdui.View.React.registerAppSdui)

return function(p1)
	-- upvalues: SignalsReactModule (copy), DemoSessionModule (copy), TypedReactModule (copy), ConfiguredCreateDemoAppModule (copy), RegisterAppSduiModule (copy), UniversalAppRootModule (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState(DemoSessionModule.fixtures)
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(DemoSessionModule.reloads)
	local UseMemoResult = TypedReactModule.useMemo(function()
		-- upvalues: ConfiguredCreateDemoAppModule (upval), UseSignalStateResult (copy), RegisterAppSduiModule (upval), p1 (copy)
		return ConfiguredCreateDemoAppModule(UseSignalStateResult, {
			sduiRegistrations = RegisterAppSduiModule,
			startupWatch = p1.watch,
			registry = p1.registry,
			pageStrings = p1.pageStrings
		})
	end, {
		UseSignalStateResult,
		UseSignalStateResult1,
		p1.watch,
		p1.registry,
		p1.pageStrings
	})
	TypedReactModule.useEffect(function()
		-- upvalues: UseMemoResult (copy)
		return function()
			-- upvalues: UseMemoResult (upval)
			UseMemoResult.destroy()
		end
	end, { UseMemoResult })
	
	return TypedReactModule.createElement(UniversalAppRootModule, {
		app = UseMemoResult.app,
		key = `App-{UseSignalStateResult}-{UseSignalStateResult1}`
	})
end