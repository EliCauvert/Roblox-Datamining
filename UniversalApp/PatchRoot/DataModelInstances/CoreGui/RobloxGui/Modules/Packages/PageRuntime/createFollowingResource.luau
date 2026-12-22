local SignalsModule = require(script:FindFirstAncestor("PageRuntime").Parent.Signals)

return function(p1)
	-- upvalues: SignalsModule (copy)
	local CurrentFunction = p1.current
	local CurrentResult = CurrentFunction(false)
	local ShouldOpen = p1.shouldOpen or function(): boolean
		return true
	end
	local CurrentResult1 = CurrentResult
	p1.entryScope.onDispose((SignalsModule.createEffect(function(p2)
		-- upvalues: CurrentFunction (copy), CurrentResult1 (ref), p1 (copy), ShouldOpen (copy)
		local CurrentResult = CurrentFunction(p2)
		
		if CurrentResult ~= CurrentResult1 then
			CurrentResult1.holders.release(p1.entryKey)
			CurrentResult1 = CurrentResult
			
			if ShouldOpen() then
				CurrentResult.openEntry(p1.entryKey, p1.entryScope, nil)
			end
		end
	end)))
	
	return table.freeze({
		page = CurrentResult.page,
		layout = CurrentResult.layout,
		autoRefresh = CurrentResult.autoRefresh,
		holders = CurrentResult.holders,
		servedFrom = function(p2)
			-- upvalues: CurrentFunction (copy)
			return CurrentFunction(p2).servedFrom(p2)
		end,
		data = function(p2)
			-- upvalues: CurrentFunction (copy)
			return CurrentFunction(p2).data(p2)
		end,
		uiStatus = function(p2)
			-- upvalues: CurrentFunction (copy)
			return CurrentFunction(p2).uiStatus(p2)
		end,
		isLoadingMore = function(p2)
			-- upvalues: CurrentFunction (copy)
			return CurrentFunction(p2).isLoadingMore(p2)
		end,
		generation = function(p2)
			-- upvalues: CurrentFunction (copy)
			return CurrentFunction(p2).generation(p2)
		end,
		refreshGeneration = function(p2)
			-- upvalues: CurrentFunction (copy)
			return CurrentFunction(p2).refreshGeneration(p2)
		end,
		pageTimerOf = function(p2)
			-- upvalues: CurrentFunction (copy)
			return function(p3)
				-- upvalues: CurrentFunction (upval), p2 (copy)
				return CurrentFunction(p3).pageTimerOf(p2)(p3)
			end
		end,
		load = function(p2)
			-- upvalues: CurrentFunction (copy)
			return CurrentFunction(false).load(p2)
		end,
		refresh = function(p2)
			-- upvalues: CurrentFunction (copy)
			return CurrentFunction(false).refresh(p2)
		end,
		refreshItem = function(p2)
			-- upvalues: CurrentFunction (copy)
			return CurrentFunction(false).refreshItem(p2)
		end,
		loadMore = function(p2)
			-- upvalues: CurrentFunction (copy)
			return CurrentFunction(false).loadMore(p2)
		end,
		canLoadMore = function(p2)
			-- upvalues: CurrentFunction (copy)
			return CurrentFunction(false).canLoadMore(p2)
		end,
		updatedAt = function()
			-- upvalues: CurrentFunction (copy)
			return CurrentFunction(false).updatedAt()
		end,
		isInFlight = function()
			-- upvalues: CurrentFunction (copy)
			return CurrentFunction(false).isInFlight()
		end,
		markPageLoaded = function(p2)
			-- upvalues: CurrentFunction (copy)
			CurrentFunction(false).markPageLoaded(p2)
		end,
		markMounted = function(p2)
			-- upvalues: CurrentFunction (copy)
			CurrentFunction(false).markMounted(p2)
		end,
		startPageTimer = function(p2, p3)
			-- upvalues: CurrentFunction (copy)
			CurrentFunction(false).startPageTimer(p2, p3)
		end,
		openEntry = function(EntryKey, EntryScope, p2)
			-- upvalues: ShouldOpen (copy), CurrentFunction (copy)
			if ShouldOpen() then
				CurrentFunction(false).openEntry(EntryKey, EntryScope, p2)
			end
		end,
		preload = function(p2)
			-- upvalues: CurrentFunction (copy)
			return CurrentFunction(false).preload(p2)
		end
	})
end