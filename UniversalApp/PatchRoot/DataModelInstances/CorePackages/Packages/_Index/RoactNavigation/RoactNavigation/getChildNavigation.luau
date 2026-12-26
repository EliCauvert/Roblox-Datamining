-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.6ms ]]

local LuauPolyfillModule = require(script.Parent.Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Object = LuauPolyfillModule.Object
local GetEventManagerModule = require(script.Parent.getEventManager)
local GetChildRouterModule = require(script.Parent.getChildRouter)
local GetNavigationActionCreatorsModule = require(script.Parent.routers.getNavigationActionCreators)
local GetChildrenNavigationCacheModule = require(script.Parent.getChildrenNavigationCache)

local function createParamGetter(State)
	return function(p1, p2)
		-- upvalues: State (copy)
		local Params = State.params
		
		return if Params and Params[p1] ~= nil then Params[p1] else p2
	end
end

local function getChildNavigation(AssignResult, Key, Callback)
	-- upvalues: GetChildrenNavigationCacheModule (copy), Array (copy), GetChildRouterModule (copy), Object (copy), GetNavigationActionCreatorsModule (copy), getChildNavigation (copy), GetEventManagerModule (copy)
	local ChildrenNavigationCacheModule = GetChildrenNavigationCacheModule(AssignResult)
	local Index: number = Array.findIndex(AssignResult.state.routes, function(p1): boolean
		-- upvalues: Key (copy)
		return p1.key == Key
	end)
	
	if Index < 1 then
		return nil
	end
	local Route = AssignResult.state.routes[Index]
	local Tbl = ChildrenNavigationCacheModule[Key]
	
	if Tbl and Tbl.state == Route then
		return Tbl
	end
	local ChildRouterModule = GetChildRouterModule(AssignResult.router, Route.routeName)
	local Route1 = if Route.routes and type(Route.index) == "number" then Route.routes[Route.index] else nil
	local ActionCreators = ChildRouterModule and ChildRouterModule.getActionCreators(Route1, Route.key) or {}
	local AssignFunction = Object.assign
	local Copy = if AssignResult.actions then table.clone(AssignResult.actions) else {}
	local ActionCreators1 = AssignResult.router.getActionCreators(Route, AssignResult.state.key) or {}
	local ActionCreators2 = ActionCreators or {}
	local NavigationActionCreatorsModule = GetNavigationActionCreatorsModule(Route) or {}
	local AssignResult1 = AssignFunction(Copy, ActionCreators1, ActionCreators2, NavigationActionCreatorsModule)
	local Tbl1 = {}
	
	for i, Value in AssignResult1 do
		Tbl1[i] = function(...)
			-- upvalues: Value (copy), AssignResult (copy)
			return AssignResult.dispatch((Value(...)))
		end
	end
	local IsIndexOfResultMatch = true
	local CallbackResult = Callback()
	
	if CallbackResult then
		IsIndexOfResultMatch = Array.indexOf(CallbackResult.state.routes, Route) == 1
	end
	if Tbl and Tbl.isFirstRouteInParent() == IsIndexOfResultMatch then
		local AssignResult3 = nil
		AssignResult3 = Object.assign(table.clone(Tbl), Tbl1, {
			state = Route,
			router = ChildRouterModule,
			actions = AssignResult1,
			getParam = function(p1, p2)
				-- upvalues: Route (copy)
				local Params = Route.params
				
				return if Params and Params[p1] ~= nil then Params[p1] else p2
			end,
			getChildNavigation = function(Key1)
				-- upvalues: getChildNavigation (upval), AssignResult3 (ref), Callback (copy), Key (copy)
				return getChildNavigation(AssignResult3, Key1, function()
					-- upvalues: Callback (upval), Key (upval)
					local CallbackResult = Callback()
					
					return if CallbackResult then CallbackResult.getChildNavigation(Key) else nil
				end)
			end
		})
		ChildrenNavigationCacheModule[Key] = AssignResult3
		
		return AssignResult3
	else
		local EventManagerModule = GetEventManagerModule(Key)
		local AssignResult2 = nil
		AssignResult2 = Object.assign(table.clone(Tbl1), {
			state = Route,
			router = ChildRouterModule,
			actions = AssignResult1,
			getParam = function(p1, p2)
				-- upvalues: Route (copy)
				local Params = Route.params
				
				return if Params and Params[p1] ~= nil then Params[p1] else p2
			end,
			getChildNavigation = function(Key1)
				-- upvalues: getChildNavigation (upval), AssignResult2 (ref), Callback (copy), Key (copy)
				return getChildNavigation(AssignResult2, Key1, function()
					-- upvalues: Callback (upval), Key (upval)
					local CallbackResult = Callback()
					
					return if CallbackResult then CallbackResult.getChildNavigation(Key) else nil
				end)
			end,
			isFocused = function(): boolean
				-- upvalues: Callback (copy), Key (copy)
				local CallbackResult = Callback()
				
				if not CallbackResult then
					return false
				elseif CallbackResult.isFocused() then
					local State = CallbackResult.state
					
					return State.routes[State.index].key == Key
				else
					return false
				end
			end,
			isFirstRouteInParent = function()
				-- upvalues: IsIndexOfResultMatch (ref)
				return IsIndexOfResultMatch
			end,
			dispatch = AssignResult.dispatch,
			getScreenProps = AssignResult.getScreenProps,
			_dangerouslyGetParent = Callback,
			addListener = EventManagerModule.addListener,
			emit = EventManagerModule.emit
		})
		ChildrenNavigationCacheModule[Key] = AssignResult2
		
		return AssignResult2
	end
end

return getChildNavigation