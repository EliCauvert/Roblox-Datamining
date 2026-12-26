-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local BuilderIconsModule = require(Parent.BuilderIcons)
local BuilderIconsModuleFont = BuilderIconsModule.Font
local IconVariant = BuilderIconsModule.IconVariant
local IconSizeModule = require(Foundation.Enums.IconSize)
local ImageModule = require(Foundation.Components.Image)
local TextModule = require(Foundation.Components.Text)
local FlagsModule = require(Foundation.Utility.Flags)
local LoggerModule = require(Foundation.Utility.Logger)
local DevAssertModule = require(Foundation.Utility.devAssert)
local IsBuilderIconModule = require(Foundation.Utility.isBuilderIcon)
local MigrateFontSizeModule = require(script.Parent.migrateFontSize)
local MigrateIconNameModule = require(script.Parent.migrateIconName)
local UseIconSizeModule = require(Foundation.Utility.useIconSize)
local UseTextSizeOffsetModule = require(Foundation.Providers.Style.useTextSizeOffset)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local _ = require(Foundation.Components.Types)
local Data = {
	testId = "--foundation-icon",
	size = IconSizeModule.Medium,
	variant = IconVariant.Regular
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: WithDefaultsModule (copy), Data (copy), UseTokensModule (copy), UseTextSizeOffsetModule (copy), MigrateIconNameModule (copy), UseIconSizeModule (copy), IsBuilderIconModule (copy), FlagsModule (copy), DevAssertModule (copy), MigrateFontSizeModule (copy), LoggerModule (copy), ReactModule (copy), ImageModule (copy), WithCommonPropsModule (copy), TextModule (copy), BuilderIconsModuleFont (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, Data)
	local UseTokensModuleResult = UseTokensModule()
	local UseTextSizeOffsetModuleResult: number = UseTextSizeOffsetModule()
	local MigrateIconNameModuleResult = MigrateIconNameModule(WithDefaultsModuleResult.name)
	local UseIconSizeModuleResult = UseIconSizeModule(WithDefaultsModuleResult.size, IsBuilderIconModule(WithDefaultsModuleResult.name))
	local Variant = WithDefaultsModuleResult.variant
	local Name = WithDefaultsModuleResult.name
	local Offset = if typeof(UseIconSizeModuleResult) == "table" then nil else UseIconSizeModuleResult.Y.Offset
	local Flag = false
	
	if not IsBuilderIconModule(Name) and MigrateIconNameModuleResult then
		if typeof(UseIconSizeModuleResult) == "table" then
			if FlagsModule.FoundationDevOnlyPropAsserts then
				DevAssertModule(false, "Binding size isn't supported when migrating a UIBlox icon, use Builder Icons directly")
			else
				error("Binding size isn't supported when migrating a UIBlox icon, use Builder Icons directly")
			end
		else
			Variant = MigrateIconNameModuleResult.variant or Variant
			Name = MigrateIconNameModuleResult.name
			Offset = MigrateFontSizeModule(Offset, UseTokensModuleResult)
			Flag = true
		end
	end
	local Style = WithDefaultsModuleResult.style or UseTokensModuleResult.Color.Content.Default
	
	if IsBuilderIconModule(Name) or Flag then
		return ReactModule.createElement(TextModule, WithCommonPropsModule(WithDefaultsModuleResult, {
			textStyle = Style,
			Text = Name,
			fontStyle = {
				Font = BuilderIconsModuleFont[Variant],
				FontSize = Offset
			},
			TextScaled = typeof(UseIconSizeModuleResult) == "table",
			Size = UseIconSizeModuleResult,
			ref = Ref,
			Rotation = WithDefaultsModuleResult.Rotation
		}), {
			UITextSizeConstraint = if UseTextSizeOffsetModuleResult > 0 and Offset then ReactModule.createElement("UITextSizeConstraint", { MaxTextSize = Offset }) else nil,
			Children = ReactModule.createElement(ReactModule.Fragment, nil, WithDefaultsModuleResult.children)
		})
	end
	if p1.variant ~= nil then
		LoggerModule:warning("variant is not supported when using FoundationImages, consider using BuilderIcons")
	end
	return (ReactModule.createElement(ImageModule, WithCommonPropsModule(WithDefaultsModuleResult, {
		imageStyle = Style,
		Image = Name,
		Size = UseIconSizeModuleResult,
		ref = Ref,
		Rotation = WithDefaultsModuleResult.Rotation
	}), WithDefaultsModuleResult.children))
end))