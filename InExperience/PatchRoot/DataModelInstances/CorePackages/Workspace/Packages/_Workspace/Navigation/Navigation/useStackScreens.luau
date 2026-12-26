-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.8ms ]]

local Parent = script.Parent.Parent
local ReactModule = require(Parent.React)
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Object = LuauPolyfillModule.Object
local StackActions = require(Parent.RoactNavigation).StackActions
local FFlagLuaAppDerivedStackAndSwitchState = require(Parent.SharedFlags).FFlagLuaAppDerivedStackAndSwitchState
local ViewStateModule = require(script.Parent.ViewState)
local _ = require(script.Parent.types)

local function RouteViewStatesReducer(Tbl, SetClosingInfo)
	-- upvalues: Array (copy), RouteViewStatesReducer (copy), ViewStateModule (copy), Object (copy)
	local Index = Array.findIndex(Tbl, function(p1): boolean
		-- upvalues: SetClosingInfo (copy)
		return p1.descriptor.key == SetClosingInfo.key
	end)
	
	if SetClosingInfo.type == "SetCurrent" then
		for _, Route in SetClosingInfo.navigationState.routes do
			Tbl = RouteViewStatesReducer(Tbl, {
				type = "SetOpening",
				key = Route.key,
				descriptor = SetClosingInfo.descriptors[Route.key]
			})
		end
		for _, Value in Tbl do
			if SetClosingInfo.descriptors[Value.descriptor.key] == nil then
				Tbl = RouteViewStatesReducer(Tbl, { type = "SetClosing", key = Value.descriptor.key })
			end
		end
		return Tbl
	else
		if SetClosingInfo.type ~= "SetOpening" then
			if SetClosingInfo.type ~= "SetOpened" then
				if SetClosingInfo.type ~= "SetClosing" then
					if SetClosingInfo.type == "SetClosed" and Index ~= -1 and Tbl[Index].viewState == ViewStateModule.Closing then
						Tbl = table.clone(Tbl)
						table.remove(Tbl, Index)
					end
				elseif Index ~= -1 and Tbl[Index].viewState ~= ViewStateModule.Closing then
					Tbl = table.clone(Tbl)
					Tbl[Index] = Object.assign({}, Tbl[Index], { viewState = ViewStateModule.Closing })
					
					return Tbl
				end
			elseif Index ~= -1 and Tbl[Index].viewState == ViewStateModule.Opening then
				Tbl = table.clone(Tbl)
				Tbl[Index] = Object.assign({}, Tbl[Index], { viewState = ViewStateModule.Opened })
				
				return Tbl
			end
		elseif Index == -1 then
			Tbl = table.clone(Tbl)
			table.insert(Tbl, {
				viewState = ViewStateModule.Opening,
				descriptor = SetClosingInfo.descriptor
			})
			
			return Tbl
		elseif Tbl[Index].viewState == ViewStateModule.Closing then
			Tbl = table.clone(Tbl)
			Tbl[Index] = Object.assign({}, Tbl[Index], {
				viewState = ViewStateModule.Opening,
				descriptor = SetClosingInfo.descriptor
			})
			
			return Tbl
		elseif Tbl[Index].descriptor ~= SetClosingInfo.descriptor then
			Tbl = table.clone(Tbl)
			Tbl[Index] = Object.assign({}, Tbl[Index], { descriptor = SetClosingInfo.descriptor })
			
			return Tbl
		end
		return Tbl
	end
end

return function(p1)
	-- upvalues: ReactModule (copy), RouteViewStatesReducer (copy), FFlagLuaAppDerivedStackAndSwitchState (copy), StackActions (copy), Array (copy), Object (copy)
	local Navigation = p1.navigation
	local State = Navigation.state
	local Descriptors = p1.descriptors
	local UseReducerResult, UseReducerResult2 = ReactModule.useReducer(RouteViewStatesReducer, {})
	
	if FFlagLuaAppDerivedStackAndSwitchState then
		ReactModule.useMemo(function()
			-- upvalues: UseReducerResult2 (copy), State (copy), Descriptors (copy)
			UseReducerResult2({
				type = "SetCurrent",
				navigationState = State,
				descriptors = Descriptors
			})
		end, { State, Descriptors })
	else
		ReactModule.useLayoutEffect(function()
			-- upvalues: UseReducerResult2 (copy), State (copy), Descriptors (copy)
			UseReducerResult2({
				type = "SetCurrent",
				navigationState = State,
				descriptors = Descriptors
			})
		end, { State, Descriptors })
	end
	local UseResult = ReactModule.useCallback(function(ToChildKey)
		-- upvalues: Navigation (copy), StackActions (upval)
		if Navigation.state.isTransitioning then
			Navigation.dispatch(StackActions.completeTransition({ key = Navigation.state.key, toChildKey = ToChildKey }))
		end
	end, { Navigation })
	local UseResult1 = ReactModule.useCallback(function(p2)
		-- upvalues: UseReducerResult2 (copy), UseResult (copy)
		UseReducerResult2({ type = "SetOpened", key = p2.descriptor.key })
		UseResult(p2.descriptor.key)
	end, { UseResult })
	local UseResult2 = ReactModule.useCallback(function(p2)
		-- upvalues: UseReducerResult2 (copy)
		UseReducerResult2({ type = "SetClosed", key = p2.descriptor.key })
	end, {})
	
	return (ReactModule.useMemo(function()
		-- upvalues: Array (upval), UseReducerResult (copy), Object (upval), UseResult1 (copy), UseResult2 (copy)
		return Array.map(UseReducerResult, function(p2)
			-- upvalues: Object (upval), UseResult1 (upval), UseResult2 (upval)
			return Object.assign({}, p2, {
				setOpened = function()
					-- upvalues: UseResult1 (upval), p2 (copy)
					UseResult1(p2)
				end,
				setClosed = function()
					-- upvalues: UseResult2 (upval), p2 (copy)
					UseResult2(p2)
				end
			})
		end)
	end, { UseReducerResult, UseResult1, UseResult2 }))
end