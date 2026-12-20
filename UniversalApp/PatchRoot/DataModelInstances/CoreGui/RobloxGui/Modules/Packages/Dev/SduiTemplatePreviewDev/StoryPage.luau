local Parent = script:FindFirstAncestor("SduiTemplatePreviewDev").Parent.Parent
local CreateScopedCollectionLayoutStoreModule = require(Parent.CollectionLayout.createScopedCollectionLayoutStore)
local GetMainCollectionLayoutStoreModule = require(Parent.CollectionLayout.getMainCollectionLayoutStore)
local CreatePageRegistrationsModule = require(Parent.PageRuntime.createPageRegistrations)
local CreatePullToRefreshModule = require(Parent.PageRuntime.createPullToRefresh)
local PageScrollStoreModule = require(Parent.PageRuntime.PageScrollStore)
local SignalsModule = require(Parent.Signals)

return function(Callback, Clock)
	-- upvalues: PageScrollStoreModule (copy), CreatePageRegistrationsModule (copy), GetMainCollectionLayoutStoreModule (copy), SignalsModule (copy), CreatePullToRefreshModule (copy), CreateScopedCollectionLayoutStoreModule (copy)
	local PageScrollStoreModuleResult = PageScrollStoreModule()
	local PageRegistrationsModule = CreatePageRegistrationsModule()
	local MainCollectionLayoutStoreModule = GetMainCollectionLayoutStoreModule()
	
	return {
		scrollStore = PageScrollStoreModuleResult,
		pullToRefresh = CreatePullToRefreshModule({
			clock = Clock,
			refresh = function()
				return nil
			end,
			reportError = function(_) end
		}),
		registrations = {
			getSticky = PageRegistrationsModule.getSticky,
			getRefresh = PageRegistrationsModule.getRefresh,
			getTopInset = PageRegistrationsModule.getTopInset,
			getScrollTracker = PageRegistrationsModule.getScrollTracker,
			registerSticky = PageRegistrationsModule.registerSticky,
			registerRefresh = PageRegistrationsModule.registerRefresh,
			registerTopInset = PageRegistrationsModule.registerTopInset,
			registerScrollTracker = PageRegistrationsModule.registerScrollTracker,
			registerEndReached = PageScrollStoreModuleResult.registerEndReached
		},
		layoutStore = CreateScopedCollectionLayoutStoreModule(MainCollectionLayoutStoreModule, (SignalsModule.createComputed(function(p1)
			-- upvalues: Callback (copy), MainCollectionLayoutStoreModule (copy)
			local CallbackResult: number = Callback(p1)
			
			return if CallbackResult > 0 then CallbackResult else MainCollectionLayoutStoreModule.getContainerWidth(p1)
		end))),
		contentWidth = Callback,
		contentHeight = SignalsModule.createSignal(0),
		canvasPadding = SignalsModule.createComputed(function(_): number
			return 0
		end),
		canvasMargin = SignalsModule.createComputed(function(_): number
			return 0
		end),
		showLoading = SignalsModule.createComputed(function(_): boolean
			return false
		end),
		hasWaitedForLoading = SignalsModule.createComputed(function(_): boolean
			return false
		end)
	}
end