local GetStoreModule = require(script:FindFirstAncestor("FoundationChrome").Parent.DesignTokens.getStore)
local ContainedNavMetricsModule = require(script.Parent.containedNavMetrics)
local HeaderBarHeightModule = require(script.Parent.headerBarHeight)
local HeaderBarWidthsModule = require(script.Parent.headerBarWidths)
local HeaderTitleWidthModule = require(script.Parent.headerTitleWidth)
local NavigationBarHeightModule = require(script.Parent.navigationBarHeight)
local TrailingGroupsModule = require(script.Parent.trailingGroups)
local NavigationRailExpandModule = require(script.Parent.navigationRailExpand)
local NavigationRailWidthModule = require(script.Parent.navigationRailWidth)
local SubtabRowHeightModule = require(script.Parent.subtabRowHeight)

return function(p1)
	-- upvalues: GetStoreModule (copy), HeaderBarHeightModule (copy), HeaderBarWidthsModule (copy), TrailingGroupsModule (copy), HeaderTitleWidthModule (copy), NavigationBarHeightModule (copy), NavigationRailWidthModule (copy), ContainedNavMetricsModule (copy), NavigationRailExpandModule (copy), SubtabRowHeightModule (copy)
	local StoreModule = GetStoreModule()
	
	local function tokens(p2)
		-- upvalues: StoreModule (copy)
		return StoreModule.getTokens(p2)
	end
	
	return table.freeze({
		headerBarHeight = function(p2, p3)
			-- upvalues: HeaderBarHeightModule (upval), tokens (copy)
			return HeaderBarHeightModule(p2, tokens(p3))
		end,
		headerRow = table.freeze({
			frame = function(p2, p3, p4, p5, p6)
				-- upvalues: HeaderBarWidthsModule (upval), tokens (copy)
				return HeaderBarWidthsModule.frame(p2, p3, p4, p5, tokens(p6))
			end,
			trailingInset = function(p2, p3, p4, p5, p6)
				-- upvalues: HeaderBarWidthsModule (upval), tokens (copy)
				return HeaderBarWidthsModule.trailingInset(p2, p3, p4, p5, tokens(p6))
			end,
			rowLeading = function(p2, p3, p4, p5, p6)
				-- upvalues: HeaderBarWidthsModule (upval), tokens (copy)
				return HeaderBarWidthsModule.rowLeading(p2, p3, p4, p5, tokens(p6))
			end,
			row = function(p2, p3)
				-- upvalues: HeaderBarWidthsModule (upval), tokens (copy)
				return HeaderBarWidthsModule.row(p2, tokens(p3))
			end,
			contentInset = function(p2)
				-- upvalues: HeaderBarWidthsModule (upval), tokens (copy)
				return HeaderBarWidthsModule.contentInset(tokens(p2))
			end,
			fieldHeight = function(p2)
				-- upvalues: HeaderBarWidthsModule (upval), tokens (copy)
				return HeaderBarWidthsModule.fieldHeight(tokens(p2))
			end,
			leadingRowField = function(p2, p3)
				-- upvalues: HeaderBarWidthsModule (upval), tokens (copy)
				return HeaderBarWidthsModule.leadingRowField(p2, tokens(p3))
			end,
			slotGap = function(p2)
				-- upvalues: HeaderBarWidthsModule (upval), tokens (copy)
				return HeaderBarWidthsModule.slotGap(tokens(p2))
			end,
			slotGeometry = function(p2)
				-- upvalues: HeaderBarWidthsModule (upval), tokens (copy)
				return HeaderBarWidthsModule.slotGeometry(tokens(p2))
			end,
			contentGap = function(p2)
				-- upvalues: HeaderBarWidthsModule (upval), tokens (copy)
				return HeaderBarWidthsModule.contentGap(tokens(p2))
			end,
			leadingGap = function(p2)
				-- upvalues: HeaderBarWidthsModule (upval), tokens (copy)
				return HeaderBarWidthsModule.leadingGap(tokens(p2))
			end,
			trailingGap = function(p2)
				-- upvalues: HeaderBarWidthsModule (upval), tokens (copy)
				return HeaderBarWidthsModule.trailingGap(tokens(p2))
			end,
			iconRun = function(CountCustom, p2)
				-- upvalues: HeaderBarWidthsModule (upval), tokens (copy)
				return HeaderBarWidthsModule.iconRun(CountCustom, tokens(p2))
			end,
			iconButton = function(p2)
				-- upvalues: HeaderBarWidthsModule (upval), tokens (copy)
				return HeaderBarWidthsModule.iconButton(tokens(p2))
			end,
			trailingWidth = function(p2, Callback, p3): number
				-- upvalues: TrailingGroupsModule (upval), HeaderBarWidthsModule (upval), tokens (copy)
				local TrailingGroupsModuleResult = TrailingGroupsModule(p2)
				local NewTrailingGapResult = 0
				
				for _, value in TrailingGroupsModuleResult do
					NewTrailingGapResult += if value.custom then HeaderBarWidthsModule.iconRun(#value.custom, tokens(p3)) else Callback(value.app, p3)
				end
				if #TrailingGroupsModuleResult > 1 then
					NewTrailingGapResult += (#TrailingGroupsModuleResult - 1) * HeaderBarWidthsModule.trailingGap(tokens(p3))
				end
				return NewTrailingGapResult
			end,
			titleWidth = function(p4, p5, p6)
				-- upvalues: p1 (copy), HeaderBarWidthsModule (upval), tokens (copy), HeaderTitleWidthModule (upval)
				p1.getTextSizeOffset(p6)
				
				return HeaderTitleWidthModule(p4, (HeaderBarWidthsModule.titleTypography(p5, tokens(p6)))) or 1e999
			end
		}),
		navigationBarHeight = function(p4, p5)
			-- upvalues: NavigationBarHeightModule (upval), StoreModule (copy), p1 (copy)
			return NavigationBarHeightModule(StoreModule.getTokens(p5), p1.getTextSizeOffset(p5), p4)
		end,
		navigationRailWidth = function(p4, p5)
			-- upvalues: NavigationRailWidthModule (upval), StoreModule (copy)
			return NavigationRailWidthModule(StoreModule.getTokens(p5), p4)
		end,
		containedNavWidth = function(p4)
			-- upvalues: ContainedNavMetricsModule (upval), tokens (copy)
			return ContainedNavMetricsModule.navWidth(tokens(p4))
		end,
		panelMargin = function(p4)
			-- upvalues: ContainedNavMetricsModule (upval), tokens (copy)
			return ContainedNavMetricsModule.panelMargin(tokens(p4))
		end,
		navButtonHeight = function(p4)
			-- upvalues: ContainedNavMetricsModule (upval), tokens (copy)
			return ContainedNavMetricsModule.buttonHeight(tokens(p4))
		end,
		navigationRailExpandsAt = function(p4, _)
			-- upvalues: NavigationRailExpandModule (upval)
			return NavigationRailExpandModule.expandsAt(p4)
		end,
		navigationRailCaptionsFit = function(p4, p5)
			-- upvalues: p1 (copy), NavigationRailExpandModule (upval), tokens (copy)
			p1.getTextSizeOffset(p5)
			
			return NavigationRailExpandModule.captionsFit(p4, tokens(p5))
		end,
		subtabRowHeight = function(p4)
			-- upvalues: SubtabRowHeightModule (upval), tokens (copy)
			return SubtabRowHeightModule(tokens(p4))
		end
	})
end