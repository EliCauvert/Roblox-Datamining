local Parent = script:FindFirstAncestor("VideoAutoplay").Parent
local HostScopeModule = require(Parent.Host.HostScope)
local SignalsModule = require(Parent.Signals)
local CreateVideoPlaybackCoordinatorModule = require(script.Parent.createVideoPlaybackCoordinator)
local VideoPlaybackExclusiveHolds = HostScopeModule.declare("VideoPlayback.exclusiveHolds", function()
	-- upvalues: SignalsModule (copy), CreateVideoPlaybackCoordinatorModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(false)
	
	return {
		nextHolderId = 0,
		holders = {},
		coordinator = CreateVideoPlaybackCoordinatorModule(),
		isHeld = Signal,
		setIsHeld = Signal2
	}
end)

return table.freeze({
	acquire = function(p1, Callback: (any) -> ())
		-- upvalues: VideoPlaybackExclusiveHolds (copy)
		local GetResult = VideoPlaybackExclusiveHolds.get()
		local Holders = GetResult.holders
		local Coordinator = GetResult.coordinator
		local Holder = Holders[#Holders]
		
		if Holder ~= nil and Holder.isActive then
			Holder.isActive = false
			Coordinator:cancelPlayback(Holder.key, "overlayTakeover")
			Holder.onActiveChanged(false)
		end
		GetResult.nextHolderId += 1
		local config = {
			isActive = true,
			key = `{p1}_{GetResult.nextHolderId}`,
			onActiveChanged = Callback
		}
		table.insert(Holders, config)
		
		if #Holders == 1 then
			GetResult.setIsHeld(true)
		end
		Coordinator:requestPlayback(config.key, false, 0)
		Callback(true)
		local Flag = false
		
		return function()
			-- upvalues: Flag (ref), Holders (copy), config (copy), Coordinator (copy), GetResult (copy)
			if Flag then return end
			Flag = true
			local FoundIndex: number? = table.find(Holders, config)
			
			if FoundIndex == nil then return end
			local IsFoundIndexMatch = FoundIndex == #Holders
			table.remove(Holders, FoundIndex)
			
			if config.isActive then
				config.isActive = false
				Coordinator:cancelPlayback(config.key, "unmounted")
			end
			if not IsFoundIndexMatch then return end
			local Holder = Holders[#Holders]
			
			if Holder == nil then
				GetResult.setIsHeld(false)
				
				return
			else
				Holder.isActive = true
				Coordinator:requestPlayback(Holder.key, false, 0)
				Holder.onActiveChanged(true)
			end
		end
	end,
	isHeld = function(p1)
		-- upvalues: VideoPlaybackExclusiveHolds (copy)
		return VideoPlaybackExclusiveHolds.get().isHeld(p1)
	end
})