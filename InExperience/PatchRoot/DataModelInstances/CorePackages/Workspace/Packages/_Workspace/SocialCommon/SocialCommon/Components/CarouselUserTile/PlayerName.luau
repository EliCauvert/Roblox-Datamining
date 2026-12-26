-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script:FindFirstAncestor("SocialCommon").Parent
local ReactModule = require(Parent.React)
local CryoModule = require(Parent.Cryo)
local UIBloxModule = require(Parent.UIBlox)
local GetTextSizeFunction = require(Parent.Style).GetTextSize
local StyledTextLabel = UIBloxModule.App.Text.StyledTextLabel
local UseStyleFunction = UIBloxModule.Core.Style.useStyle
local Data = { width = require(script.Parent.Constants).TILE_SIZE }

return function(p1)
	-- upvalues: CryoModule (copy), Data (copy), UseStyleFunction (copy), ReactModule (copy), GetTextSizeFunction (copy), StyledTextLabel (copy)
	local JoinResult = CryoModule.Dictionary.join(Data, p1)
	local UseStyleResult = UseStyleFunction()
	local Theme = UseStyleResult.Theme
	local UseStyleResultFont = UseStyleResult.Font
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: GetTextSizeFunction (upval), JoinResult (copy), UseStyleResultFont (copy), UseStyleResult (copy)
		return GetTextSizeFunction(JoinResult.name, UseStyleResultFont.BaseSize * UseStyleResultFont.CaptionHeader.RelativeSize, UseStyleResult.Tokens.Typography.CaptionLarge.Font, Vector2.new(10000, 10000)).Y
	end, {
		JoinResult.name,
		UseStyleResultFont.BaseSize * UseStyleResultFont.CaptionHeader.RelativeSize,
		UseStyleResult.Tokens.Typography.CaptionLarge.Font
	})
	
	return ReactModule.createElement(StyledTextLabel, {
		lineHeight = 1,
		fluidSizing = false,
		richText = true,
		layoutOrder = JoinResult.layoutOrder,
		text = JoinResult.name,
		fontStyle = UseStyleResultFont.CaptionHeader,
		colorStyle = Theme.TextEmphasis,
		size = UDim2.fromOffset(JoinResult.width, UseMemoResult),
		textTruncate = Enum.TextTruncate.AtEnd,
		textXAlignment = Enum.TextXAlignment.Left,
		textYAlignment = Enum.TextYAlignment.Center
	})
end