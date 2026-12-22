local Parent = script:FindFirstAncestor("AppComposition").Parent
local GetStoreModule = require(Parent.DesignTokens.getStore)
local WholePixelsModule = require(Parent.LayoutCore.wholePixels)
local SignalsModule = require(Parent.Signals)
local ActiveValueSetModule = require(script.Parent.ActiveValueSet)
local CompositionConfigModule = require(script.Parent.CompositionConfig)

return function(p1)
	-- upvalues: ActiveValueSetModule (copy), SignalsModule (copy), CompositionConfigModule (copy), GetStoreModule (copy), WholePixelsModule (copy)
	local function _()
		-- upvalues: p1 (copy)
		return p1.getDisplayStore()
	end
	
	local Computed = SignalsModule.createComputed(function(p2)
		-- upvalues: ActiveValueSetModule (copy), p1 (copy)
		return ActiveValueSetModule.resolveBreakpoint(p1.getDisplayStore().getDesignSpaceViewportWidth(p2))
	end)
	local Computed1 = SignalsModule.createComputed(function(p2)
		-- upvalues: CompositionConfigModule (upval), Computed (copy), GetStoreModule (upval)
		return CompositionConfigModule.getBaseConfig(Computed(p2), GetStoreModule().getTokens(p2))
	end)
	
	local function maxWidthsWith(Margin: number, p2)
		-- upvalues: p1 (copy), WholePixelsModule (upval), ActiveValueSetModule (copy)
		local PlatformScale: number = p1.getDisplayStore().getPlatformScale(p2)
		local PlatformScale1 = if PlatformScale > 0 then PlatformScale else 1
		
		return {
			discovery = WholePixelsModule(ActiveValueSetModule.maxWidths.discovery * PlatformScale1) + Margin * 2,
			detail = WholePixelsModule(ActiveValueSetModule.maxWidths.detail * PlatformScale1) + Margin * 2
		}
	end
	
	local function computeLayoutsAhead(p2)
		-- upvalues: Computed (copy), GetStoreModule (upval), ActiveValueSetModule (copy), CompositionConfigModule (upval), maxWidthsWith (copy), p1 (copy)
		local ComputedResult = Computed(p2)
		local Tokens = GetStoreModule().getTokens(p2)
		local Tiers = {}
		local IsResolveBreakpointResultMatch = ActiveValueSetModule.resolveBreakpoint(0) == ComputedResult
		for _, breakpointStart in ActiveValueSetModule.breakpointStarts do
			if IsResolveBreakpointResultMatch then
				local Margin = CompositionConfigModule.getBaseConfig(breakpointStart.breakpoint, Tokens).margin
				table.insert(Tiers, {
					width = breakpointStart.width,
					margin = Margin,
					maxWidths = maxWidthsWith(Margin, p2)
				})
			elseif breakpointStart.breakpoint == ComputedResult then
				IsResolveBreakpointResultMatch = true
			end
		end
		return {
			viewportWidth = p1.getDisplayStore().getDesignSpaceViewportWidth(p2),
			tiers = Tiers
		}
	end
	
	local Computed2 = nil
	
	return {
		values = ActiveValueSetModule,
		getBreakpoint = Computed,
		getBreakpointY = SignalsModule.createComputed(function(p3)
			-- upvalues: p1 (copy), ActiveValueSetModule (copy)
			local PlatformScale: number = p1.getDisplayStore().getPlatformScale(p3)
			
			return ActiveValueSetModule.resolveBreakpointY(p1.getDisplayStore().getViewportSize(p3).Y / (if PlatformScale > 0 then PlatformScale else 1))
		end),
		getLayout = Computed1,
		getMaxWidths = SignalsModule.createComputed(function(p3)
			-- upvalues: maxWidthsWith (copy), Computed1 (copy)
			return (maxWidthsWith(Computed1(p3).margin, p3))
		end),
		getLayoutsAhead = function(p3)
			-- upvalues: Computed2 (ref), SignalsModule (upval), computeLayoutsAhead (copy)
			if Computed2 == nil then
				Computed2 = SignalsModule.createComputed(computeLayoutsAhead)
			end
			return Computed2(p3)
		end
	}
end