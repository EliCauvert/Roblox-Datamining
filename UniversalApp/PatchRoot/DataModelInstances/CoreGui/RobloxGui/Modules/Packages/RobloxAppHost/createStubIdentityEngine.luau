local _ = script:FindFirstAncestor("RobloxAppHost").Parent

return function(Callback)
	local t = {}
	
	local function _(Key)
		-- upvalues: t (copy), Callback (copy)
		if t[Key] == nil then
			t[Key] = true
			Callback(`RobloxAppHost has no identity engine yet: {Key} did nothing`)
		end
	end
	
	return {
		setLocalPlayer = function()
			-- upvalues: t (copy), Callback (copy)
			if t.setLocalPlayer == nil then
				t.setLocalPlayer = true
				Callback("RobloxAppHost has no identity engine yet: setLocalPlayer did nothing")
			end
		end,
		writeCachedUser = function()
			-- upvalues: t (copy), Callback (copy)
			if t.writeCachedUser == nil then
				t.writeCachedUser = true
				Callback("RobloxAppHost has no identity engine yet: writeCachedUser did nothing")
			end
		end,
		writeAccountBlob = function()
			-- upvalues: t (copy), Callback (copy)
			if t.writeAccountBlob == nil then
				t.writeAccountBlob = true
				Callback("RobloxAppHost has no identity engine yet: writeAccountBlob did nothing")
			end
		end,
		writeSwitchStatus = function()
			-- upvalues: t (copy), Callback (copy)
			if t.writeSwitchStatus == nil then
				t.writeSwitchStatus = true
				Callback("RobloxAppHost has no identity engine yet: writeSwitchStatus did nothing")
			end
		end,
		initializeUserLayers = function()
			-- upvalues: t (copy), Callback (copy)
			if t.initializeUserLayers == nil then
				t.initializeUserLayers = true
				Callback("RobloxAppHost has no identity engine yet: initializeUserLayers did nothing")
			end
		end,
		clearUserLayers = function()
			-- upvalues: t (copy), Callback (copy)
			if t.clearUserLayers == nil then
				t.clearUserLayers = true
				Callback("RobloxAppHost has no identity engine yet: clearUserLayers did nothing")
			end
		end,
		flush = function()
			-- upvalues: t (copy), Callback (copy)
			if t.flush == nil then
				t.flush = true
				Callback("RobloxAppHost has no identity engine yet: flush did nothing")
			end
		end,
		notify = function()
			-- upvalues: t (copy), Callback (copy)
			if t.notify == nil then
				t.notify = true
				Callback("RobloxAppHost has no identity engine yet: notify did nothing")
			end
		end,
		hasSavedAccounts = function(): boolean
			return false
		end,
		takeSwitch = function(): boolean
			return false
		end,
		writeSwitchStartupQueryParameters = function()
			-- upvalues: t (copy), Callback (copy)
			if t.writeSwitchStartupQueryParameters == nil then
				t.writeSwitchStartupQueryParameters = true
				Callback("RobloxAppHost has no identity engine yet: writeSwitchStartupQueryParameters did nothing")
			end
		end,
		canRelaunch = function(): boolean
			return false
		end,
		log = Callback
	}
end