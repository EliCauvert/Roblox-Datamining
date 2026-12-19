local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local GetStoreModule = require(Parent.DesignTokens.getStore)
local ImageSetPropsModule = require(Parent.Tile.imageSetProps)
local Images = require(Parent.FoundationImages).Images

local function _(p1): boolean
	-- upvalues: Images (copy)
	return p1.titleIcon ~= nil and p1.titleIcon == Images["icons/navigation/pushRight_small"]
end

return table.freeze({
	titleIcon = function(p1, p2)
		-- upvalues: Images (copy), ImageSetPropsModule (copy)
		local PropsResult = p1.props(p2)
		local IsTitleIconMatch: boolean = PropsResult.titleIcon ~= nil and PropsResult.titleIcon == Images["icons/navigation/pushRight_small"]
		
		return if IsTitleIconMatch then ImageSetPropsModule(Images["icons/actions/cycleRight"]) elseif PropsResult.titleIcon == nil then nil else ImageSetPropsModule(PropsResult.titleIcon)
	end,
	titleIconWidth = function(p1, p2)
		-- upvalues: Images (copy), GetStoreModule (copy)
		local PropsResult = p1.props(p2)
		local IsTitleIconMatch: boolean = PropsResult.titleIcon ~= nil and PropsResult.titleIcon == Images["icons/navigation/pushRight_small"]
		
		return if IsTitleIconMatch then GetStoreModule().getTokens(p2).Size.Size_500 else PropsResult.titleIconWidth
	end,
	titleGap = function(p1, p2)
		-- upvalues: Images (copy), GetStoreModule (copy)
		local PropsResult = p1.props(p2)
		local IsTitleIconMatch: boolean = PropsResult.titleIcon ~= nil and PropsResult.titleIcon == Images["icons/navigation/pushRight_small"]
		
		return if IsTitleIconMatch then GetStoreModule().getTokens(p2).Gap.XSmall else PropsResult.titleGap
	end,
	subtitleIcon = function(p1, p2)
		-- upvalues: ImageSetPropsModule (copy)
		local SubtitleIcon = p1.props(p2).subtitleIcon
		
		return if SubtitleIcon == nil then nil else ImageSetPropsModule(SubtitleIcon)
	end
})