local BuilderIconsModule = require(script:FindFirstAncestor("MomentsCreation").Parent.BuilderIcons)
local ReframeModesModule = {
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
ReframeModesModule.DEFAULT_DRAFT = table.freeze({
	crop = "9:16",
	mode = "follow",
	reverse = false,
	distance = ReframeModesModule.DEFAULT_DISTANCE
})
ReframeModesModule.ACTION_SHOT_MIN_SECONDS = 2

function ReframeModesModule.hasAdjustments(p1): boolean
	return p1 ~= "original" and p1 ~= "action"
end

function ReframeModesModule.isReversible(p1): boolean
	return p1 == "orbit" or p1 == "drone"
end

function ReframeModesModule.isModeEnabled(p1, p2): boolean
	-- upvalues: ReframeModesModule (copy)
	return p1 ~= "action" or p2 == nil or ReframeModesModule.ACTION_SHOT_MIN_SECONDS <= p2
end

function ReframeModesModule.withMode(p1, Mode)
	return {
		reverse = false,
		crop = p1.crop,
		mode = Mode,
		distance = p1.distance
	}
end

function ReframeModesModule.withReset(p1)
	-- upvalues: ReframeModesModule (copy)
	return {
		crop = p1.crop,
		mode = p1.mode,
		distance = ReframeModesModule.DEFAULT_DISTANCE,
		reverse = p1.reverse
	}
end

function ReframeModesModule.isAdjusted(p1): boolean
	-- upvalues: ReframeModesModule (copy)
	return p1.distance ~= ReframeModesModule.DEFAULT_DISTANCE
end

function ReframeModesModule.framesTheSame(p1, p2): boolean
	-- upvalues: ReframeModesModule (copy)
	local P8 = p1 or ReframeModesModule.DEFAULT_DRAFT
	local P9 = p2 or ReframeModesModule.DEFAULT_DRAFT
	
	return P8.crop == P9.crop and (P8.mode == P9.mode and P8.distance == P9.distance) and P8.reverse == P9.reverse
end

return ReframeModesModule