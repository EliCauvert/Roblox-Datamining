-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.4ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local AppCompositionModule = require(Parent.AppComposition)
local FoundationModule = require(Parent.Foundation)
local MotionModule = require(Parent.Motion)
local ReactModule = require(Parent.React)
local _ = require(script.Parent.AnimatedChipGroupView)
local FFlagBuildFTUXChipFullBleedModule = require(BuildExperience.Flags.FFlagBuildFTUXChipFullBleed)
local FFlagBuildFTUXChipInfiniteScrollModule = require(BuildExperience.Flags.FFlagBuildFTUXChipInfiniteScroll)
local FFlagBuildExperienceKeepFTUXChipSkeletonUntilLoadedModule = require(BuildExperience.Flags.FFlagBuildExperienceKeepFTUXChipSkeletonUntilLoaded)
local UsePreferencesFunction = FoundationModule.Hooks.usePreferences
local UseTokensFunction = FoundationModule.Hooks.useTokens

return function(p1)
	-- upvalues: UsePreferencesFunction (copy), UseTokensFunction (copy), FFlagBuildFTUXChipFullBleedModule (copy), AppCompositionModule (copy), FFlagBuildFTUXChipInfiniteScrollModule (copy), FFlagBuildExperienceKeepFTUXChipSkeletonUntilLoadedModule (copy), ReactModule (copy), MotionModule (copy)
	local ReducedMotion = UsePreferencesFunction().reducedMotion
	local UseTokensResult = UseTokensFunction()
	local Margin = if FFlagBuildFTUXChipFullBleedModule then AppCompositionModule.useCompositionLayout().margin else nil
	local CountChips = #p1.chips
	local SkeletonCount = p1.skeletonCount
	
	if FFlagBuildFTUXChipInfiniteScrollModule and FFlagBuildExperienceKeepFTUXChipSkeletonUntilLoadedModule then
		local UseStateResult, UseStateResult2 = ReactModule.useState(0)
		SkeletonCount = math.max(p1.skeletonCount, UseStateResult)
		ReactModule.useEffect(function()
			-- upvalues: p1 (copy), CountChips (copy), UseStateResult (copy), UseStateResult2 (copy)
			local A: number = if p1.skeletonCount == 1 and CountChips > 0 then 1 else 0
			
			if UseStateResult ~= A then
				UseStateResult2(A)
			end
		end, { p1.skeletonCount, CountChips, UseStateResult })
	end
	local NewCountChips: number = if p1.animateChips and CountChips > 0 then (CountChips - 1) * 0.15 + 0.25 else 0
	local UseMotionResult, UseMotionResult2 = MotionModule.useMotion({ seconds = if ReducedMotion then NewCountChips else 0 })
	local Current = ReactModule.useRef({ count = 0, duration = 0, startTimes = {} }).current
	
	if CountChips < Current.count then
		Current.count = 0
		Current.startTimes = {}
		Current.duration = 0
	end
	if p1.animateChips then
		local Value = if ReducedMotion and Current.duration == 0 then 0 else UseMotionResult.seconds:getValue()
		for i = Current.count + 1, CountChips do
			local StartTime: number = Current.startTimes[i - 1]
			Current.startTimes[i] = if StartTime == nil then Value else math.max(Value, StartTime + 0.15)
		end
		if Current.count < CountChips then
			Current.duration = Current.startTimes[CountChips] + 0.25
		end
	end
	Current.count = CountChips
	local Duration = if p1.animateChips then Current.duration else 0
	ReactModule.useEffect(function()
		-- upvalues: Duration (copy), UseMotionResult (copy), UseMotionResult2 (copy), MotionModule (upval), ReducedMotion (copy)
		local Largest = math.max(0, Duration - UseMotionResult.seconds:getValue())
		UseMotionResult2(MotionModule.createState({ seconds = Duration }, {
			default = MotionModule.transition({
				duration = if ReducedMotion then 0 else Largest,
				easingStyle = Enum.EasingStyle.Linear
			})
		}))
	end, {
		UseMotionResult2,
		Duration,
		ReducedMotion,
		UseMotionResult.seconds
	})
	local ChipAnimationStates = {}
	
	for Chip in p1.chips do
		local StartTime = Current.startTimes[Chip] or 0
		ChipAnimationStates[Chip] = {
			hasStarted = UseMotionResult.seconds:map(function(p2): boolean
				-- upvalues: p1 (copy), StartTime (copy)
				return not p1.animateChips or StartTime <= p2
			end),
			groupTransparency = UseMotionResult.seconds:map(function(p2): number
				-- upvalues: p1 (copy), StartTime (copy)
				return if p1.animateChips then 1 - math.clamp((p2 - StartTime) / 0.25, 0, 1) else 0
			end)
		}
	end
	return {
		chips = p1.chips,
		chipGroupRef = p1.chipGroupRef,
		chipAnimationStates = ChipAnimationStates,
		skeletonCount = SkeletonCount,
		tokens = UseTokensResult,
		edgeMargin = Margin
	}
end