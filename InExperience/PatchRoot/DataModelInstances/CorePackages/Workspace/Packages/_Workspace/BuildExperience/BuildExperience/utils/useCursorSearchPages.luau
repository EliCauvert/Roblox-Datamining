-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.8ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local DataHydrationModule = require(Parent.DataHydration)
local PromiseModule = require(Parent.Promise)
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local _ = require(Parent.DataHydration.UniverseSearch)
local DataStatus = DataHydrationModule.DataStatus
local UseSignalStateFunction = SignalsReactModule.useSignalState
local T = {}

local function keyForSources(List): string?
	if List == nil then
		return nil
	end
	local Buffer = table.create(#List)
	
	for i, Value in List do
		Buffer[i] = Value.key
	end
	return table.concat(Buffer, ";")
end

local function firstPages(Sources)
	local List = {}
	
	for SourceIndex in Sources or {} do
		table.insert(List, { cursor = "", sourceIndex = SourceIndex })
	end
	return List
end

local function isPageRequested(List, p1): boolean
	for _, Value in List do
		if Value.sourceIndex == p1.sourceIndex and Value.cursor == p1.cursor then
			return true
		end
	end
	return false
end

local function paramsForPage(p2, Cursor) --[[ Line: 102 | Recovered 2 calls inlined by the compiler ]]
	local Copy = table.clone(p2.params)
	Copy.cursor = if Cursor == "" then nil else Cursor
	
	return Copy
end

local function refreshFirstPages(SearchStore, Sources)
	-- upvalues: PromiseModule (copy)
	local Buffer = table.create(#Sources)
	
	for _, Source in Sources do
		local RefreshSearchFunction = SearchStore.refreshSearch
		local Copy = table.clone(Source.params)
		Copy.cursor = nil
		table.insert(Buffer, RefreshSearchFunction(Copy))
	end
	return PromiseModule.all(Buffer)
end

local function ignorePromiseRejection() end

return function(p2)
	-- upvalues: ReactModule (copy), firstPages (copy), refreshFirstPages (copy), ignorePromiseRejection (copy), SignalsModule (copy), DataStatus (copy), T (copy), UseSignalStateFunction (copy), PromiseModule (copy), paramsForPage (copy)
	local SearchStore = p2.searchStore
	local Sources = p2.sources
	local SourcesKey = nil
	
	if Sources == nil then
		SourcesKey = nil
	else
		local Buffer = table.create(#Sources)
		
		for i, Source in Sources do
			Buffer[i] = Source.key
		end
		SourcesKey = table.concat(Buffer, ";")
	end
	local UseStateResult, UseStateResult2 = ReactModule.useState({ sourcesKey = SourcesKey, pages = firstPages(Sources) })
	local UseStateResult1 = UseStateResult
	
	if UseStateResult.sourcesKey ~= SourcesKey then
		UseStateResult1 = { sourcesKey = SourcesKey, pages = firstPages(Sources) }
		UseStateResult2(UseStateResult1)
	end
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Sources (copy), UseStateResult1 (ref), SearchStore (copy), paramsForPage (upval)
		local Searches = {}
		
		if Sources ~= nil then
			for _, Page in UseStateResult1.pages do
				local Cursor = Page.cursor
				table.insert(Searches, (SearchStore.getSearch(paramsForPage(Sources[Page.sourceIndex], Cursor))))
			end
		end
		return Searches
	end, { UseStateResult1, SearchStore, Sources })
	local UseRefResult = ReactModule.useRef({ sources = Sources, sourcesKey = SourcesKey })
	UseRefResult.current = { sources = Sources, sourcesKey = SourcesKey }
	local UseRefResult1 = ReactModule.useRef(SourcesKey)
	local UseRefResult2 = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), UseRefResult1 (copy), SourcesKey (copy), refreshFirstPages (upval), SearchStore (copy), UseRefResult2 (copy), ignorePromiseRejection (upval)
		local Sources = UseRefResult.current.sources
		
		if Sources == nil then
			UseRefResult1.current = nil
			
			return
		end
		if UseRefResult1.current ~= SourcesKey then
			UseRefResult1.current = SourcesKey
			local Current = {
				sourcesKey = SourcesKey,
				load = refreshFirstPages(SearchStore, Sources)
			}
			UseRefResult2.current = Current
			Current.load:catch(ignorePromiseRejection):finally(function()
				-- upvalues: UseRefResult2 (upval), Current (copy)
				if UseRefResult2.current == Current then
					UseRefResult2.current = nil
				end
			end)
		end
	end, { SearchStore, SourcesKey })
	local UseSignalStateResult = UseSignalStateFunction((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), UseStateResult1 (ref), Sources (copy), DataStatus (upval), UseMemoResult (copy), T (upval)
		return SignalsModule.createComputed(function(p3)
			-- upvalues: UseStateResult1 (upval), Sources (upval), DataStatus (upval), UseMemoResult (upval), T (upval)
			local Pages = UseStateResult1.pages
			local T1 = {}
			local T2 = {}
			
			for i, _ in Sources or {} do
				T2[i] = {
					lastResponse = nil,
					lastPageIndex = nil,
					newItemCount = 0,
					items = {},
					seen = {}
				}
			end
			local IsLoadingMore = false
			local FailedPage = nil
			local Ready = if #Pages == 0 then DataStatus.Ready else DataStatus.NotReady
			local Count = 0
			
			for LastPageIndex, Value in UseMemoResult do
				local Page = Pages[LastPageIndex]
				local StatusResult = Value.status(p3)
				local IsCursorMatch = Page.cursor == ""
				
				if StatusResult == DataStatus.NotReady then
					IsLoadingMore = IsLoadingMore or not IsCursorMatch
				elseif StatusResult == DataStatus.Failed then
					if IsCursorMatch then
						Ready = DataStatus.Failed
					else
						FailedPage = Page
					end
				elseif IsCursorMatch then
					Count += 1
				end
				local DataResult = Value.data(p3)
				
				if DataResult ~= nil then
					local Entry = T2[Page.sourceIndex]
					Entry.lastResponse = DataResult
					Entry.lastPageIndex = LastPageIndex
					local NewItemCount = 0
					
					for _, Value1 in DataResult.data or T do
						if not Entry.seen[Value1.id] then
							Entry.seen[Value1.id] = true
							NewItemCount += 1
						end
						if not T1[Value1.id] then
							T1[Value1.id] = true
							table.insert(Entry.items, Value1)
						end
					end
					Entry.newItemCount = NewItemCount
				end
			end
			if Ready ~= DataStatus.Failed and #Pages > 0 and Count == #(Sources or {}) then
				Ready = DataStatus.Ready
			end
			local Items = {}
			local NextPage = nil
			local Flag = nil
			
			for SourceIndex, Value in T2 do
				for _, Item in Value.items do
					table.insert(Items, Item)
				end
				local LastPageIndex = Value.lastPageIndex
				local LastResponse = Value.lastResponse
				local NextCursor = if LastResponse == nil then nil else LastResponse.nextCursor
				
				if NextPage == nil and LastPageIndex ~= nil and UseMemoResult[LastPageIndex].status(p3) == DataStatus.Ready and NextCursor ~= nil and NextCursor ~= "" and Value.newItemCount > 0 then
					local Data = { sourceIndex = SourceIndex, cursor = NextCursor }
					Flag = false
					
					for _, Page in Pages do
						if Page.sourceIndex == Data.sourceIndex and Page.cursor == Data.cursor then
							Flag = true
							break
						end
					end
					if not Flag then
						NextPage = { sourceIndex = SourceIndex, cursor = NextCursor }
					end
				end
			end
			return {
				sourcesKey = UseStateResult1.sourcesKey,
				items = Items,
				status = Ready,
				nextPage = NextPage,
				isLoadingMore = IsLoadingMore,
				failedPage = FailedPage
			}
		end)
	end, { UseMemoResult, UseStateResult1, Sources })))
	local IsNotSourcesKeyMatch: boolean = Sources ~= nil and UseSignalStateResult.sourcesKey ~= SourcesKey
	local UseRefResult3 = ReactModule.useRef({})
	
	return {
		items = if IsNotSourcesKeyMatch then T else UseSignalStateResult.items,
		status = if Sources == nil then DataStatus.NotReady elseif IsNotSourcesKeyMatch then DataStatus.NotReady else UseSignalStateResult.status,
		isLoadingMore = UseSignalStateResult.isLoadingMore,
		failedLoadMore = UseSignalStateResult.failedPage ~= nil,
		refresh = ReactModule.useCallback(function()
			-- upvalues: UseRefResult (copy), PromiseModule (upval), UseStateResult2 (copy), firstPages (upval), UseRefResult2 (copy), refreshFirstPages (upval), SearchStore (copy)
			local Current = UseRefResult.current
			local Sources = Current.sources
			
			if Sources == nil then
				return PromiseModule.resolve()
			end
			UseStateResult2({
				sourcesKey = Current.sourcesKey,
				pages = firstPages(Sources)
			})
			local Current1 = UseRefResult2.current
			
			if Current1 == nil or Current1.sourcesKey ~= Current.sourcesKey then
				return refreshFirstPages(SearchStore, Sources)
			else
				return Current1.load
			end
		end, { SearchStore }),
		loadMore = ReactModule.useCallback(function()
			-- upvalues: Sources (copy), IsNotSourcesKeyMatch (copy), UseRefResult (copy), SourcesKey (copy), UseRefResult3 (copy), SearchStore (copy), ignorePromiseRejection (upval), UseSignalStateResult (copy), UseStateResult2 (copy), paramsForPage (upval)
			if Sources == nil or IsNotSourcesKeyMatch or UseRefResult.current.sourcesKey ~= SourcesKey then return end
			local function loadPage(FailedPage)
				-- upvalues: SourcesKey (upval), UseRefResult3 (upval), Sources (upval), SearchStore (upval), ignorePromiseRejection (upval), paramsForPage (upval)
				local Text: string = `{FailedPage.sourceIndex}|{FailedPage.cursor}|{SourcesKey}`
				
				if not UseRefResult3.current[Text] then
					UseRefResult3.current[Text] = true
					local Cursor = FailedPage.cursor
					local ParamsForPageResult = paramsForPage(Sources[FailedPage.sourceIndex], Cursor)
					SearchStore.getSearch(ParamsForPageResult)
					SearchStore.refreshSearch(ParamsForPageResult):catch(ignorePromiseRejection):finally(function()
						-- upvalues: UseRefResult3 (upval), Text (copy)
						UseRefResult3.current[Text] = nil
					end)
				end
			end
			
			local FailedPage = UseSignalStateResult.failedPage
			
			if FailedPage ~= nil then
				loadPage(FailedPage)
				
				return
			end
			local NextPage = UseSignalStateResult.nextPage
			
			if not UseSignalStateResult.isLoadingMore and NextPage ~= nil then
				loadPage(NextPage)
				UseStateResult2(function(p4)
					-- upvalues: SourcesKey (upval), NextPage (copy)
					if p4.sourcesKey == SourcesKey then
						local Flag = false
						
						for _, Page in p4.pages do
							if Page.sourceIndex == NextPage.sourceIndex and Page.cursor == NextPage.cursor then
								Flag = true
								break
							end
						end
						if not Flag then
							local Copy = table.clone(p4.pages)
							table.insert(Copy, NextPage)
							
							return { sourcesKey = SourcesKey, pages = Copy }
						end
					end
					return p4
				end)
			end
		end, {
			IsNotSourcesKeyMatch,
			UseSignalStateResult,
			SearchStore,
			Sources,
			SourcesKey
		})
	}
end