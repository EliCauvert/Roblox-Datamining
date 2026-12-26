-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local _ = require(script.Parent.Types)

local function seconds(AXAutoplayAnimationLengthPollMs: number): number --[[ Line: 8 | Recovered 13 calls inlined by the compiler ]]
	return math.max(AXAutoplayAnimationLengthPollMs, 0) / 1000
end

local function fraction(AXAutoplayAnimationFramingPaddingPercent: number): number --[[ Line: 12 | Recovered 3 calls inlined by the compiler ]]
	return math.max(AXAutoplayAnimationFramingPaddingPercent, 0) / 100
end

return {
	warmUpSeconds = seconds(game:DefineFastInt("AXAutoplayWarmUpMs", 300)),
	crossfadeSeconds = seconds(game:DefineFastInt("AXAutoplayCrossfadeMs", 350)),
	trackBlendSeconds = seconds(game:DefineFastInt("AXAutoplayTrackBlendMs", 100)),
	minLoopedPlaySeconds = seconds(game:DefineFastInt("AXAutoplayMinLoopedPlayMs", 2000)),
	unknownLengthPlaySeconds = seconds(game:DefineFastInt("AXAutoplayUnknownLengthPlayMs", 2000)),
	animationLengthTimeoutSeconds = seconds(game:DefineFastInt("AXAutoplayAnimationLengthTimeoutMs", 3000)),
	animationLengthPollSeconds = math.max(seconds(game:DefineFastInt("AXAutoplayAnimationLengthPollMs", 50)), 0.01),
	requestedAnimationTimeoutSeconds = seconds(game:DefineFastInt("AXAutoplayRequestedAnimationTimeoutMs", 5000)),
	failedTileSkipSeconds = seconds(game:DefineFastInt("AXAutoplayFailedTileSkipMs", 0)),
	spinPeriodSeconds = math.max(seconds(game:DefineFastInt("AXAutoplaySpinPeriodMs", 5000)), 0.1),
	cameraFieldOfView = math.clamp(game:DefineFastInt("AXAutoplayCameraFieldOfView", 30), 1, 120),
	cameraPitch = math.rad((game:DefineFastInt("AXAutoplayCameraPitchDegrees", 5))),
	cameraYaw = math.rad((game:DefineFastInt("AXAutoplayCameraYawDegrees", 0))),
	spinFramingPadding = fraction(game:DefineFastInt("AXAutoplaySpinFramingPaddingPercent", 105)),
	animationFramingPadding = fraction(game:DefineFastInt("AXAutoplayAnimationFramingPaddingPercent", 125)),
	rowRefreshSeconds = seconds(game:DefineFastInt("AXAutoplayRowRefreshMs", 100)),
	carouselMinVisibleFraction = fraction(game:DefineFastInt("AXAutoplayCarouselMinVisiblePercent", 50)),
	rowAdvanceDelaySeconds = seconds(game:DefineFastInt("AXAutoplayRowAdvanceDelayMs", 0)),
	startDelaySeconds = seconds(game:DefineFastInt("AXAutoplayStartDelayMs", 250)),
	telemetrySampleRate = math.clamp(game:DefineFastInt("AXAutoplayTelemetrySampleRate", 0), 0, 1000)
}