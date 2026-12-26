-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local BuilderIconsModule = require(script:FindFirstAncestor("MomentsCreation").Parent.BuilderIcons)
local Module = {
	CROPS = { "9:16", "4:5", "1:1", "16:9" },
	MODES = {
		{
			id = "original",
			icon = BuilderIconsModule.Icon.VideoCamera
		},
		{
			id = "follow",
			icon = BuilderIconsModule.Icon.PersonWalking
		},
		{ id = "front", icon = BuilderIconsModule.Icon.FrameFace },
		{
			id = "above",
			icon = BuilderIconsModule.Icon.ArrowDownToLine
		},
		{
			id = "orbit",
			icon = BuilderIconsModule.Icon.ArrowSpinClockwise
		},
		{
			id = "drone",
			icon = BuilderIconsModule.Icon.ArrowUpFromLine
		},
		{
			id = "action",
			icon = BuilderIconsModule.Icon.RectanglePlayStacked
		}
	},
	DEFAULT_DISTANCE = 0.7
}
Module.DEFAULT_DRAFT = table.freeze({
	crop = "9:16",
	mode = "follow",
	reverse = false,
	distance = Module.DEFAULT_DISTANCE
})
Module.ACTION_SHOT_MIN_SECONDS = 2

function Module.hasAdjustments(p1): boolean
	return p1 ~= "original" and p1 ~= "action"
end

function Module.isReversible(p1): boolean
	return p1 == "orbit" or p1 == "drone"
end

function Module.isModeEnabled(p1, p2): boolean
	-- upvalues: Module (copy)
	return p1 ~= "action" or p2 == nil or Module.ACTION_SHOT_MIN_SECONDS <= p2
end

function Module.withMode(p1, Mode)
	return {
		reverse = false,
		crop = p1.crop,
		mode = Mode,
		distance = p1.distance
	}
end

function Module.withReset(p1)
	-- upvalues: Module (copy)
	return {
		crop = p1.crop,
		mode = p1.mode,
		distance = Module.DEFAULT_DISTANCE,
		reverse = p1.reverse
	}
end

function Module.isAdjusted(p1): boolean
	-- upvalues: Module (copy)
	return p1.distance ~= Module.DEFAULT_DISTANCE
end

function Module.framesTheSame(p1, p2): boolean
	-- upvalues: Module (copy)
	local p3 = p1 or Module.DEFAULT_DRAFT
	local p4 = p2 or Module.DEFAULT_DRAFT
	
	return p3.crop == p4.crop and (p3.mode == p4.mode and p3.distance == p4.distance) and p3.reverse == p4.reverse
end

return Module