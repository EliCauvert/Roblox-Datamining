local Parent = script:FindFirstAncestor("Components").Parent.Parent
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local SignalsModule = require(Parent.Signals)
local CreateVideoBlockingReportModule = require(Parent.SduiVideoPlayback.Analytics.createVideoBlockingReport)
local ExclusiveHoldModule = require(Parent.VideoAutoplay.exclusiveHold)
local ShouldAutoplayVideoModule = require(Parent.SduiVideoPlayback.DevicePlayback.shouldAutoplayVideo)

local function noCleanup() end

local Frozen = table.freeze({
	isHoldPlaying = nil,
	stop = function() end
})

local function createHold(p1, Callback, Callback1)
	-- upvalues: SignalsModule (copy), noCleanup (copy), ExclusiveHoldModule (copy)
	local Computed = SignalsModule.createComputed(function(p2): boolean
		-- upvalues: Callback (copy), Callback1 (copy)
		local CallbackResult = Callback(p2)
		
		return CallbackResult.assetUri ~= nil and (CallbackResult.isPlaybackWanted and not Callback1(p2))
	end)
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local Signal1, Signal2_1 = SignalsModule.createSignal(false)
	local Computed1 = SignalsModule.createComputed(function(p2): boolean
		-- upvalues: Computed (copy), Signal (copy), Callback (copy)
		return Computed(p2) and Signal(p2) ~= Callback(p2).assetUri
	end)
	local Computed2 = SignalsModule.createComputed(function(p2)
		-- upvalues: Computed1 (copy), Signal1 (copy)
		return Computed1(p2) and Signal1(p2)
	end)
	p1.whileAttached(function(p2)
		-- upvalues: Computed1 (copy), Signal2_1 (copy), noCleanup (upval), ExclusiveHoldModule (upval), Computed (copy), Signal2 (copy)
		p2.effect(function(p3)
			-- upvalues: Computed1 (upval), Signal2_1 (upval), noCleanup (upval), ExclusiveHoldModule (upval)
			if Computed1(p3) then
				local ExclusiveVideoPlayback = ExclusiveHoldModule.acquire("ExclusiveVideoPlayback", Signal2_1)
				
				return function()
					-- upvalues: ExclusiveVideoPlayback (copy), Signal2_1 (upval)
					ExclusiveVideoPlayback()
					Signal2_1(false)
				end
			else
				Signal2_1(false)
				
				return noCleanup
			end
		end)
		p2.effect(function(p3)
			-- upvalues: Computed (upval), Signal2 (upval), noCleanup (upval)
			if not Computed(p3) then
				Signal2(nil)
			end
			return noCleanup
		end)
		
		return noCleanup
	end)
	
	return {
		isHoldPlaying = Computed2,
		stop = function()
			-- upvalues: Signal2 (copy), Callback (copy)
			Signal2(Callback(false).assetUri)
		end
	}
end

return function(p1, Callback)
	-- upvalues: Frozen (copy), SignalsModule (copy), ShouldAutoplayVideoModule (copy), CreateVideoBlockingReportModule (copy), noCleanup (copy), HostFlagsModule (copy), createHold (copy)
	if p1.peekInputs().isPlaybackEnabledByClient == nil then
		local Signal, Signal2 = SignalsModule.createSignal(false)
		p1.whileAttached(function(p2)
			-- upvalues: p1 (copy), Callback (copy), Signal2 (copy), ShouldAutoplayVideoModule (upval), CreateVideoBlockingReportModule (upval), noCleanup (upval)
			p2.effect(function(p3)
				-- upvalues: p1 (upval), Callback (upval), Signal2 (upval), ShouldAutoplayVideoModule (upval), CreateVideoBlockingReportModule (upval), noCleanup (upval)
				local InputsResult = p1.inputs(p3)
				local LoadingImage = InputsResult.loadingImage
				
				if LoadingImage == nil or LoadingImage == "" or not Callback(p3).isPlaybackWanted then
					Signal2(false)
				else
					Signal2(not ShouldAutoplayVideoModule(CreateVideoBlockingReportModule(InputsResult.appPage or "", "")))
				end
				return noCleanup
			end)
			
			return noCleanup
		end)
		
		return if HostFlagsModule().FFlagPromptsVideoSheetSupport then createHold(p1, Callback, Signal) else Frozen
	else
		return Frozen
	end
end