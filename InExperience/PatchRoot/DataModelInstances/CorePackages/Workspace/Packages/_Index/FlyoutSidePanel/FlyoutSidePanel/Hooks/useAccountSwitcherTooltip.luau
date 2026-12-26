-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.2ms ]]

local Parent = script:FindFirstAncestor("FlyoutSidePanel").Parent
local ReactModule = require(Parent.React)
local UseDrawerVisibleFunction = require(Parent.Drawer).Hooks.useDrawerVisible
local AppStorageJsonCacheUtils = require(Parent.AppCommonLib).Utils.AppStorageJsonCacheUtils
local AppStorageService = game:GetService("AppStorageService")
local HttpService = game:GetService("HttpService")
local FlyoutAccountSwitcherTooltipMaxShows = game:DefineFastInt("FlyoutAccountSwitcherTooltipMaxShows", 1)

local function readShowCount(UseMemoResult, p1, p2) --[[ Line: 16 | Recovered 1 call inlined by the compiler ]]
	local FlyoutSidePanelAccountSwitcherTooltipSeenCachedJsonForKey = UseMemoResult:getCachedJsonForKey("FlyoutSidePanelAccountSwitcherTooltipSeen", p1)
	
	if typeof(FlyoutSidePanelAccountSwitcherTooltipSeenCachedJsonForKey) == "number" then
		return FlyoutSidePanelAccountSwitcherTooltipSeenCachedJsonForKey
	else
		local Success, Result = pcall(function()
			-- upvalues: p2 (copy)
			return p2:GetItem("FlyoutSidePanelAccountSwitcherTooltipSeen")
		end)
		
		return if Success and Result == "" then 0 else nil
	end
end

local function writeShowCount(p1, UseMemoResult, FlyoutAccountSwitcherTooltipMaxShows) --[[ Line: 30 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: HttpService (copy)
	if pcall(function()
		-- upvalues: p1 (copy), HttpService (upval), FlyoutAccountSwitcherTooltipMaxShows (copy)
		p1:SetItem("FlyoutSidePanelAccountSwitcherTooltipSeen", HttpService:JSONEncode(FlyoutAccountSwitcherTooltipMaxShows))
		p1:Flush()
	end) then
		UseMemoResult:getCachedJsonForKey("FlyoutSidePanelAccountSwitcherTooltipSeen", true)
	end
end

return function(p1, p2, p3, p4)
	-- upvalues: AppStorageService (copy), ReactModule (copy), AppStorageJsonCacheUtils (copy), UseDrawerVisibleFunction (copy), FlyoutAccountSwitcherTooltipMaxShows (copy), HttpService (copy), writeShowCount (copy), readShowCount (copy)
	local AppStorageService1 = if p3 == nil then AppStorageService else p3
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p3 (copy), AppStorageJsonCacheUtils (upval), AppStorageService1 (copy)
		if p3 == nil then
			return AppStorageJsonCacheUtils.default
		else
			return AppStorageJsonCacheUtils.new(AppStorageService1)
		end
	end, { p3, AppStorageService1 })
	local UseDrawerVisibleResult = UseDrawerVisibleFunction()
	local UseStateResult, UseStateResult2 = ReactModule.useState(function()
		-- upvalues: UseMemoResult (copy), AppStorageService1 (copy)
		local FlyoutSidePanelAccountSwitcherTooltipSeenCachedJsonForKey = UseMemoResult:getCachedJsonForKey("FlyoutSidePanelAccountSwitcherTooltipSeen", nil)
		
		if typeof(FlyoutSidePanelAccountSwitcherTooltipSeenCachedJsonForKey) == "number" then
			return FlyoutSidePanelAccountSwitcherTooltipSeenCachedJsonForKey
		else
			local Success, Result = pcall(function()
				-- upvalues: AppStorageService1 (copy)
				return AppStorageService1:GetItem("FlyoutSidePanelAccountSwitcherTooltipSeen")
			end)
			
			return if Success and Result == "" then 0 else nil
		end
	end)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState(false)
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2_2 (copy), p1 (copy)
		UseStateResult2_2(p1.current ~= nil)
	end, { p1, UseDrawerVisibleResult, p2 })
	local IsUseStateResultBelow: boolean = p2 and (UseDrawerVisibleResult and (UseStateResult3 and (not UseStateResult1 and (UseStateResult ~= nil and UseStateResult < FlyoutAccountSwitcherTooltipMaxShows))))
	ReactModule.useEffect(function()
		-- upvalues: IsUseStateResultBelow (copy), UseStateResult (copy), AppStorageService1 (copy), UseMemoResult (copy), HttpService (upval), writeShowCount (upval)
		if IsUseStateResultBelow and UseStateResult ~= nil then
			local NewUseStateResult = UseStateResult + 1
			writeShowCount(AppStorageService1, UseMemoResult, NewUseStateResult)
		end
	end, {
		IsUseStateResultBelow,
		UseStateResult,
		AppStorageService1,
		UseMemoResult
	})
	ReactModule.useEffect(function()
		-- upvalues: UseDrawerVisibleResult (copy), UseStateResult2_1 (copy), UseStateResult2 (copy), UseMemoResult (copy), AppStorageService1 (copy), readShowCount (upval)
		if not UseDrawerVisibleResult then
			UseStateResult2_1(false)
			local ShowCount = readShowCount(UseMemoResult, true, AppStorageService1)
			UseStateResult2(ShowCount)
		end
	end, {
		UseDrawerVisibleResult,
		UseMemoResult,
		AppStorageService1
	})
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2_1 (copy)
		UseStateResult2_1(true)
	end, {})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseStateResult2_1 (copy), AppStorageService1 (copy), UseMemoResult (copy), FlyoutAccountSwitcherTooltipMaxShows (upval), HttpService (upval), writeShowCount (upval)
		UseStateResult2_1(true)
		writeShowCount(AppStorageService1, UseMemoResult, FlyoutAccountSwitcherTooltipMaxShows)
	end, { AppStorageService1, UseMemoResult })
	
	if p4 ~= nil then
		p4.current = UseResult1
	end
	return IsUseStateResultBelow, UseResult1, UseResult
end