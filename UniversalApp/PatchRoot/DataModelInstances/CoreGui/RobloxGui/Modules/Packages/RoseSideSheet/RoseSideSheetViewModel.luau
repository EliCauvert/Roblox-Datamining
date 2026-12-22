local Parent = script:FindFirstAncestor("RoseSideSheet").Parent
local FlyoutSidePanelFlagsModule = require(Parent.FlyoutSidePanel.FlyoutSidePanelFlags)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local GetFunction = require(Parent.AppShell.navigationStructureOf).get
local CatalogModule = require(Parent.RoseChrome.catalog)
local LogStubModule = require(Parent.RoseChrome.logStub)
local SignalsModule = require(Parent.Signals)

local function _(p1)
	-- upvalues: SignalsModule (copy)
	return SignalsModule.createComputed(function(_)
		-- upvalues: p1 (copy)
		return p1
	end)
end

local config = {
	debugSettings = {
		route = "DebugSettings",
		isOn = FlyoutSidePanelFlagsModule.FFlagDebugEnableDebugSettings
	}
}

return function(_)
	-- upvalues: GetRuntimeHostFunction (copy), GetFunction (copy), CatalogModule (copy), config (copy), SignalsModule (copy), LogStubModule (copy)
	local RuntimeHost = GetRuntimeHostFunction()
	local GetResult = GetFunction(RuntimeHost)
	local List = {}
	
	for _, row in CatalogModule.rows do
		local Entry = config[row.id]
		
		if Entry == nil or Entry.isOn and GetResult ~= nil and GetResult.canOpen(Entry.route) then
			table.insert(List, row)
		end
	end
	local Experience = CatalogModule.experience
	local Computed = SignalsModule.createComputed(function(_)
		-- upvalues: Experience (copy)
		return Experience
	end)
	local Controls = CatalogModule.controls
	local Computed1 = SignalsModule.createComputed(function(_)
		-- upvalues: Controls (copy)
		return Controls
	end)
	local Footer = CatalogModule.footer
	
	return {
		experience = Computed,
		controls = Computed1,
		rows = SignalsModule.createComputed(function(_)
			-- upvalues: List (copy)
			return List
		end),
		footer = SignalsModule.createComputed(function(_)
			-- upvalues: Footer (copy)
			return Footer
		end),
		onActivate = function(p1)
			-- upvalues: RuntimeHost (copy), LogStubModule (upval)
			local Navigation = RuntimeHost.navigation
			
			if p1 == "chartsWindow" then
				Navigation.navigate("Games")
				
				return
			end
			if p1 == "chartsSheet" then
				Navigation.goBack()
				RuntimeHost.showSheet("Games")
				
				return
			end
			if p1 == "chartsDialog" then
				Navigation.goBack()
				RuntimeHost.showDialog({ route = "Games" })
				
				return
			end
			if p1 == "debugSettings" then
				Navigation.navigate("DebugSettings")
				
				return
			else
				LogStubModule(p1)
			end
		end
	}
end