-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local FoundationModule = require(CorePackages.Packages.Foundation)
local ReactModule = require(CorePackages.Packages.React)
local UIBloxModule = require(CorePackages.Packages.UIBlox)
local UseStyleFunction = UIBloxModule.Core.Style.useStyle
local ImageSetLabel = UIBloxModule.Core.ImageSet.ImageSetLabel
local Images = UIBloxModule.App.ImageSet.Images
local ConstantsModule = require(Chrome.ChromeShared.Unibar.Constants)
local _ = require(Chrome.ChromeShared.Service.ChromeUtils)
local SubMenuContextModule = require(Chrome.ChromeShared.Unibar.SubMenuContext)
local IconVariant = FoundationModule.Enums.IconVariant
local IconSize = FoundationModule.Enums.IconSize
local IconName = FoundationModule.Enums.IconName
local FFlagTokenizeUnibarConstantsWithStyleProvider = require(Chrome.ChromeShared.Flags).FFlagTokenizeUnibarConstantsWithStyleProvider
local ChromeModule = require(CorePackages.Workspace.Packages.Chrome)
local UseMappedSignalFunction = ChromeModule.Hooks.useMappedSignal
local UnibarStyle = ChromeModule.UnibarStyle

local function isFoundationIconName(Icon): boolean --[[ Line: 27 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: IconName (copy)
	return IconName[Icon] ~= nil
end

function CommonIconComponent(p1)
	-- upvalues: FFlagTokenizeUnibarConstantsWithStyleProvider (copy), UnibarStyle (copy), ConstantsModule (copy), UseMappedSignalFunction (copy), UseStyleFunction (copy), ReactModule (copy), SubMenuContextModule (copy), IconName (copy), FoundationModule (copy), IconSize (copy), IconVariant (copy), Images (copy), ImageSetLabel (copy), isFoundationIconName (copy)
	local IconSize1 = if FFlagTokenizeUnibarConstantsWithStyleProvider then UnibarStyle.use().ICON_SIZE else ConstantsModule.ICON_SIZE
	local UseMappedSignalResult = p1.activeSignalValue and UseMappedSignalFunction(p1.activeSignalValue) or false
	local IconOn = if UseMappedSignalResult and p1.iconOn then p1.iconOn else p1.icon
	local UseStyleResult = UseStyleFunction()
	local UseContextResult = ReactModule.useContext(SubMenuContextModule)
	local Color = UseStyleResult.Theme.IconEmphasis.Color
	local Transparency = UseStyleResult.Theme.IconEmphasis.Transparency
	
	if isFoundationIconName(p1.icon) then
		return ReactModule.createElement(FoundationModule.Icon, {
			name = IconName[p1.icon],
			size = IconSize.Large,
			style = if UseContextResult then UseContextResult:map(function(A: number)
				-- upvalues: Color (copy), Transparency (copy)
				return {
					Color3 = Color,
					Transparency = Transparency + (1 - Transparency) * (1 - A)
				}
			end) else { Color3 = Color, Transparency = Transparency },
			variant = if UseMappedSignalResult then IconVariant.Filled else IconVariant.Regular
		})
	end
	if typeof(IconOn) == "string" and IconOn:sub(1, 11) ~= "rbxasset://" then
		IconOn = Images[IconOn]
	end
	return ReactModule.createElement(ImageSetLabel, {
		BackgroundTransparency = 1,
		Image = IconOn,
		Size = UDim2.new(0, IconSize1, 0, IconSize1),
		ImageColor3 = Color,
		ImageTransparency = if UseContextResult then UseContextResult:map(function(A: number): number
			-- upvalues: Transparency (copy)
			return Transparency + (1 - Transparency) * (1 - A)
		end) else Transparency
	})
end

function CommonIcon(Icon, IconOn, ActiveSignalValue)
	-- upvalues: ReactModule (copy)
	return ReactModule.createElement(CommonIconComponent, {
		icon = Icon,
		iconOn = IconOn,
		activeSignalValue = ActiveSignalValue
	})
end

return CommonIcon