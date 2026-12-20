local Parent = script:FindFirstAncestor("AppFrameworkDemo").Parent
local StartAppModule = require(Parent.UniversalAppRoot.startApp)
local DevPagesModule = require(Parent.DevPages.DevPages)
local HostScopeModule = require(Parent.Host.HostScope)
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local CreateRobloxAppHostModule = require(Parent.RobloxAppHost.createRobloxAppHost)
local RecordedFixturesModule = require(Parent.RobloxAppHost.recordedFixtures)

return function(p1, Tbl)
	-- upvalues: Parent (copy), StartAppModule (copy), CreateRobloxAppHostModule (copy), RecordedFixturesModule (copy), DevPagesModule (copy), RuntimeHostModule (copy), HostScopeModule (copy)
	local v1 = nil
	local Copy = table.clone(Tbl)
	
	function Copy.sduiRegistrations()
		-- upvalues: Tbl (copy), Parent (upval)
		if Tbl.sduiRegistrations then
			Tbl.sduiRegistrations()
		end
		require(Parent.MockBundledSduiPage.Generated.DevTemplateOverlay)()
	end
	
	local StartAppModuleResult = StartAppModule(function()
		-- upvalues: CreateRobloxAppHostModule (upval), p1 (copy), RecordedFixturesModule (upval), DevPagesModule (upval), RuntimeHostModule (upval), v1 (ref)
		local RobloxAppHostModule = CreateRobloxAppHostModule({
			fixtures = if p1 then RecordedFixturesModule(DevPagesModule) else {}
		})
		RuntimeHostModule.setRuntimeHost(RobloxAppHostModule)
		v1 = RobloxAppHostModule
	end, Copy)
	
	return {
		app = StartAppModuleResult,
		destroy = function()
			-- upvalues: StartAppModuleResult (copy), v1 (ref), RuntimeHostModule (upval), HostScopeModule (upval)
			if StartAppModuleResult then
				StartAppModuleResult.destroy()
			end
			if v1 ~= nil and RuntimeHostModule.isRuntimeHost(v1) then
				local ReportErrorFunction = v1.analytics.reportError
				HostScopeModule.disposeAll(function(p2, HostScope)
					-- upvalues: ReportErrorFunction (copy)
					ReportErrorFunction(p2, { hostScope = HostScope })
				end)
			end
		end
	}
end