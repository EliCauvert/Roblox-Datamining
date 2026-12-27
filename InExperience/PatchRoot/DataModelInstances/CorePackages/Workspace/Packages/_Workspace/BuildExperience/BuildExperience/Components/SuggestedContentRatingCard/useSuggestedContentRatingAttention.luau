local AppLifecycleObserverService = game:GetService("AppLifecycleObserverService")
local Parent = script:FindFirstAncestor("BuildExperience").Parent
local BuildContentRatingModule = require(Parent.DataHydration.BuildContentRating)
local DataHydrationModule = require(Parent.DataHydration)
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)

return function(p1: number, Enabled, p2): boolean
	-- upvalues: BuildContentRatingModule (copy), AppLifecycleObserverService (copy), ReactModule (copy), DataHydrationModule (copy), SignalsReactModule (copy)
	local BuildContentRatingStore = BuildContentRatingModule.getBuildContentRatingStore(false)
	local v1 = if p1 == nil or p1 <= 0 then nil else p1
	local IsEnabled = Enabled ~= false
	local P1 = p2 or AppLifecycleObserverService
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: v1 (copy), BuildContentRatingStore (copy), DataHydrationModule (upval), UseStateResult2 (copy)
		if v1 ~= nil and BuildContentRatingStore.getRating(v1).status(false) == DataHydrationModule.DataStatus.Ready then
			UseStateResult2(v1)
		end
	end, { BuildContentRatingStore, v1 })
	local UseRefResult = ReactModule.useRef(false)
	ReactModule.useEffect(function()
		-- upvalues: P1 (copy), UseRefResult (copy)
		local OnHideConnection = P1.OnHide:Connect(function()
			-- upvalues: UseRefResult (upval)
			UseRefResult.current = true
		end)
		local OnUnhideConnection = P1.OnUnhide:Connect(function()
			-- upvalues: UseRefResult (upval)
			UseRefResult.current = false
		end)
		
		return function()
			-- upvalues: OnHideConnection (copy), OnUnhideConnection (copy)
			OnHideConnection:Disconnect()
			OnUnhideConnection:Disconnect()
		end
	end, { P1 })
	ReactModule.useEffect(function()
		-- upvalues: v1 (copy), IsEnabled (copy), UseRefResult (copy), BuildContentRatingStore (copy), P1 (copy), UseResult (copy)
		if v1 == nil or not IsEnabled then
			return nil
		else
			local ObserveInChatResult = if UseRefResult.current then nil else BuildContentRatingStore.observeInChat(v1)
			local RefreshResult = nil
			local OnHideConnection = P1.OnHide:Connect(function()
				-- upvalues: ObserveInChatResult (ref)
				if ObserveInChatResult ~= nil then
					ObserveInChatResult()
					ObserveInChatResult = nil
				end
			end)
			local OnUnhideConnection = P1.OnUnhide:Connect(function()
				-- upvalues: ObserveInChatResult (ref), BuildContentRatingStore (upval), v1 (copy), RefreshResult (ref), UseResult (upval)
				if ObserveInChatResult == nil then
					ObserveInChatResult = BuildContentRatingStore.observeInChat(v1)
				end
				if RefreshResult ~= nil then
					RefreshResult()
				end
				RefreshResult = BuildContentRatingStore.refresh(v1, UseResult)
			end)
			
			return function()
				-- upvalues: OnHideConnection (copy), OnUnhideConnection (copy), ObserveInChatResult (ref), RefreshResult (ref)
				OnHideConnection:Disconnect()
				OnUnhideConnection:Disconnect()
				
				if ObserveInChatResult ~= nil then
					ObserveInChatResult()
				end
				if RefreshResult ~= nil then
					RefreshResult()
				end
			end
		end
	end, {
		BuildContentRatingStore,
		v1,
		IsEnabled,
		P1,
		UseResult
	})
	local UseRefResult1 = ReactModule.useRef(nil)
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2 (copy), UseRefResult1 (copy), v1 (copy), BuildContentRatingStore (copy)
		UseStateResult2(nil)
		UseRefResult1.current = if v1 == nil then nil else BuildContentRatingStore.getRating(v1).data(false)
	end, { BuildContentRatingStore, v1 })
	ReactModule.useEffect(function()
		-- upvalues: v1 (copy), IsEnabled (copy), UseRefResult (copy), BuildContentRatingStore (copy), UseResult (copy)
		return if v1 == nil or not IsEnabled or UseRefResult.current then nil else BuildContentRatingStore.refresh(v1, UseResult)
	end, { BuildContentRatingStore, v1, IsEnabled, UseResult })
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: BuildContentRatingStore (copy), v1 (copy)
		return BuildContentRatingStore.getRating(if v1 == nil then 0 else v1)
	end, { BuildContentRatingStore, v1 })
	local UseSignalStateResult = SignalsReactModule.useSignalState(UseMemoResult.data)
	ReactModule.useEffect(function()
		-- upvalues: UseSignalStateResult (copy), UseRefResult1 (copy), UseMemoResult (copy), UseResult (copy)
		if UseSignalStateResult ~= nil and UseSignalStateResult ~= UseRefResult1.current and UseMemoResult.data(false) == UseSignalStateResult then
			UseResult()
		end
	end, { UseSignalStateResult, UseMemoResult, UseResult })
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(BuildContentRatingStore.getIsForbidden)
	
	return v1 ~= nil and (UseStateResult == v1 and (UseSignalStateResult1[v1] ~= true and (UseSignalStateResult ~= nil and (UseSignalStateResult.state == "ready" and not UseSignalStateResult.viewed))))
end