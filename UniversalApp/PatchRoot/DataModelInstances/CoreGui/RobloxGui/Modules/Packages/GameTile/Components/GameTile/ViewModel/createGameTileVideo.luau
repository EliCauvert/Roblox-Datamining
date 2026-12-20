local Parent = script:FindFirstAncestor("Components").Parent.Parent
local CreateTileVideoDetectorModule = require(Parent.VideoAutoplay.createTileVideoDetector)
local SignalsModule = require(Parent.Signals)
local IsVideoEligibleForPlayabilityModule = require(script.Parent.isVideoEligibleForPlayability)

local function isNotPlaying(): boolean
	return false
end

local function doNothing() end

local function videoNodeEquals(p1, p2): boolean
	return p1.hasVideo == p2.hasVideo and p1.playback == p2.playback and p1.universeId == p2.universeId
end

local config = {
	name = "GameTileVideo",
	viewModel = function(p1)
		-- upvalues: isNotPlaying (copy), doNothing (copy), SignalsModule (copy), videoNodeEquals (copy), Parent (copy), CreateTileVideoDetectorModule (copy), IsVideoEligibleForPlayabilityModule (copy)
		local PeekInputsResult = p1.peekInputs()
		local Context = PeekInputsResult.context
		local TileState = PeekInputsResult.tileState
		local Video = Context.peekInputs().video
		
		if Video == nil then
			return table.freeze({ isPlaying = isNotPlaying, onVideoCompleted = doNothing })
		else
			local Computed = SignalsModule.createComputed(function(p2)
				-- upvalues: Context (copy), PeekInputsResult (copy)
				local InputsResult = Context.inputs(p2)
				local Video = InputsResult.video
				
				return {
					hasVideo = Video ~= nil and PeekInputsResult.hasVideo(p2),
					playback = if Video then Video.playback else nil,
					universeId = InputsResult.universeId or ""
				}
			end, videoNodeEquals)
			
			local function _(p2)
				-- upvalues: Parent (upval), Computed (copy)
				return require(Parent.Games.Generated.DataStores.PlayabilityDataStore).get().get(Computed(p2).universeId)
			end
			
			local function createForwarding()
				-- upvalues: Context (copy), Video (copy)
				local function _()
					-- upvalues: Context (upval), Video (upval)
					local Video1 = Context.peekInputs().video
					
					return if Video1 == nil or Video1.analytics == nil then Video.analytics else Video1.analytics
				end
				
				return {
					reportVideoPlay = function(p2, p3)
						-- upvalues: Context (upval), Video (upval)
						local Video1 = Context.peekInputs().video;
						(if Video1 == nil or Video1.analytics == nil then Video.analytics else Video1.analytics).reportVideoPlay(p2, p3)
					end,
					reportVideoLoad = function(p2, p3, p4, p5)
						-- upvalues: Context (upval), Video (upval)
						local Video1 = Context.peekInputs().video;
						(if Video1 == nil or Video1.analytics == nil then Video.analytics else Video1.analytics).reportVideoLoad(p2, p3, p4, p5)
					end,
					reportVideoLoop = function(p2, p3)
						-- upvalues: Context (upval), Video (upval)
						local Video1 = Context.peekInputs().video
						local ReportVideoLoopFunction: (any, any) -> () = (if Video1 == nil or Video1.analytics == nil then Video.analytics else Video1.analytics).reportVideoLoop
						
						if ReportVideoLoopFunction ~= nil then
							ReportVideoLoopFunction(p2, p3)
						end
					end,
					reportVideoMute = function(p2, p3, p4)
						-- upvalues: Context (upval), Video (upval)
						local Video1 = Context.peekInputs().video
						local ReportVideoMuteFunction: (any, any, any) -> () = (if Video1 == nil or Video1.analytics == nil then Video.analytics else Video1.analytics).reportVideoMute
						
						if ReportVideoMuteFunction ~= nil then
							ReportVideoMuteFunction(p2, p3, p4)
						end
					end,
					reportVideoEnd = function(ItemIndex, p2, p3, p4, p5)
						-- upvalues: Context (upval), Video (upval)
						local Video1 = Context.peekInputs().video;
						(if Video1 == nil or Video1.analytics == nil then Video.analytics else Video1.analytics).reportVideoEnd(ItemIndex, p2, p3, p4, p5)
					end
				}
			end
			
			local Forwarding = if Video.analytics == nil then nil else createForwarding()
			
			return table.freeze({
				isPlaying = CreateTileVideoDetectorModule(p1, {
					videoKey = Video.videoKey,
					itemIndex = Video.itemIndex,
					playback = function(p2)
						-- upvalues: Computed (copy)
						return Computed(p2).playback
					end,
					frame = TileState.guiObject,
					hasVideo = function(p2)
						-- upvalues: Computed (copy)
						return Computed(p2).hasVideo
					end,
					isHovered = TileState.isMouseOver,
					isSelected = TileState.isSelected,
					isPlayable = function(p2)
						-- upvalues: Parent (upval), Computed (copy), IsVideoEligibleForPlayabilityModule (upval)
						local GetResult = require(Parent.Games.Generated.DataStores.PlayabilityDataStore).get().get(Computed(p2).universeId)
						
						return IsVideoEligibleForPlayabilityModule(GetResult.status(p2) == "Ready", GetResult.data(p2))
					end,
					canDevicePlay = Video.canDevicePlay,
					onPlaybackCandidate = function()
						-- upvalues: Parent (upval), Context (copy)
						require(Parent.Games.Generated.DataStores.PlayabilityDataStore).get().getAndFetch(Context.peekInputs().universeId)
					end,
					onVideoIneligible = function()
						-- upvalues: Forwarding (copy), Parent (upval), Computed (copy), Video (copy)
						if Forwarding ~= nil and require(Parent.Games.Generated.DataStores.PlayabilityDataStore).get().get(Computed(false).universeId).status(false) == "Ready" then
							Forwarding.reportVideoEnd(Video.itemIndex, "playabilityCheckFailed", nil, -1, nil)
						end
					end,
					analytics = Forwarding,
					dwellSec = Video.dwellSec,
					isUserIntentCandidate = Video.isUserIntentCandidate
				}).isPlaying,
				onVideoCompleted = function()
					-- upvalues: Computed (copy), TileState (copy)
					local Playback = Computed(false).playback
					local ViewportVideoAutoplayController = if Playback then Playback.viewportVideoAutoplayController else nil
					local GuiObjectResult = TileState.guiObject(false)
					
					if ViewportVideoAutoplayController ~= nil and GuiObjectResult ~= nil then
						ViewportVideoAutoplayController:onVideoCompleted(GuiObjectResult)
					end
				end
			})
		end
	end
}

return function(Context, TileState, HasVideo)
	-- upvalues: config (copy)
	local Config = nil
	local OptionalChild = Context.createOptionalChild(config, function(p1)
		-- upvalues: Context (copy), Config (ref), TileState (copy), HasVideo (copy)
		if Context.inputs(p1).video == nil then
			return nil
		end
		if Config == nil then
			Config = {
				context = Context,
				tileState = TileState,
				hasVideo = HasVideo
			}
		end
		return Config
	end)
	
	return table.freeze({
		isPlaying = function(p1)
			-- upvalues: OptionalChild (copy)
			local OptionalChildResult = OptionalChild(p1)
			
			return OptionalChildResult ~= nil and OptionalChildResult.isPlaying(p1)
		end,
		onVideoCompleted = function()
			-- upvalues: OptionalChild (copy)
			local OptionalChildResult = OptionalChild(false)
			
			if OptionalChildResult ~= nil then
				OptionalChildResult.onVideoCompleted()
			end
		end
	})
end