-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local VideoUtils = script:FindFirstAncestor("VideoUtils")
local Parent = VideoUtils.Parent
local ViewportVideoAutoplayModeModule = require(VideoUtils.ViewportVideoAutoplayMode)
local VideoPlaybackCoordinatorModule = require(VideoUtils.VideoPlaybackCoordinator)
local VideoPlaybackDetectionMethodModule = require(VideoUtils.VideoPlaybackDetectionMethod)
local ViewportVideoAutoplayControllerModule = require(VideoUtils.ViewportVideoAutoplayController)
local FFlagLuaAppVideoAutoplayFeedElection = require(Parent.SharedFlags).FFlagLuaAppVideoAutoplayFeedElection
local FFlagLuaAppOneByTwoHoverIdleAutoplay = require(Parent.SharedFlags).FFlagLuaAppOneByTwoHoverIdleAutoplay
local FFlagLuaAppSduiSearchResultsVideoPreview = require(Parent.SharedFlags).FFlagLuaAppSduiSearchResultsVideoPreview
local Module = {}
Module.__index = Module

function Module.new(NewResult, p1, AutoplayAllCandidates, p2)
	-- upvalues: VideoPlaybackCoordinatorModule (copy), FFlagLuaAppOneByTwoHoverIdleAutoplay (copy), VideoPlaybackDetectionMethodModule (copy), ViewportVideoAutoplayModeModule (copy), ViewportVideoAutoplayControllerModule (copy), FFlagLuaAppVideoAutoplayFeedElection (copy), FFlagLuaAppSduiSearchResultsVideoPreview (copy), Module (copy)
	local NewVideoPlaybackCoordinator = VideoPlaybackCoordinatorModule.new()
	local AutoplayAllCandidates1 = nil
	
	if FFlagLuaAppOneByTwoHoverIdleAutoplay then
		if AutoplayAllCandidates == VideoPlaybackDetectionMethodModule.Viewport then
			AutoplayAllCandidates1 = ViewportVideoAutoplayModeModule.AutoplayAllCandidates
		elseif AutoplayAllCandidates == VideoPlaybackDetectionMethodModule.Hover then
			AutoplayAllCandidates1 = ViewportVideoAutoplayModeModule.UserIntentWithSelectiveAutoplay
		end
	end
	local NewViewportVideoAutoplayController = if FFlagLuaAppOneByTwoHoverIdleAutoplay and AutoplayAllCandidates1 ~= nil then ViewportVideoAutoplayControllerModule.new(NewVideoPlaybackCoordinator, if FFlagLuaAppVideoAutoplayFeedElection then p1 else nil, AutoplayAllCandidates1, if FFlagLuaAppSduiSearchResultsVideoPreview then p2 else nil) else nil
	
	if NewResult then
		NewViewportVideoAutoplayController = ViewportVideoAutoplayControllerModule.new(NewVideoPlaybackCoordinator, if FFlagLuaAppVideoAutoplayFeedElection then p1 else nil, nil, if FFlagLuaAppSduiSearchResultsVideoPreview then p2 else nil)
	end
	local Data = {
		videoPlaybackCoordinator = NewVideoPlaybackCoordinator,
		viewportVideoAutoplayController = NewViewportVideoAutoplayController
	}
	setmetatable(Data, Module)
	
	return Data
end

return Module