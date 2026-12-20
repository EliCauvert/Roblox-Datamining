local JestGlobalsModule = require(script:FindFirstAncestor("SduiVideoPlayback").Parent.Dev.JestGlobals)
local GetVideoEditsModule = require(script.Parent.getVideoEdits)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
ItFunction("treats nil, empty and zero fields as no edits", function()
	-- upvalues: GetVideoEditsModule (copy), ExpectFunction (copy)
	local VideoEdits, VideoEdits2 = GetVideoEditsModule.getVideoEdits({ trimStartTime = 0, trimEndTime = 0, musicAssetId = "" })
	ExpectFunction(VideoEdits).toBe(nil)
	ExpectFunction(VideoEdits2).toBe(true)
end)
ItFunction("reads a valid trim and music", function()
	-- upvalues: GetVideoEditsModule (copy), ExpectFunction (copy)
	local VideoEdits, VideoEdits2 = GetVideoEditsModule.getVideoEdits({
		trimStartTime = 1,
		trimEndTime = 4,
		musicAssetId = "123",
		musicStartTime = 2
	})
	ExpectFunction(VideoEdits2).toBe(true)
	ExpectFunction(VideoEdits).toEqual({
		trim = { startTime = 1, endTime = 4 },
		music = { assetId = "123", startTime = 2 }
	})
end)
ItFunction("rejects a trim that ends before it starts and a non-numeric music id", function()
	-- upvalues: GetVideoEditsModule (copy), ExpectFunction (copy)
	local _, VideoEdits2 = GetVideoEditsModule.getVideoEdits({ trimStartTime = 4, trimEndTime = 1 })
	ExpectFunction(VideoEdits2).toBe(false)
	local _, VideoEdits2_1 = GetVideoEditsModule.getVideoEdits({ musicAssetId = "abc" })
	ExpectFunction(VideoEdits2_1).toBe(false)
end)
ItFunction("clamps the playback range to the clip", function()
	-- upvalues: GetVideoEditsModule (copy), ExpectFunction (copy)
	local PlaybackRange, PlaybackRange2 = GetVideoEditsModule.getPlaybackRange(3, { startTime = 1, endTime = 9 })
	ExpectFunction(PlaybackRange).toBe(1)
	ExpectFunction(PlaybackRange2).toBe(3)
end)