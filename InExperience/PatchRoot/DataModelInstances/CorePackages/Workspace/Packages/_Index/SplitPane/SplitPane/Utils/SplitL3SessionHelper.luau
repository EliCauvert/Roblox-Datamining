-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.7ms ]]

local SplitPane = script:FindFirstAncestor("SplitPane")
local Parent = SplitPane.Parent
local AppSplitViewModule = require(Parent.AppSplitView)
local NavigationRoduxModule = require(Parent.NavigationRodux)
local SessionType = require(Parent.RobloxAppSessionization).SessionType
local SignalsModule = require(Parent.Signals)
local SessionTypeModule = require(SplitPane.SessionType)
local SplitL3StoreModule = require(SplitPane.Stores.SplitL3Store)
local SplitPaneStoreModule = require(SplitPane.Stores.SplitPaneStore)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SplitPaneSlot = AppSplitViewModule.Enums.SplitPaneSlot
local TempRnSwitchNavigatorName = NavigationRoduxModule.Constants.TempRnSwitchNavigatorName

local function routeHasSupportAboveContent(p1, p2): boolean
	-- upvalues: SplitPaneSlot (copy)
	if p2 == nil then
		return false
	end
	local Flag = false
	
	for i = #p1, 1, -1 do
		local Content = p2[p1[i].name]
		
		if Content == SplitPaneSlot.Support then
			Flag = true
		elseif Flag and Content == SplitPaneSlot.Content then
			return true
		end
	end
	return false
end

local v1 = nil

local function getLevel2RouteAndExclusions(List, p3)
	-- upvalues: routeHasSupportAboveContent (copy), v1 (ref), SplitPaneSlot (copy)
	if not routeHasSupportAboveContent(List, p3) then
		v1 = nil
		
		return List, nil
	end
	local List1 = {}
	local T = {}
	local Flag = false
	local Flag1 = v1 == nil
	local v2 = v1 or {}
	
	for _, Value in List do
		local Content = p3[Value.name]
		
		if Content == SplitPaneSlot.Support then
			Flag = true
			T[Value.name] = true
			
			if not Flag1 and v2[Value.name] == nil then
				Flag1 = true
			end
		elseif Content == SplitPaneSlot.Content or not Flag then
			table.insert(List1, Value)
		else
			T[Value.name] = true
			
			if not Flag1 and v2[Value.name] == nil then
				Flag1 = true
			end
		end
	end
	if not Flag1 then
		for i in v2 do
			if T[i] == nil then
				Flag1 = true
				break
			end
		end
	end
	if Flag1 then
		v1 = T
	end
	return List1, v1
end

local function isAppPageName(p4): boolean
	-- upvalues: AppPage (copy)
	return p4 ~= nil and AppPage[p4] ~= nil
end

local function resolveL3Page(p4, p5)
	-- upvalues: SplitPaneSlot (copy), AppPage (copy)
	local v3 = nil
	local v4 = nil
	
	for i = #p4, 1, -1 do
		v4 = p4[i]
		local Content = p5[v4.name]
		
		if Content ~= SplitPaneSlot.Content then
			if Content == SplitPaneSlot.Support then
				if v3 == nil then
					return v4, v4
				else
					return v3, v4
				end
			end
			if v3 == nil then
				local Name = v4.name
				
				if Name == nil or AppPage[Name] == nil then
					v3 = v4
				end
			end
		end
	end
	return nil, nil
end

local function getSplitSubPaneTagFromRoute(p6, p7) --[[ Line: 138 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: resolveL3Page (copy), SessionTypeModule (copy)
	local ResolveL3PageResult = resolveL3Page(p6, p7)
	
	return if ResolveL3PageResult == nil then nil else SessionTypeModule.Tag.SplitSubPane[ResolveL3PageResult.name] or ResolveL3PageResult.name
end

local function getSplitSubPaneDetailFromRoute(p6, p7)
	-- upvalues: resolveL3Page (copy)
	local ResolveL3PageResult, ResolveL3PageResult2 = resolveL3Page(p6, p7)
	
	return if ResolveL3PageResult == nil then nil elseif ResolveL3PageResult.detail == nil then if ResolveL3PageResult2 == nil then nil else ResolveL3PageResult2.detail else ResolveL3PageResult.detail
end

local function getIsSplitL3Enabled(Enabled)
	-- upvalues: SplitPaneStoreModule (copy)
	return SplitPaneStoreModule.getStore().getIsBreakpointEnabled(Enabled)
end

local function resolveEligibilityMap(p6, Callback)
	local T = {}
	
	for i = #p6, 1, -1 do
		local v5 = p6[i]
		
		if Callback ~= nil then
			local CallbackResult = Callback(v5.name)
			
			if CallbackResult ~= nil then
				T[v5.name] = CallbackResult
			end
		end
	end
	return T
end

return {
	createGetL2Exclusions = function(p7)
		-- upvalues: TempRnSwitchNavigatorName (copy), SplitPaneStoreModule (copy), resolveEligibilityMap (copy), getLevel2RouteAndExclusions (copy)
		local v6 = if p7 == nil then nil else function(RouteName)
			-- upvalues: p7 (copy), TempRnSwitchNavigatorName (upval)
			local Data = { state = { routeName = RouteName } }
			local Success, Result = pcall(function()
				-- upvalues: p7 (upval), Data (copy)
				return p7.getScreenOptions(Data, {})
			end)
			
			if Success and Result ~= nil and Result.splitPaneEligibility ~= nil then
				return Result.splitPaneEligibility
			end
			local ChildRouter = if p7.childRouters then p7.childRouters[TempRnSwitchNavigatorName] else nil
			
			if ChildRouter ~= nil then
				local Success1, Result1 = pcall(function()
					-- upvalues: ChildRouter (copy), Data (copy)
					return ChildRouter.getScreenOptions(Data, {})
				end)
				
				if Success1 and Result1 ~= nil and Result1.splitPaneEligibility ~= nil then
					return Result1.splitPaneEligibility
				end
			end
			return nil
		end
		
		return function(p8, p9)
			-- upvalues: SplitPaneStoreModule (upval), resolveEligibilityMap (upval), v6 (copy), getLevel2RouteAndExclusions (upval)
			if SplitPaneStoreModule.getStore().getIsBreakpointEnabled(p8) and p9 ~= nil then
				local _, Level2RouteAndExclusions2 = getLevel2RouteAndExclusions(p9, (resolveEligibilityMap(p9, v6)))
				
				return Level2RouteAndExclusions2
			else
				return nil
			end
		end
	end,
	createResolveEligibility = function(p7)
		-- upvalues: TempRnSwitchNavigatorName (copy)
		return if p7 == nil then nil else function(RouteName)
			-- upvalues: p7 (copy), TempRnSwitchNavigatorName (upval)
			local Data = { state = { routeName = RouteName } }
			local Success, Result = pcall(function()
				-- upvalues: p7 (upval), Data (copy)
				return p7.getScreenOptions(Data, {})
			end)
			
			if Success and Result ~= nil and Result.splitPaneEligibility ~= nil then
				return Result.splitPaneEligibility
			end
			local ChildRouter = if p7.childRouters then p7.childRouters[TempRnSwitchNavigatorName] else nil
			
			if ChildRouter ~= nil then
				local Success1, Result1 = pcall(function()
					-- upvalues: ChildRouter (copy), Data (copy)
					return ChildRouter.getScreenOptions(Data, {})
				end)
				
				if Success1 and Result1 ~= nil and Result1.splitPaneEligibility ~= nil then
					return Result1.splitPaneEligibility
				end
			end
			return nil
		end
	end,
	subscribeToRouteSignal = function(Callback, p7)
		-- upvalues: SplitL3StoreModule (copy), resolveEligibilityMap (copy), routeHasSupportAboveContent (copy), resolveL3Page (copy), SessionTypeModule (copy), getIsSplitL3Enabled (copy), SignalsModule (copy), SplitPaneStoreModule (copy), getSplitSubPaneTagFromRoute (copy)
		local v6 = nil
		local Store = SplitL3StoreModule.getStore()
		
		local function handleRouteChange(p8, IsBreakpointEnabled)
			-- upvalues: p7 (copy), Store (copy), resolveEligibilityMap (upval), routeHasSupportAboveContent (upval), resolveL3Page (upval), SessionTypeModule (upval), getSplitSubPaneTagFromRoute (upval)
			if not IsBreakpointEnabled or p7 == nil then
				Store.setPendingSplitSubPaneTag(nil)
				Store.setPendingSplitSubPaneDetail(nil)
				
				return
			end
			local ResolveEligibilityMapResult = resolveEligibilityMap(p8, p7)
			local RouteHasSupportAboveContentResult = routeHasSupportAboveContent(p8, ResolveEligibilityMapResult)
			local SetPendingSplitSubPaneTagFunction: (any) -> () = Store.setPendingSplitSubPaneTag
			local SplitSubPaneTagFromRoute = nil
			
			if RouteHasSupportAboveContentResult then
				SplitSubPaneTagFromRoute = getSplitSubPaneTagFromRoute(p8, ResolveEligibilityMapResult)
			else
				SplitSubPaneTagFromRoute = nil
			end
			SetPendingSplitSubPaneTagFunction(SplitSubPaneTagFromRoute)
			local SetPendingSplitSubPaneDetailFunction: (any) -> () = Store.setPendingSplitSubPaneDetail
			local Detail = nil
			
			if RouteHasSupportAboveContentResult then
				local ResolveL3PageResult, ResolveL3PageResult2 = resolveL3Page(p8, ResolveEligibilityMapResult)
				Detail = if ResolveL3PageResult == nil then nil elseif ResolveL3PageResult.detail == nil then if ResolveL3PageResult2 == nil then nil else ResolveL3PageResult2.detail else ResolveL3PageResult.detail
			else
				Detail = nil
			end
			SetPendingSplitSubPaneDetailFunction(Detail)
		end
		
		local CallbackResult = Callback(function(p8)
			-- upvalues: v6 (ref), handleRouteChange (copy), getIsSplitL3Enabled (upval)
			v6 = p8
			handleRouteChange(p8, getIsSplitL3Enabled(false))
		end)
		local Effect = SignalsModule.createEffect(function(p8)
			-- upvalues: SplitPaneStoreModule (upval), v6 (ref), handleRouteChange (copy)
			local IsBreakpointEnabled = SplitPaneStoreModule.getStore().getIsBreakpointEnabled(p8)
			
			if v6 ~= nil then
				handleRouteChange(v6, IsBreakpointEnabled)
			end
		end)
		
		return function()
			-- upvalues: CallbackResult (copy), Effect (copy)
			if CallbackResult ~= nil and CallbackResult.disconnect ~= nil then
				CallbackResult:disconnect()
			end
			Effect()
		end
	end,
	onSessionsUpdated = function()
		-- upvalues: SplitPaneStoreModule (copy), SplitL3StoreModule (copy)
		if SplitPaneStoreModule.getStore().getIsBreakpointEnabled(false) then
			local Store = SplitL3StoreModule.getStore()
			Store.setSplitL2SessionVersion(Store.getSplitL2SessionVersion(false) + 1)
		end
	end,
	applySplitSubPaneSession = function(SessionService, SessionTag, ...)
		-- upvalues: SplitPaneStoreModule (copy), SplitL3StoreModule (copy), SessionType (copy), SessionTypeModule (copy)
		local IsSelectedAbove = select("#", ...) > 0
		local SplitL3AppliedDetail = if IsSelectedAbove then (...) else nil
		
		if not SplitPaneStoreModule.getStore().getIsBreakpointEnabled(false) then
			SessionTag = nil
			IsSelectedAbove = true
			SplitL3AppliedDetail = nil
		end
		local Store = SplitL3StoreModule.getStore()
		local SplitL3AppliedDetail1 = Store.getSplitL3AppliedDetail(false)
		local Level2b = SessionType.StructuralIdentifier.Level2b
		local SplitSubPane = SessionTypeModule.StructuralIdentifier.SplitSubPane
		local SessionExistsResult = SessionService:SessionExists(SplitSubPane)
		local SessionTag1 = if SessionExistsResult then SessionService:GetSessionTag(SplitSubPane) else nil
		
		local function writeAppliedDetail() --[[ Line: 249 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: IsSelectedAbove (ref), Store (copy), SplitL3AppliedDetail (ref)
			if IsSelectedAbove then
				Store.setSplitL3AppliedDetail(SplitL3AppliedDetail)
			else
				Store.setSplitL3AppliedDetail(nil)
			end
		end
		
		if SessionTag == nil then
			if SessionExistsResult then
				SessionService:RemoveSession(SplitSubPane)
			end
			Store.setSplitL3AppliedDetail(nil)
			
			return
		elseif not SessionService:SessionExists(Level2b) then
			return
		end
		local IsNotSplitL3AppliedDetailMatch: boolean = IsSelectedAbove and SplitL3AppliedDetail1 ~= SplitL3AppliedDetail
		
		if not SessionService:SessionExists(SplitSubPane) then
			SessionService:SetSession(Level2b, SplitSubPane, SessionTag)
			writeAppliedDetail()
		elseif SessionTag1 ~= SessionTag or IsNotSplitL3AppliedDetailMatch then
			SessionService:ReplaceSession(SplitSubPane, SessionTag)
			writeAppliedDetail()
		end
	end
}