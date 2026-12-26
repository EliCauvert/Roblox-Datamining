-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local CreateSignalFunction = require(script:FindFirstAncestor("SocialCarousel").Parent.Signals).createSignal

return function()
	-- upvalues: CreateSignalFunction (copy)
	local Signal, Signal2 = CreateSignalFunction({})
	local Signal1, Signal2_1 = CreateSignalFunction(0)
	local Data = nil
	local v1 = nil
	local Flag = false
	local Count = 0
	
	return {
		getLoopsRemaining = Signal,
		getHomeFocusVersion = Signal1,
		notifyHomeFocused = function()
			-- upvalues: Signal2_1 (copy), Signal1 (copy)
			Signal2_1(Signal1(false) + 1)
		end,
		reset = function()
			-- upvalues: Signal2 (copy), Data (ref), Flag (ref), v1 (ref)
			Signal2({})
			Data = nil
			Flag = false
			v1 = nil
		end,
		setCurrentScroll = function(TileId, Offset)
			-- upvalues: Data (ref), Flag (ref), v1 (ref)
			Data = { tileId = TileId, offset = Offset }
			
			if Flag then
				v1 = Data
			end
		end,
		getCurrentScroll = function()
			-- upvalues: Data (ref)
			return Data
		end,
		clearCurrentScroll = function(TileId)
			-- upvalues: Data (ref), v1 (ref)
			if Data ~= nil and Data.tileId == TileId then
				Data = nil
			end
			if v1 ~= nil and v1.tileId == TileId then
				v1 = nil
			end
		end,
		holdCurrentScroll = function()
			-- upvalues: Flag (ref), Data (ref), v1 (ref)
			Flag = true
			
			if Data ~= nil then
				v1 = Data
			end
		end,
		getHeldScroll = function()
			-- upvalues: v1 (ref)
			return v1
		end,
		discardHeldScroll = function()
			-- upvalues: Flag (ref), v1 (ref)
			Flag = false
			v1 = nil
		end,
		isScrollHeld = function()
			-- upvalues: Flag (ref)
			return Flag
		end,
		beginMount = function(): number
			-- upvalues: Count (ref)
			Count += 1
			
			return Count
		end,
		isCurrentMount = function(Count1): boolean
			-- upvalues: Count (ref)
			return Count == Count1
		end
	}
end