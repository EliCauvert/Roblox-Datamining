-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.7ms ]]

local Parent = script:FindFirstAncestor("FocusNavigationUtils").Parent
local ReactModule = require(Parent.React)
local ReactFocusNavigationModule = require(Parent.ReactFocusNavigation)
local PendingActivationOnFocusModule = require(script.Parent.PendingActivationOnFocus)
local v1 = nil
local v2 = nil

return function(p1, p2, Current, Current1, Current2, Enabled, p3: number)
	-- upvalues: ReactModule (copy), ReactFocusNavigationModule (copy), v1 (ref), v2 (ref), PendingActivationOnFocusModule (copy)
	local HasCurrent = Current ~= nil
	local IsEnabled = Enabled == true
	local Delay = if p3 == nil or not (p3 > 0) then nil else p3
	local UseRefResult = ReactModule.useRef(Current)
	local UseRefResult1 = ReactModule.useRef(Current1)
	local UseRefResult2 = ReactModule.useRef(Current2)
	UseRefResult.current = Current
	UseRefResult1.current = Current1
	UseRefResult2.current = Current2
	local UseContextResult = ReactModule.useContext(ReactFocusNavigationModule.FocusNavigationContext)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), HasCurrent (copy), UseContextResult (copy), UseRefResult2 (copy), IsEnabled (copy), v1 (upval), v2 (upval), PendingActivationOnFocusModule (upval), UseRefResult (copy), p2 (copy), UseRefResult1 (copy), Delay (copy)
		if p1 and HasCurrent and UseContextResult then
			local Owner = {}
			
			local function getIdentity() --[[ Line: 49 | Recovered 3 calls inlined by the compiler ]]
				-- upvalues: UseRefResult2 (upval)
				local CurrentFunction = UseRefResult2.current
				
				return if CurrentFunction then CurrentFunction() else nil
			end
			
			local function isAlreadyActivated(p4, p5): boolean --[[ Line: 54 | Recovered 3 calls inlined by the compiler ]]
				-- upvalues: IsEnabled (upval), v1 (upval), v2 (upval)
				return not IsEnabled and (v1 == p4 and v2 == p5)
			end
			
			local function isOwnPendingActivation(): boolean --[[ Line: 60 | Recovered 2 calls inlined by the compiler ]]
				-- upvalues: PendingActivationOnFocusModule (upval), Owner (copy)
				local GetResult = PendingActivationOnFocusModule.get()
				
				return GetResult ~= nil and GetResult.owner == Owner
			end
			
			local function commitActivation(p4, p5) --[[ Line: 65 | Recovered 3 calls inlined by the compiler ]]
				-- upvalues: IsEnabled (upval), v1 (upval), v2 (upval), UseRefResult (upval)
				if not IsEnabled then
					v1 = p4
					v2 = p5
				end
				local CurrentFunction: () -> () = UseRefResult.current
				
				if CurrentFunction then
					CurrentFunction()
				end
			end
			
			local SubscribeResult = UseContextResult.focusedGuiObject:subscribe(function(p4)
				-- upvalues: p2 (upval), UseRefResult1 (upval), PendingActivationOnFocusModule (upval), IsEnabled (upval), UseRefResult2 (upval), v1 (upval), v2 (upval), Delay (upval), UseRefResult (upval), Owner (copy), commitActivation (copy), isOwnPendingActivation (copy), getIdentity (copy), isAlreadyActivated (copy)
				local Current = p2.current
				local CurrentFunction = UseRefResult1.current
				local CurrentResult = if CurrentFunction then CurrentFunction(Current) else Current
				
				if CurrentResult == nil or p4 ~= CurrentResult then
					if isOwnPendingActivation() then
						if p4 == nil then
							PendingActivationOnFocusModule.cancel()
							
							return
						end
						local GetResult = PendingActivationOnFocusModule.get()
						task.defer(function()
							-- upvalues: PendingActivationOnFocusModule (upval), GetResult (copy)
							if PendingActivationOnFocusModule.get() == GetResult then
								PendingActivationOnFocusModule.flush()
							end
						end)
					end
				else
					PendingActivationOnFocusModule.cancel()
					local v3 = nil
					
					if IsEnabled then
						v3 = nil
					else
						v3 = getIdentity()
					end
					if isAlreadyActivated(CurrentResult, v3) then return end
					if Delay ~= nil then
						PendingActivationOnFocusModule.set({
							owner = Owner,
							thread = task.delay(Delay, function()
								-- upvalues: PendingActivationOnFocusModule (upval), UseRefResult2 (upval), CurrentResult (copy), IsEnabled (upval), v1 (upval), v2 (upval), UseRefResult (upval), commitActivation (upval), getIdentity (upval), isAlreadyActivated (upval)
								PendingActivationOnFocusModule.set(nil)
								local Identity = getIdentity()
								
								if isAlreadyActivated(CurrentResult, Identity) then return end
								commitActivation(CurrentResult, Identity)
							end),
							activate = function()
								-- upvalues: UseRefResult2 (upval), CurrentResult (copy), IsEnabled (upval), v1 (upval), v2 (upval), UseRefResult (upval), commitActivation (upval), getIdentity (upval), isAlreadyActivated (upval)
								local Identity = getIdentity()
								
								if isAlreadyActivated(CurrentResult, Identity) then
									return nil
								end
								commitActivation(CurrentResult, Identity)
								return Identity
							end
						})
						
						return
					end
					commitActivation(CurrentResult, v3)
				end
			end)
			
			return function()
				-- upvalues: SubscribeResult (copy), PendingActivationOnFocusModule (upval), Owner (copy), isOwnPendingActivation (copy)
				SubscribeResult:unsubscribe()
				
				if isOwnPendingActivation() then
					PendingActivationOnFocusModule.cancel()
				end
			end
		else
			return function() end
		end
	end, {
		p1, HasCurrent, IsEnabled, Delay, UseContextResult, p2
	})
end