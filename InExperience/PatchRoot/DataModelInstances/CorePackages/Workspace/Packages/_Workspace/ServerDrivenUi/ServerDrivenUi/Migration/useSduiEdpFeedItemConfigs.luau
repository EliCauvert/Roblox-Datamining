-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.4ms ]]

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local ReactModule = require(Parent.React)
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local SduiComponent = SduiCoreSystemModule.SduiComponent
local SduiErrors = SduiCoreSystemModule.SduiErrors
local _ = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local GetSduiFeedStoreModule = require(ServerDrivenUi.DataStore.getSduiFeedStore)
local _ = require(ServerDrivenUi.DataStore.SduiFeedStoreTypes)

local function getLayoutOrder(LayoutOrder, NewDefaultLayoutOrder, UseMemoResult, ItemKey, Callback: (any) -> ()) --[[ Line: 28 | Recovered 2 calls inlined by the compiler ]]
	if LayoutOrder and UseMemoResult[LayoutOrder] then
		Callback({
			layoutOrder = LayoutOrder,
			itemKey = ItemKey,
			existingComponent = UseMemoResult[LayoutOrder]
		})
		
		return NewDefaultLayoutOrder
	else
		return if LayoutOrder then LayoutOrder else NewDefaultLayoutOrder
	end
end

return function(p1)
	-- upvalues: ReactModule (copy), GetSduiFeedStoreModule (copy), SignalsReactModule (copy), SduiErrors (copy), SduiComponent (copy), getLayoutOrder (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: p1 (copy), GetSduiFeedStoreModule (upval)
		return function(p2)
			-- upvalues: p1 (upval), GetSduiFeedStoreModule (upval)
			if not p1.shouldInterleaveSdui then
				return {}
			end
			local SduiFeedStoreModule = GetSduiFeedStoreModule(p1.storeKey)
			local T = {}
			
			for _, Value in if SduiFeedStoreModule.getItemCollectionKeys then SduiFeedStoreModule.getItemCollectionKeys(p2) else {} do
				local ItemCollection = SduiFeedStoreModule.getItemCollection(Value)
				
				if ItemCollection then
					T[Value] = ItemCollection(p2)
				end
			end
			return T
		end
	end, { p1.storeKey, p1.shouldInterleaveSdui })))
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p1 (copy)
		local T = {}
		
		if not p1.shouldInterleaveSdui then
			return T
		end
		for i, Value in p1.portraitLayoutConfig do
			T[Value] = i
		end
		return T
	end, { p1.portraitLayoutConfig, p1.shouldInterleaveSdui })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: p1 (copy)
		local T = {}
		
		if not p1.shouldInterleaveSdui then
			return T
		end
		for i, Value in p1.landscapeLayoutConfig do
			T[Value] = i
		end
		return T
	end, { p1.landscapeLayoutConfig, p1.shouldInterleaveSdui })
	local UseResult = ReactModule.useCallback(function(p3, ItemKey, p4)
		-- upvalues: p1 (copy), UseMemoResult (copy), UseMemoResult1 (copy), getLayoutOrder (upval)
		if not p1.shouldInterleaveSdui then
			return {}
		end
		local LayoutOrder = p3.sduiConfig and (p3.sduiConfig.props and p3.sduiConfig.props.LayoutOrder)
		local NewDefaultLayoutOrder = p1.defaultLayoutOrder + p4
		local LogLayoutConflictFn: (any) -> () = p1.logLayoutConflictFn
		local LayoutOrder1 = getLayoutOrder(LayoutOrder, NewDefaultLayoutOrder, UseMemoResult, ItemKey, LogLayoutConflictFn)
		local LogLayoutConflictFn1: (any) -> () = p1.logLayoutConflictFn
		local LayoutOrder2 = getLayoutOrder(LayoutOrder, NewDefaultLayoutOrder, UseMemoResult1, ItemKey, LogLayoutConflictFn1)
		return { portrait = LayoutOrder1, landscape = LayoutOrder2 }
	end, {
		UseMemoResult1,
		UseMemoResult,
		p1.defaultLayoutOrder,
		p1.logLayoutConflictFn,
		p1.shouldInterleaveSdui
	})
	
	return ReactModule.useMemo(function()
		-- upvalues: p1 (copy), UseSignalStateResult (copy), UseResult (copy), SduiErrors (upval), ReactModule (upval), SduiComponent (upval)
		if not p1.shouldInterleaveSdui then
			return {}
		end
		local T = {}
		local Count = 0
		
		for i, Value in UseSignalStateResult do
			local UseResultResult = UseResult(Value, i, Count)
			Count += 1
			local SduiConfig = Value and Value.sduiConfig or nil
			local SduiEdpFeedItemName: string = `SduiEdpFeedItem-{p1.storeKey}-{i}`
			
			if SduiConfig == nil then
				p1.sduiContext.dependencies.logger.reportError(SduiErrors.SduiErrorType.NilComponentConfig, {
					name = SduiEdpFeedItemName,
					message = `Unable to render edp feed item for sdui. Feed store key: {p1.storeKey}, Collection key: {i}`
				}, p1.sduiContext.appPage)
			else
				T[i] = {
					portraitLayoutOrder = UseResultResult.portrait,
					landscapeLayoutOrder = UseResultResult.landscape,
					renderComponent = function()
						-- upvalues: ReactModule (upval), SduiComponent (upval), SduiEdpFeedItemName (copy), SduiConfig (copy), p1 (upval)
						return ReactModule.createElement(SduiComponent, {
							debugName = SduiEdpFeedItemName,
							componentConfig = SduiConfig,
							sduiContext = p1.sduiContext
						})
					end
				}
			end
		end
		return T
	end, {
		UseSignalStateResult,
		p1.storeKey,
		p1.sduiContext,
		UseResult,
		p1.shouldInterleaveSdui
	})
end