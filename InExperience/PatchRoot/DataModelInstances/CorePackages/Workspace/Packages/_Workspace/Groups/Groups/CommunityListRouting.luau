-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local DisplayModule = require(Parent.Display)
local ResponsiveModule = require(Parent.Responsive)
local _ = require(Parent.Signals)
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagEnableLuaCommunityList = SharedFlagsModule.FFlagEnableLuaCommunityList
local FFlagEnableGroupOverviewPane = SharedFlagsModule.FFlagEnableGroupOverviewPane

local function getIsCompactTouch(p1)
	-- upvalues: DisplayModule (copy), ResponsiveModule (copy)
	local ViewportSize = DisplayModule.GetDisplayStore(false).getViewportSize(p1)
	
	return ResponsiveModule.getIsCompactTouch(ViewportSize, (ResponsiveModule.GetInputModeStore(false).getPreferredInputType(p1)))
end

local function getIsDirectionalInput(): boolean --[[ Line: 19 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: ResponsiveModule (copy)
	return ResponsiveModule.GetInputModeStore(false).getPreferredInputType(false) == ResponsiveModule.Input.Directional
end

return {
	getIsCompactTouch = getIsCompactTouch,
	getShouldOpenGroupOverviewPane = function()
		-- upvalues: FFlagEnableGroupOverviewPane (copy), ResponsiveModule (copy), getIsCompactTouch (copy), getIsDirectionalInput (copy)
		if not FFlagEnableGroupOverviewPane then
			return false
		elseif getIsDirectionalInput() then
			return false
		else
			return getIsCompactTouch(false)
		end
	end,
	getShouldUseLuaCommunityList = function()
		-- upvalues: FFlagEnableLuaCommunityList (copy), ResponsiveModule (copy), FFlagEnableGroupOverviewPane (copy), getIsCompactTouch (copy), getIsDirectionalInput (copy)
		if not FFlagEnableLuaCommunityList then
			return false
		elseif getIsDirectionalInput() then
			return false
		elseif FFlagEnableGroupOverviewPane then
			return true
		else
			return getIsCompactTouch(false)
		end
	end,
	isValidGroupId = function(p1)
		-- upvalues: Groups (copy)
		return require(Groups.Common.getGroupSduiPageConfig).isValidGroupId(p1)
	end
}