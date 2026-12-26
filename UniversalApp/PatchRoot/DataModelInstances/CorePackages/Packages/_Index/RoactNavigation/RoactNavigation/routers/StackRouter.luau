-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 22.3ms ]]

local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Object = LuauPolyfillModule.Object
local NavigationActionsModule = require(Parent.NavigationActions)
local StackActionsModule = require(script.Parent.StackActions)
local KeyGeneratorModule = require(Parent.utils.KeyGenerator)
local StateUtilsModule = require(Parent.StateUtils)
local GetScreenForRouteNameModule = require(script.Parent.getScreenForRouteName)
local CreateConfigGetterModule = require(script.Parent.createConfigGetter)
local ValidateRouteConfigArrayModule = require(script.Parent.validateRouteConfigArray)
local ValidateRouteConfigMapModule = require(script.Parent.validateRouteConfigMap)
local InvariantModule = require(Parent.utils.invariant)
local CreatePathParserFunction = require(script.Parent.pathUtils).createPathParser
local ChildIsScreenRouterSymbolRobloxModule = require(script.Parent["ChildIsScreenRouterSymbol.roblox"])

local function v14()
	return {}
end

local function behavesLikePushAction(p1): boolean --[[ Line: 32 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: NavigationActionsModule (copy), StackActionsModule (copy)
	return p1.type == NavigationActionsModule.Navigate or p1.type == StackActionsModule.Push
end

local function isResetToRootStack(p1): boolean --[[ Line: 36 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: StackActionsModule (copy)
	return p1.type == StackActionsModule.Reset and p1.key == nil
end

local function mapToRouteName(p1)
	return (next(p1))
end

local function foldToRoutes(p1, p2, _)
	local Key, Value = next(p2)
	p1[Key] = Value
	
	return p1
end

return function(p1, p2)
	-- upvalues: ValidateRouteConfigArrayModule (copy), ValidateRouteConfigMapModule (copy), Array (copy), foldToRoutes (copy), mapToRouteName (copy), ChildIsScreenRouterSymbolRobloxModule (copy), v14 (copy), NavigationActionsModule (copy), StackActionsModule (copy), Object (copy), KeyGeneratorModule (copy), CreatePathParserFunction (copy), InvariantModule (copy), GetScreenForRouteNameModule (copy), StateUtilsModule (copy), CreateConfigGetterModule (copy), behavesLikePushAction (copy), isResetToRootStack (copy)
	ValidateRouteConfigArrayModule(p1)
	local p3 = p2 or {}
	local ValidateRouteConfigMapModuleResult = ValidateRouteConfigMapModule(Array.reduce(p1, foldToRoutes, {}))
	local Order = p3.order or Array.map(p1, mapToRouteName)
	local ChildIsScreenRouterSymbolRobloxModules = {}
	
	for _, Value in Order do
		local ValidateRouteConfigMapModuleResultEntry = ValidateRouteConfigMapModuleResult[Value]
		local Screen = if type(ValidateRouteConfigMapModuleResultEntry) == "table" and ValidateRouteConfigMapModuleResultEntry.screen then ValidateRouteConfigMapModuleResultEntry.screen else ValidateRouteConfigMapModuleResultEntry
		
		if type(Screen) == "table" and Screen.router then
			ChildIsScreenRouterSymbolRobloxModules[Value] = Screen.router
		else
			ChildIsScreenRouterSymbolRobloxModules[Value] = ChildIsScreenRouterSymbolRobloxModule
		end
	end
	local InitialRouteParams = p3.initialRouteParams
	local GetCustomActionCreators = p3.getCustomActionCreators or v14
	local InitialRouteName = p3.initialRouteName or Order[1]
	local ChildIsScreenRouterSymbolRobloxModule1 = ChildIsScreenRouterSymbolRobloxModules[InitialRouteName]
	
	if Array.indexOf(Order, InitialRouteName) < 1 then
		local Text = ""
		
		for _, Value in Order do
			Text ..= Value .. ","
		end
		error(string.format("Invalid initialRouteName '%s'. Must be one of [%s]", InitialRouteName, Text), 2)
	end
	local function getInitialState(p4)
		-- upvalues: ChildIsScreenRouterSymbolRobloxModules (copy), NavigationActionsModule (upval), StackActionsModule (upval), ChildIsScreenRouterSymbolRobloxModule (upval), Object (upval), KeyGeneratorModule (upval), ChildIsScreenRouterSymbolRobloxModule1 (copy), InitialRouteName (copy), InitialRouteParams (copy), ValidateRouteConfigMapModuleResult (copy), p3 (ref), behavesLikePushAction (upval)
		local StateForAction = {}
		local ChildIsScreenRouterSymbolRobloxModule2 = ChildIsScreenRouterSymbolRobloxModules[p4.routeName]
		
		if behavesLikePushAction(p4) and ChildIsScreenRouterSymbolRobloxModule2 ~= nil then
			local StateForAction1 = {}
			
			if ChildIsScreenRouterSymbolRobloxModule2 ~= ChildIsScreenRouterSymbolRobloxModule then
				local Action = p4.action or NavigationActionsModule.init({ params = p4.params })
				StateForAction1 = ChildIsScreenRouterSymbolRobloxModule2.getStateForAction(Action)
			end
			return {
				key = "StackRouterRoot",
				isTransitioning = false,
				index = 1,
				routes = {
					Object.assign({ params = p4.params }, StateForAction1, {
						key = p4.key or KeyGeneratorModule.generateKey(),
						routeName = p4.routeName
					})
				}
			}
		else
			if ChildIsScreenRouterSymbolRobloxModule1 ~= nil and ChildIsScreenRouterSymbolRobloxModule1 ~= ChildIsScreenRouterSymbolRobloxModule then
				StateForAction = ChildIsScreenRouterSymbolRobloxModule1.getStateForAction(NavigationActionsModule.navigate({
					routeName = InitialRouteName,
					params = InitialRouteParams
				}))
			end
			local ValidateRouteConfigMapModuleResultEntry = ValidateRouteConfigMapModuleResult[InitialRouteName]
			local Params = type(ValidateRouteConfigMapModuleResultEntry) == "table" and ValidateRouteConfigMapModuleResultEntry.params
			local AssignResult = if Params or StateForAction.params or p4.params then Object.assign(if Params then table.clone(Params) else {}, StateForAction.params or {}, p4.params or {}, InitialRouteParams or {}) else InitialRouteParams and Object.assign(if Params then table.clone(Params) else {}, StateForAction.params or {}, p4.params or {}, InitialRouteParams or {})
			local InitialRouteKey = p3.initialRouteKey
			
			return {
				key = "StackRouterRoot",
				isTransitioning = false,
				index = 1,
				routes = {
					(Object.assign(table.clone(StateForAction), {
						params = AssignResult,
						routeName = InitialRouteName,
						key = p4.key or (InitialRouteKey or KeyGeneratorModule.generateKey())
					}))
				}
			}
		end
	end
	
	local function getParamsForRouteAndAction(RouteName, p4)
		-- upvalues: Object (upval), ValidateRouteConfigMapModuleResult (copy)
		if p4.params == Object.None then
			return nil
		end
		local ValidateRouteConfigMapModuleResultEntry = ValidateRouteConfigMapModuleResult[RouteName]
		
		if type(ValidateRouteConfigMapModuleResultEntry) == "table" and ValidateRouteConfigMapModuleResultEntry.params then
			return Object.assign(table.clone(ValidateRouteConfigMapModuleResultEntry.params), p4.params)
		elseif p4.params then
			return Object.assign({}, p4.params)
		else
			return nil
		end
	end
	
	local PathParser = CreatePathParserFunction(ChildIsScreenRouterSymbolRobloxModules, ValidateRouteConfigMapModuleResult, p3)
	local GetPathAndParamsForRouteFunction = PathParser.getPathAndParamsForRoute
	local GetActionForPathAndParamsFunction = PathParser.getActionForPathAndParams
	local ChildRouters = {}
	
	for i, ChildIsScreenRouterSymbolRobloxModule2 in ChildIsScreenRouterSymbolRobloxModules do
		if ChildIsScreenRouterSymbolRobloxModule2 ~= ChildIsScreenRouterSymbolRobloxModule then
			ChildRouters[i] = ChildIsScreenRouterSymbolRobloxModule2
		end
	end
	return {
		childRouters = ChildRouters,
		_CHILD_IS_SCREEN = ChildIsScreenRouterSymbolRobloxModule,
		getComponentForState = function(InitialState)
			-- upvalues: InvariantModule (upval), ChildIsScreenRouterSymbolRobloxModules (copy), ChildIsScreenRouterSymbolRobloxModule (upval), GetScreenForRouteNameModule (upval), ValidateRouteConfigMapModuleResult (copy)
			local Route = InitialState.routes[InitialState.index] or {}
			local RouteName = Route.routeName
			InvariantModule(RouteName, "There is no route defined for index '%d'. Make sure that you passed in a navigation state with a valid stack index.", InitialState.index)
			local ChildIsScreenRouterSymbolRobloxModule1 = ChildIsScreenRouterSymbolRobloxModules[RouteName]
			
			if ChildIsScreenRouterSymbolRobloxModule1 == nil or ChildIsScreenRouterSymbolRobloxModule1 == ChildIsScreenRouterSymbolRobloxModule then
				return GetScreenForRouteNameModule(ValidateRouteConfigMapModuleResult, RouteName)
			else
				return ChildIsScreenRouterSymbolRobloxModules[RouteName].getComponentForState(Route)
			end
		end,
		getComponentForRouteName = function(p4)
			-- upvalues: GetScreenForRouteNameModule (upval), ValidateRouteConfigMapModuleResult (copy)
			return GetScreenForRouteNameModule(ValidateRouteConfigMapModuleResult, p4)
		end,
		getActionCreators = function(p4, Key)
			-- upvalues: Object (upval), GetCustomActionCreators (copy), StackActionsModule (upval), InvariantModule (upval), NavigationActionsModule (upval)
			return Object.assign(table.clone(GetCustomActionCreators(p4, Key)), {
				pop = function(AssignResult, p5)
					-- upvalues: StackActionsModule (upval), Object (upval)
					return StackActionsModule.pop(Object.assign({ n = AssignResult }, p5 or {}))
				end,
				popToTop = function(p5)
					-- upvalues: StackActionsModule (upval)
					return StackActionsModule.popToTop(p5)
				end,
				push = function(RouteName, AssignResult, Action)
					-- upvalues: StackActionsModule (upval)
					return StackActionsModule.push({
						routeName = RouteName,
						params = AssignResult,
						action = Action
					})
				end,
				replace = function(RouteName, Params, Action, NewKey)
					-- upvalues: StackActionsModule (upval), p4 (copy), InvariantModule (upval)
					if type(RouteName) == "string" then
						return StackActionsModule.replace({
							routeName = RouteName,
							params = Params,
							action = Action,
							key = p4.key,
							newKey = NewKey
						})
					else
						InvariantModule(type(RouteName) == "table", "replaceWith must be a table or string")
						InvariantModule(Params == nil, "params must not be provided to .replace() when specifying a table")
						InvariantModule(Action == nil, "Child action must not be provided to .replace() when specifying a table")
						InvariantModule(NewKey == nil, "newKey must not be provided to .replace() when specifying a table")
						
						return StackActionsModule.replace(RouteName)
					end
				end,
				reset = function(Actions, p5)
					-- upvalues: StackActionsModule (upval), Key (copy)
					return StackActionsModule.reset({
						actions = Actions,
						index = if p5 == nil then #Actions else p5,
						key = Key
					})
				end,
				dismiss = function()
					-- upvalues: NavigationActionsModule (upval), Key (copy)
					return NavigationActionsModule.back({ key = Key })
				end
			})
		end,
		getStateForAction = function(Action, Tbl)
			-- upvalues: getInitialState (copy), StackActionsModule (upval), NavigationActionsModule (upval), ChildIsScreenRouterSymbolRobloxModules (copy), ChildIsScreenRouterSymbolRobloxModule (upval), StateUtilsModule (upval), Object (upval), InvariantModule (upval), Array (upval), getParamsForRouteAndAction (copy), KeyGeneratorModule (upval), isResetToRootStack (upval), behavesLikePushAction (upval)
			if not Tbl then
				return (getInitialState(Action))
			end
			local Route = Tbl.routes[Tbl.index]
			
			if isResetToRootStack(Action) or Action.type == NavigationActionsModule.Navigate then
				if Action.type == NavigationActionsModule.Navigate then
					local Route1 = nil
					local StateForAction = nil
					for i = #Tbl.routes, 1, -1 do
						Route1 = Tbl.routes[i]
						local ChildIsScreenRouterSymbolRobloxModule2 = ChildIsScreenRouterSymbolRobloxModules[Route1.routeName]
						local Action1 = if Action.routeName == Route1.routeName and Action.action then Action.action else Action
						
						if ChildIsScreenRouterSymbolRobloxModule2 ~= nil and ChildIsScreenRouterSymbolRobloxModule2 ~= ChildIsScreenRouterSymbolRobloxModule then
							StateForAction = ChildIsScreenRouterSymbolRobloxModule2.getStateForAction(Action1, Route1)
							
							if StateForAction == nil or StateForAction ~= Route1 then
								local ReplaceAndPruneResult = StateUtilsModule.replaceAndPrune(Tbl, if StateForAction then StateForAction.key else Route1.key, StateForAction or Route1)
								
								return Object.assign(table.clone(ReplaceAndPruneResult), {
									isTransitioning = if Tbl.index == ReplaceAndPruneResult.index then Tbl.isTransitioning else Action.immediate ~= true
								})
							end
						end
					end
				end
			else
				local ChildIsScreenRouterSymbolRobloxModule1 = ChildIsScreenRouterSymbolRobloxModules[Route.routeName]
				
				if ChildIsScreenRouterSymbolRobloxModule1 ~= nil and ChildIsScreenRouterSymbolRobloxModule1 ~= ChildIsScreenRouterSymbolRobloxModule then
					local StateForAction = ChildIsScreenRouterSymbolRobloxModule1.getStateForAction(Action, Route)
					
					if StateForAction ~= nil and StateForAction ~= Route then
						return StateUtilsModule.replaceAt(Tbl, Route.key, StateForAction, Action.type == NavigationActionsModule.SetParams)
					end
				end
			end
			if behavesLikePushAction(Action) and ChildIsScreenRouterSymbolRobloxModules[Action.routeName] ~= nil then
				local ChildIsScreenRouterSymbolRobloxModule3 = ChildIsScreenRouterSymbolRobloxModules[Action.routeName]
				InvariantModule(Action.type ~= StackActionsModule.Push or Action.key == nil, "StackRouter does not support key on the push action")
				
				local function v61(p4): boolean
					-- upvalues: Action (copy)
					return p4.routeName == Action.routeName
				end
				
				if Action.key then
					v61 = function(p4): boolean
						-- upvalues: Action (copy)
						return p4.key == Action.key
					end
				end
				local Index: number = Array.findIndex(Tbl.routes, v61)
				
				if Action.type == StackActionsModule.Push or not (Index > 0) then
					local AssignResult = nil
					if ChildIsScreenRouterSymbolRobloxModule3 == ChildIsScreenRouterSymbolRobloxModule then
						AssignResult = {
							params = getParamsForRouteAndAction(Action.routeName, Action),
							routeName = Action.routeName,
							key = Action.key or KeyGeneratorModule.generateKey()
						}
					else
						local Action2 = Action.action or NavigationActionsModule.init({
							params = getParamsForRouteAndAction(Action.routeName, Action)
						})
						AssignResult = Object.assign({
							params = getParamsForRouteAndAction(Action.routeName, Action)
						}, ChildIsScreenRouterSymbolRobloxModule3.getStateForAction(Action2), {
							routeName = Action.routeName,
							key = Action.key or KeyGeneratorModule.generateKey()
						})
					end
					return Object.assign(StateUtilsModule.push(Tbl, AssignResult), { isTransitioning = Action.immediate ~= true })
				else
					if Tbl.index == Index and not Action.params then
						return nil
					end
					local SliceResult = Array.slice(Tbl.routes, 1, Index + 1)
					
					if Action.params then
						local Route2 = Tbl.routes[Index]
						SliceResult[Index] = Object.assign(table.clone(Route2), {
							params = if Action.params == Object.None then Object.None elseif Route2.params then Object.assign(table.clone(Route2.params), Action.params) else table.clone(Action.params)
						})
					end
					return Object.assign(table.clone(Tbl), {
						isTransitioning = if Tbl.index == Index then Tbl.isTransitioning else Action.immediate ~= true,
						index = Index,
						routes = SliceResult
					})
				end
			else
				if Action.type == StackActionsModule.Push and ChildIsScreenRouterSymbolRobloxModules[Action.routeName] == nil then
					return Tbl
				end
				if behavesLikePushAction(Action) then
					local Tbl1 = nil
					for ChildIsScreenRouterSymbolRobloxModule5 in ChildIsScreenRouterSymbolRobloxModules do
						local ChildIsScreenRouterSymbolRobloxModule4 = ChildIsScreenRouterSymbolRobloxModules[ChildIsScreenRouterSymbolRobloxModule5]
						
						if ChildIsScreenRouterSymbolRobloxModule4 ~= nil and ChildIsScreenRouterSymbolRobloxModule4 ~= ChildIsScreenRouterSymbolRobloxModule then
							local StateForAction = ChildIsScreenRouterSymbolRobloxModule4.getStateForAction(NavigationActionsModule.init())
							local StateForAction1 = ChildIsScreenRouterSymbolRobloxModule4.getStateForAction(Action, StateForAction)
							Tbl1 = nil
							
							if StateForAction1 == nil then
								Tbl1 = StateForAction
							elseif StateForAction1 ~= StateForAction then
								Tbl1 = StateForAction1
							end
							if Tbl1 then
								local AssignResult = Object.assign(table.clone(Tbl1), {
									routeName = ChildIsScreenRouterSymbolRobloxModule5,
									key = Action.key or KeyGeneratorModule.generateKey()
								})
								
								return Object.assign(StateUtilsModule.push(Tbl, AssignResult), { isTransitioning = Action.immediate ~= true })
							end
						end
					end
				end
				if Action.type ~= StackActionsModule.PopToTop then
					if Action.type == StackActionsModule.Replace then
						local CountRoutes = if Action.key == nil and #Tbl.routes > 0 then #Tbl.routes else Array.findIndex(Tbl.routes, function(p4): boolean
							-- upvalues: Action (copy)
							return p4.key == Action.key
						end)
						
						if CountRoutes > 0 then
							local ChildIsScreenRouterSymbolRobloxModule6 = ChildIsScreenRouterSymbolRobloxModules[Action.routeName]
							local StateForAction = {}
							
							if ChildIsScreenRouterSymbolRobloxModule6 ~= nil and ChildIsScreenRouterSymbolRobloxModule6 ~= ChildIsScreenRouterSymbolRobloxModule then
								local Action3 = Action.action or NavigationActionsModule.init({
									params = getParamsForRouteAndAction(Action.routeName, Action)
								})
								StateForAction = ChildIsScreenRouterSymbolRobloxModule6.getStateForAction(Action3)
							end
							local Copy = table.clone(Tbl.routes)
							Copy[CountRoutes] = Object.assign({
								params = getParamsForRouteAndAction(Action.routeName, Action)
							}, StateForAction, {
								routeName = Action.routeName,
								key = Action.newKey or KeyGeneratorModule.generateKey()
							})
							
							return Object.assign(table.clone(Tbl), { routes = Copy })
						end
					end
					if Action.type == StackActionsModule.CompleteTransition and (Action.key == nil or Action.key == Tbl.key) and (Action.toChildKey == Tbl.routes[Tbl.index].key and Tbl.isTransitioning) then
						return Object.assign(table.clone(Tbl), { isTransitioning = false })
					end
					if Action.type == NavigationActionsModule.SetParams then
						local Key1 = Action.key
						local Index: number = Array.findIndex(Tbl.routes, function(p4): boolean
							-- upvalues: Key1 (copy)
							return p4.key == Key1
						end)
						
						if Index > 0 then
							local Route3 = Tbl.routes[Index]
							local None = if Action.params == Object.None then Object.None elseif Route3.params and Action.params then Object.assign(table.clone(Route3.params), Action.params) elseif Route3.params then table.clone(Route3.params) elseif Action.params then table.clone(Action.params) else {}
							local Copy = table.clone(Tbl.routes)
							Copy[Index] = Object.assign(table.clone(Route3), { params = None })
							
							return Object.assign(table.clone(Tbl), { routes = Copy })
						end
					end
					if Action.type ~= StackActionsModule.Reset then
						if Action.type == NavigationActionsModule.Back or Action.type == StackActionsModule.Pop then
							local Key = Action.key
							local N = Action.n
							local Immediate = Action.immediate
							local Prune = Action.prune
							
							if Action.type == StackActionsModule.Pop and Prune == false and Key then
								local Index1: number = Array.findIndex(Tbl.routes, function(p4): boolean
									-- upvalues: Key (copy)
									return p4.key == Key
								end)
								
								if Index1 > 0 then
									local ConcatResult = Array.concat(Array.slice(Tbl.routes, 1, math.max(Index1 - (N or 1), 1) + 1), Array.slice(Tbl.routes, Index1 + 1))
									
									if #ConcatResult > 0 then
										return Object.assign(table.clone(Tbl), {
											routes = ConcatResult,
											index = #ConcatResult,
											isTransitioning = Immediate ~= true
										})
									end
								end
							else
								local Index = Tbl.index
								
								if Action.type == StackActionsModule.Pop and N ~= nil then
									Index = math.max(2, Tbl.index - N + 1)
								elseif Key then
									Index = Array.findIndex(Tbl.routes, function(p4): boolean
										-- upvalues: Key (copy)
										return p4.key == Key
									end)
								end
								if Index > 1 then
									return Object.assign(table.clone(Tbl), {
										routes = Array.slice(Tbl.routes, 1, Index),
										index = Index - 1,
										isTransitioning = Immediate ~= true
									})
								end
							end
						end
						local IndexOfResult = if Action.key then StateUtilsModule.indexOf(Tbl, Action.key) else nil
						local Route3 = nil
						local StateForAction = nil
						for i = #Tbl.routes, 1, -1 do
							Route3 = Tbl.routes[i]
							
							if Route3.key ~= Route.key and (IndexOfResult == 1 or Route3.key == Action.key) then
								local ChildIsScreenRouterSymbolRobloxModule7 = ChildIsScreenRouterSymbolRobloxModules[Route3.routeName]
								
								if ChildIsScreenRouterSymbolRobloxModule7 ~= nil and ChildIsScreenRouterSymbolRobloxModule7 ~= ChildIsScreenRouterSymbolRobloxModule then
									StateForAction = ChildIsScreenRouterSymbolRobloxModule7.getStateForAction(Action, Route3)
									
									if StateForAction == nil then
										return Tbl
									end
									if StateForAction ~= Route3 then
										return StateUtilsModule.replaceAt(Tbl, Route3.key, StateForAction, Action.preserveFocus)
									end
								end
							end
						end
						return Tbl
					elseif Action.key == nil or Action.key == Tbl.key then
						local MapResult = if Action.actions then Array.map(Action.actions, function(p4)
							-- upvalues: ChildIsScreenRouterSymbolRobloxModules (upval), ChildIsScreenRouterSymbolRobloxModule (upval), NavigationActionsModule (upval), getParamsForRouteAndAction (upval), Object (upval), KeyGeneratorModule (upval)
							local ChildIsScreenRouterSymbolRobloxModule1 = ChildIsScreenRouterSymbolRobloxModules[p4.routeName]
							local StateForAction = {}
							
							if ChildIsScreenRouterSymbolRobloxModule1 ~= nil and ChildIsScreenRouterSymbolRobloxModule1 ~= ChildIsScreenRouterSymbolRobloxModule then
								local Action = p4.action or NavigationActionsModule.init({ params = getParamsForRouteAndAction(p4.routeName, p4) })
								StateForAction = ChildIsScreenRouterSymbolRobloxModule1.getStateForAction(Action)
							end
							return Object.assign({ params = getParamsForRouteAndAction(p4.routeName, p4) }, StateForAction, {
								routeName = p4.routeName,
								key = p4.key or KeyGeneratorModule.generateKey()
							})
						end) else {}
						
						return Object.assign(table.clone(Tbl), { routes = MapResult, index = Action.index })
					else
						return Tbl
					end
				elseif Action.key and Tbl.key ~= Action.key then
					return Tbl
				elseif Tbl.index > 1 then
					return Object.assign(table.clone(Tbl), {
						index = 1,
						isTransitioning = Action.immediate ~= true,
						routes = { Tbl.routes[1] }
					})
				else
					return Tbl
				end
			end
		end,
		getPathAndParamsForState = function(InitialState)
			-- upvalues: GetPathAndParamsForRouteFunction (copy)
			return GetPathAndParamsForRouteFunction(InitialState.routes[InitialState.index])
		end,
		getActionForPathAndParams = function(p4, p5)
			-- upvalues: GetActionForPathAndParamsFunction (copy)
			return GetActionForPathAndParamsFunction(p4, p5)
		end,
		getScreenOptions = CreateConfigGetterModule(ValidateRouteConfigMapModuleResult, p3.defaultNavigationOptions)
	}
end