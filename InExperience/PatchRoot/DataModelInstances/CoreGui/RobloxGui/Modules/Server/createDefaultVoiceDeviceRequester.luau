-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

return function(p1)
	local T = {}
	local T1 = {}
	
	local function tryCreateDevice(Key)
		-- upvalues: p1 (copy)
		local Success, Result = pcall(p1.isVoiceEnabledAsync, Key)
		
		if not Success then
			p1.log("Error getting voice enabled status for", Key.Name, ": \"", Result, "\"")
			
			return
		end
		p1.log("Voice enabled for", Key.Name, ":", Result)
		
		if Result and p1.isPlayerInGame(Key) then
			xpcall(p1.createDevice, function(Err)
				-- upvalues: p1 (upval), Key (copy)
				p1.log("Error creating voice device for", Key.Name, ": \"", Err, "\"")
			end, Key)
		end
	end
	
	return function(Key)
		-- upvalues: T (copy), T1 (copy), p1 (copy), tryCreateDevice (copy)
		if T[Key] then
			T1[Key] = true
			
			return
		end
		if p1.playerHasDevice(Key) then
			p1.log("Skipping voice device for", Key.Name, "that already has one")
			
			return
		end
		T[Key] = true
		repeat
			T1[Key] = nil
			tryCreateDevice(Key)
		until not T1[Key] or (p1.playerHasDevice(Key) or not p1.isPlayerInGame(Key))
		T[Key] = nil
		T1[Key] = nil
	end
end