-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.2ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local SharedFlagsModule = require(Parent.SharedFlags)
local SignalsModule = require(Parent.Signals)
local FFlagMomentsCreationEntryOutcomeModule = require(Moments.Flags.FFlagMomentsCreationEntryOutcome)
local FFlagMomentsCreationGalleryExitAnalytics = require(Parent.MomentsCommon).Flags.FFlagMomentsCreationGalleryExitAnalytics
local FFlagMyStatsMediaSelector = SharedFlagsModule.FFlagMyStatsMediaSelector

local function isCaptureEligible(Sound: Sound): boolean --[[ Line: 52 | Recovered 1 call inlined by the compiler ]]
	return not (Sound.CaptureType == Enum.CaptureType.Video and Sound.TimeLength ~= nil and Sound.TimeLength < 1)
end

return function(p1, Callback, p2)
	-- upvalues: SignalsModule (copy), FFlagMomentsCreationGalleryExitAnalytics (copy), FFlagMyStatsMediaSelector (copy), FFlagMomentsCreationEntryOutcomeModule (copy), isCaptureEligible (copy)
	local p3 = p1 or game:GetService("CaptureService")
	local p4 = p2 or {}
	local Signal, Signal2 = SignalsModule.createSignal({})
	local Signal1, Signal2_1 = SignalsModule.createSignal(false)
	local Callback2 = nil
	local Callback1 = nil
	
	if FFlagMomentsCreationGalleryExitAnalytics then
		Callback2, Callback1 = SignalsModule.createSignal(0)
	end
	local Pages = nil
	
	local function appendCurrentPage()
		-- upvalues: Signal (copy), Pages (ref), Signal2 (copy), FFlagMomentsCreationGalleryExitAnalytics (upval), Callback2 (ref), Callback1 (ref), Signal2_1 (copy), isCaptureEligible (upval)
		local Copy = table.clone(Signal(false))
		
		for _, Value in Pages:GetCurrentPage() do
			if isCaptureEligible(Value) then
				table.insert(Copy, Value)
			end
		end
		Signal2(Copy)
		
		if FFlagMomentsCreationGalleryExitAnalytics and Callback2 ~= nil and Callback1 ~= nil then
			Callback1(Callback2(false) + #Pages:GetCurrentPage())
		end
		Signal2_1(Pages.IsFinished == true)
	end
	
	local function fetchInitial()
		-- upvalues: p3 (copy), FFlagMyStatsMediaSelector (upval), p4 (copy), Pages (ref), Signal2_1 (copy), Callback (copy), FFlagMomentsCreationEntryOutcomeModule (upval), appendCurrentPage (copy), Signal (copy), FFlagMomentsCreationGalleryExitAnalytics (upval), Callback2 (ref)
		task.spawn(function()
			-- upvalues: p3 (upval), FFlagMyStatsMediaSelector (upval), p4 (upval), Pages (upval), Signal2_1 (upval), Callback (upval), FFlagMomentsCreationEntryOutcomeModule (upval), appendCurrentPage (upval), Signal (upval), FFlagMomentsCreationGalleryExitAnalytics (upval), Callback2 (upval)
			local Success, Result = pcall(function()
				-- upvalues: p3 (upval), FFlagMyStatsMediaSelector (upval), p4 (upval), Pages (upval)
				local CapturesFromGalleryAsync, CapturesFromGalleryAsync2 = p3:ReadCapturesFromGalleryAsync(if FFlagMyStatsMediaSelector then p4 else {}, true)
				Pages = CapturesFromGalleryAsync2
				
				return CapturesFromGalleryAsync
			end)
			
			if Success and Pages ~= nil and Result == Enum.ReadCapturesFromGalleryResult.Success then
				appendCurrentPage()
				
				if Callback ~= nil then
					Callback(Signal(false), true, nil, if FFlagMomentsCreationGalleryExitAnalytics and Callback2 ~= nil then Callback2(false) else nil)
				end
			else
				Pages = nil
				Signal2_1(true)
				
				if Callback ~= nil then
					Callback({}, false, if FFlagMomentsCreationEntryOutcomeModule then if Success and Result == Enum.ReadCapturesFromGalleryResult.NeedPermission then "permission_denied" else "read_error" else nil)
				end
			end
		end)
	end
	
	local function fetchMore()
		-- upvalues: Pages (ref), appendCurrentPage (copy)
		if Pages ~= nil and Pages.IsFinished ~= true then
			task.spawn(function()
				-- upvalues: Pages (upval), appendCurrentPage (upval)
				if pcall(function()
					-- upvalues: Pages (upval)
					Pages:AdvanceToNextPageAsync()
				end) then
					appendCurrentPage()
				end
			end)
		end
	end
	
	task.spawn(function()
		-- upvalues: p3 (copy), FFlagMyStatsMediaSelector (upval), p4 (copy), Pages (ref), Signal2_1 (copy), Callback (copy), FFlagMomentsCreationEntryOutcomeModule (upval), appendCurrentPage (copy), Signal (copy), FFlagMomentsCreationGalleryExitAnalytics (upval), Callback2 (ref)
		local Success, Result = pcall(function()
			-- upvalues: p3 (upval), FFlagMyStatsMediaSelector (upval), p4 (upval), Pages (upval)
			local CapturesFromGalleryAsync, CapturesFromGalleryAsync2 = p3:ReadCapturesFromGalleryAsync(if FFlagMyStatsMediaSelector then p4 else {}, true)
			Pages = CapturesFromGalleryAsync2
			
			return CapturesFromGalleryAsync
		end)
		
		if Success and Pages ~= nil and Result == Enum.ReadCapturesFromGalleryResult.Success then
			appendCurrentPage()
			
			if Callback ~= nil then
				Callback(Signal(false), true, nil, if FFlagMomentsCreationGalleryExitAnalytics and Callback2 ~= nil then Callback2(false) else nil)
			end
		else
			Pages = nil
			Signal2_1(true)
			
			if Callback ~= nil then
				Callback({}, false, if FFlagMomentsCreationEntryOutcomeModule then if Success and Result == Enum.ReadCapturesFromGalleryResult.NeedPermission then "permission_denied" else "read_error" else nil)
			end
		end
	end)
	
	return {
		getCaptures = Signal,
		getIsFinished = Signal1,
		getTotalCaptureCount = Callback2,
		fetchMore = fetchMore
	}
end