local Parent = script:FindFirstAncestor("Impressions").Parent
local HostScopedModule = require(Parent.Host.hostScoped)
local ObservePulseModule = require(Parent.Pulse.observePulse)
local CreateViewportBoundsStoreModule = require(script.Parent.createViewportBoundsStore)
local CreateVisibilityScanModule = require(script.Parent.createVisibilityScan)
local ImpressionsVisibilityScanRegistries = HostScopedModule("Impressions.visibilityScanRegistries", function(_)
	local List = {}
	
	local function endEntry(Value)
		-- upvalues: List (copy)
		local FoundIndex: number? = table.find(List, Value)
		
		if FoundIndex then
			table.remove(List, FoundIndex)
		end
		Value.scan.destroy()
		Value.bounds.destroy()
		Value.bounds.release()
	end
	
	return {
		entries = List,
		endEntry = endEntry,
		dispose = function()
			-- upvalues: List (copy), endEntry (copy)
			for _, value in table.clone(List) do
				endEntry(value)
			end
		end
	}
end)

local function _(p1, p2): boolean
	return p1.contentBounds == p2.contentBounds and (p1.paneBounds == p2.paneBounds and (p1.container == p2.container and (p1.shouldRespectClipAncestors == p2.shouldRespectClipAncestors and p1.clock == p2.clock))) and p1.timing.intervalSec == p2.timing.intervalSec
end

return function(Options)
	-- upvalues: ImpressionsVisibilityScanRegistries (copy), CreateViewportBoundsStoreModule (copy), CreateVisibilityScanModule (copy), ObservePulseModule (copy)
	local GetResult = ImpressionsVisibilityScanRegistries.get()
	
	local function _()
		-- upvalues: GetResult (copy), Options (copy)
		for _, entry in GetResult.entries do
			local Options1 = entry.options
			
			if Options1.contentBounds == Options.contentBounds and (Options1.paneBounds == Options.paneBounds and (Options1.container == Options.container and (Options1.shouldRespectClipAncestors == Options.shouldRespectClipAncestors and (Options1.clock == Options.clock and Options1.timing.intervalSec == Options.timing.intervalSec)))) then
				return entry
			end
		end
		return nil
	end
	
	return {
		register = function(p1, p2)
			-- upvalues: GetResult (copy), Options (copy), CreateViewportBoundsStoreModule (upval), CreateVisibilityScanModule (upval), ObservePulseModule (upval)
			local Value = nil
			
			for _, entry in GetResult.entries do
				local Options1 = entry.options
				
				if Options1.contentBounds == Options.contentBounds and (Options1.paneBounds == Options.paneBounds and (Options1.container == Options.container and (Options1.shouldRespectClipAncestors == Options.shouldRespectClipAncestors and (Options1.clock == Options.clock and Options1.timing.intervalSec == Options.timing.intervalSec)))) then
					Value = entry
					break
				end
			end
			if Value == nil then
				local ViewportBoundsStoreModule = CreateViewportBoundsStoreModule(Options.contentBounds, Options.paneBounds, Options.container, Options.shouldRespectClipAncestors)
				local config = {
					registrations = 0,
					options = Options,
					bounds = ViewportBoundsStoreModule,
					scan = CreateVisibilityScanModule({
						getBounds = ViewportBoundsStoreModule.getBounds,
						getFillBounds = if Options.container or Options.paneBounds then ViewportBoundsStoreModule.getScreenBounds else nil,
						timing = Options.timing,
						clock = Options.clock
					})
				}
				table.insert(GetResult.entries, config)
				Value = config
			end
			Value.registrations += 1
			local RegisterResult = Value.scan.register(p1)
			local ObservePulseModuleResult = if p2 then ObservePulseModule(p2, Value.scan.request) else nil
			local Flag = false
			
			return {
				request = Value.scan.request,
				requestAfterLayout = Value.scan.requestAfterLayout,
				remove = function()
					-- upvalues: Flag (ref), ObservePulseModuleResult (copy), RegisterResult (copy), Value (copy), GetResult (upval)
					if Flag then return end
					Flag = true
					
					if ObservePulseModuleResult then
						ObservePulseModuleResult()
					end
					RegisterResult()
					Value.registrations -= 1
					
					if Value.registrations == 0 and table.find(GetResult.entries, Value) ~= nil then
						GetResult.endEntry(Value)
					end
				end
			}
		end
	}
end