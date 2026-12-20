local Parent = script:FindFirstAncestor("AppThemeKeys").Parent
local SignalsModule = require(Parent.Signals)
local DelayWhileActiveModule = require(Parent.AppLifecycle.delayWhileActive)
local ReadThemeAccessModule = require(script.Parent.readThemeAccess)
local AppThemeKeys = require(Parent.Host.createLogger)("AppThemeKeys")

return function(p1)
	-- upvalues: Parent (copy), SignalsModule (copy), ReadThemeAccessModule (copy), DelayWhileActiveModule (copy), AppThemeKeys (copy)
	local Host = p1.host
	local Store = p1.store
	
	return {
		start = function()
			-- upvalues: Parent (upval), SignalsModule (upval), Host (copy), ReadThemeAccessModule (upval), Store (copy), DelayWhileActiveModule (upval), AppThemeKeys (upval)
			local GetResult = require(script.Parent.Generated.StateStores.ThemeKeysStateStore).get()
			local GetResult1 = require(script.Parent.Generated.StateStores.DrawnColorModeStateStore).get()
			local GetResult2 = require(Parent.UserSettings.Generated.StateStores.UserSettingsStateStore).get()
			local GetResult3 = require(Parent.DesignTokens.SystemTheme).get()
			local SubscribeModule = require(Parent.Realtime.subscribe)
			local Computed = SignalsModule.createComputed(function(p2)
				-- upvalues: Host (upval), ReadThemeAccessModule (upval), GetResult (copy)
				local UserIdResult = Host.identity.userId(p2)
				
				return if UserIdResult == nil or ReadThemeAccessModule(p2, GetResult).access ~= "Enabled" then nil else UserIdResult
			end)
			
			local function _(AccountKey)
				-- upvalues: GetResult (copy), GetResult3 (copy), GetResult1 (copy)
				local AccountKey1 = GetResult.getAccountKey(false)
				GetResult.setAccountKey(AccountKey)
				
				if AccountKey == "Halloween2026" and AccountKey1 ~= AccountKey and GetResult3.isAvailable() then
					GetResult1.chooseColorMode("Dark")
				end
			end
			
			local v1 = nil
			local Signal, Signal2 = SignalsModule.createSignal(nil)
			local Callback = nil
			local Effect = SignalsModule.createEffect(function(p2)
				-- upvalues: Computed (copy), Host (upval), v1 (ref), Callback (ref), GetResult (copy), Store (upval), Signal2 (copy), DelayWhileActiveModule (upval), GetResult2 (copy)
				local ComputedResult = Computed(p2)
				local UserIdResult = Host.identity.userId(p2)
				local IsNotUserIdResultMatch: boolean = UserIdResult ~= nil and (v1 ~= nil and UserIdResult ~= v1)
				v1 = UserIdResult
				
				if Callback ~= nil then
					Callback()
					Callback = nil
				end
				GetResult.setAccountKey(nil)
				Store.setSyncedUserId(nil)
				Signal2(nil)
				
				if ComputedResult == nil then return end
				if IsNotUserIdResultMatch then
					Callback = DelayWhileActiveModule(0, function()
						-- upvalues: Callback (upval), Signal2 (upval), ComputedResult (copy), GetResult2 (upval)
						Callback = nil
						Signal2(ComputedResult)
						GetResult2.fetch()
					end)
					
					return
				else
					Signal2(ComputedResult)
					GetResult2.fetch()
				end
			end)
			
			local _ = function(p2, WriterUserId): boolean
				-- upvalues: GetResult (copy)
				return WriterUserId ~= nil and (GetResult.getWriteStatus(p2) == "Pending" and GetResult.getWriterUserId(p2) == WriterUserId)
			end
			
			local Effect1 = SignalsModule.createEffect(function(p2)
				-- upvalues: Computed (copy), GetResult2 (copy), Signal (copy), GetResult (copy), GetResult3 (copy), GetResult1 (copy), Store (upval), AppThemeKeys (upval)
				local ComputedResult = Computed(p2)
				local StatusResult = GetResult2.status(p2)
				local IsSignalResultMatch = Signal(p2) == ComputedResult
				
				if ComputedResult == nil or (ComputedResult ~= nil and (GetResult.getWriteStatus(p2) == "Pending" and GetResult.getWriterUserId(p2) == ComputedResult) or not IsSignalResultMatch) then return end
				if StatusResult == "Ready" then
					local AccountTheme = GetResult2.getAccountTheme(p2)
					local AccountKey = GetResult.getAccountKey(false)
					GetResult.setAccountKey(AccountTheme)
					
					if AccountTheme == "Halloween2026" and AccountKey ~= AccountTheme and GetResult3.isAvailable() then
						GetResult1.chooseColorMode("Dark")
					end
					Store.setSyncedUserId(ComputedResult)
					
					return
				elseif StatusResult == "Failed" then
					AppThemeKeys.warning("The account theme could not be fetched", { userId = ComputedResult })
				end
			end)
			local Flag = false
			local v2 = nil
			local Effect2 = SignalsModule.createEffect(function(p2)
				-- upvalues: Computed (copy), GetResult (copy), v2 (ref), Flag (ref), GetResult2 (copy)
				local ComputedResult = Computed(p2)
				local WriteStatus = GetResult.getWriteStatus(p2)
				
				if ComputedResult ~= v2 then
					v2 = ComputedResult
					Flag = false
				end
				if ComputedResult == nil then return end
				if ComputedResult ~= nil and (GetResult.getWriteStatus(p2) == "Pending" and GetResult.getWriterUserId(p2) == ComputedResult) then
					Flag = true
					
					return
				end
				if WriteStatus ~= "Pending" then
					local IsIdle: boolean = Flag and WriteStatus == "Idle"
					Flag = false
					
					if IsIdle then
						GetResult2.refetch()
					end
				end
			end)
			
			local _ = function()
				-- upvalues: Computed (copy), GetResult2 (copy)
				if Computed(false) ~= nil then
					GetResult2.refetch()
				end
			end
			
			local UserSettingsChanged = SubscribeModule("UserSettingsChanged", {
				onEvent = function(p2)
					-- upvalues: Computed (copy), GetResult2 (copy)
					local SettingsChanged = if type(p2) == "table" then p2.SettingsChanged else nil
					
					if type(SettingsChanged) == "table" then
						for _, value in SettingsChanged do
							if value == "AccountTheme" then
								if Computed(false) == nil then break end
								GetResult2.refetch()
								break
							else
								continue
							end
						end
					end
				end,
				onResync = function(p3)
					-- upvalues: Computed (copy), GetResult2 (copy)
					if (p3 == "resumed" or p3 == "missedEvents") and Computed(false) ~= nil then
						GetResult2.refetch()
					end
				end
			})
			
			return function()
				-- upvalues: UserSettingsChanged (copy), Effect1 (copy), Effect2 (copy), Effect (copy), Callback (ref)
				UserSettingsChanged()
				Effect1()
				Effect2()
				Effect()
				
				if Callback ~= nil then
					Callback()
					Callback = nil
				end
			end
		end
	}
end