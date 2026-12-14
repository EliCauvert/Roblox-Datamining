local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local BuilderIconsModule = require(Parent.BuilderIcons)
local BuilderIconsModuleFont = BuilderIconsModule.Font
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
local config = {
	testId = "--foundation-icon",
	size = require(Foundation.Enums.IconSize).Medium,
	variant = BuilderIconsModule.IconVariant.Regular
}

local function Icon(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), Icon (copy), WithDefaultsModule (copy), config (copy), UseTokensModule (copy), UseTextSizeOffsetModule (copy), MigrateIconNameModule (copy), UseIconSizeModule (copy), IsBuilderIconModule (copy), FlagsModule (copy), DevAssertModule (copy), MigrateFontSizeModule (copy), LoggerModule (copy), ReactModule (copy), ImageModule (copy), WithCommonPropsModule (copy), BuilderIconsModuleFont (copy), TextModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(26, Icon)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	local UseTokensModuleResult = UseTokensModule()
	local UseTextSizeOffsetModuleResult: number = UseTextSizeOffsetModule()
	local MigrateIconNameModuleResult = MigrateIconNameModule(WithDefaultsModuleResult.name)
	local UseIconSizeModuleResult = UseIconSizeModule(WithDefaultsModuleResult.size, IsBuilderIconModule(WithDefaultsModuleResult.name))
	local Variant = WithDefaultsModuleResult.variant
	local Name = WithDefaultsModuleResult.name
	local Offset = if typeof(UseIconSizeModuleResult) == "table" then nil else UseIconSizeModuleResult.Y.Offset
	local Image = nil
	local Variant1 = nil
	local v1 = nil
	local FontSize = nil
	
	if IsBuilderIconModule(Name) then
		Variant1 = Variant
		Image = Name
		FontSize = Offset
		v1 = false
	else
		local v2 = nil
		local Variant2 = nil
		local Name1 = nil
		local Offset1 = nil
		if MigrateIconNameModuleResult then
			local Flag = nil
			local Variant3 = nil
			local Name2 = nil
			local MigrateFontSizeModuleResult = nil
			if typeof(UseIconSizeModuleResult) == "table" then
				if FlagsModule.FoundationDevOnlyPropAsserts then
					DevAssertModule(false, "Binding size isn't supported when migrating a UIBlox icon, use Builder Icons directly")
				else
					error("Binding size isn't supported when migrating a UIBlox icon, use Builder Icons directly")
				end
				Variant3 = Variant
				Name2 = Name
				MigrateFontSizeModuleResult = Offset
				Flag = false
			else
				Variant3 = MigrateIconNameModuleResult.variant or Variant
				Name2 = MigrateIconNameModuleResult.name
				MigrateFontSizeModuleResult = MigrateFontSizeModule(Offset, UseTokensModuleResult)
				Flag = true
			end
			Variant2 = Variant3
			Name1 = Name2
			Offset1 = MigrateFontSizeModuleResult
			v2 = Flag
		else
			Variant2 = Variant
			Name1 = Name
			Offset1 = Offset
			v2 = false
		end
		Variant1 = Variant2
		Image = Name1
		FontSize = Offset1
		v1 = v2
	end
	local Style = WithDefaultsModuleResult.style or UseTokensModuleResult.Color.Content.Default
	
	if not IsBuilderIconModule(Image) and not v1 then
		if p1.variant ~= nil then
			LoggerModule.warning(LoggerModule, "variant is not supported when using FoundationImages, consider using BuilderIcons")
		end
		local CgResultEntry = CgResult[26]
		
		if CgResult[21] ~= Ref or CgResult[22] ~= WithDefaultsModuleResult or CgResult[23] ~= UseIconSizeModuleResult or CgResult[24] ~= Style or CgResult[25] ~= Image then
			CgResultEntry = ReactModule.createElement(ImageModule, WithCommonPropsModule(WithDefaultsModuleResult, {
				imageStyle = Style,
				Image = Image,
				Size = UseIconSizeModuleResult,
				ref = Ref,
				Rotation = WithDefaultsModuleResult.Rotation
			}), WithDefaultsModuleResult.children)
			CgResult[21] = Ref
			CgResult[22] = WithDefaultsModuleResult
			CgResult[23] = UseIconSizeModuleResult
			CgResult[24] = Style
			CgResult[25] = Image
			CgResult[26] = CgResultEntry
		end
		return CgResultEntry
	else
		local WithCommonPropsModuleResult = CgResult[8]
		
		if CgResult[1] ~= Ref or CgResult[2] ~= WithDefaultsModuleResult or CgResult[3] ~= UseIconSizeModuleResult or CgResult[4] ~= Style or CgResult[5] ~= Variant1 or CgResult[6] ~= Image or CgResult[7] ~= FontSize then
			local BuilderIconsModuleFontEntry = BuilderIconsModuleFont[Variant1]
			local CgResultEntry = CgResult[11]
			
			if CgResult[9] ~= BuilderIconsModuleFontEntry or CgResult[10] ~= FontSize then
				CgResultEntry = { Font = BuilderIconsModuleFontEntry, FontSize = FontSize }
				CgResult[9] = BuilderIconsModuleFontEntry
				CgResult[10] = FontSize
				CgResult[11] = CgResultEntry
			end
			WithCommonPropsModuleResult = WithCommonPropsModule(WithDefaultsModuleResult, {
				textStyle = Style,
				Text = Image,
				fontStyle = CgResultEntry,
				TextScaled = typeof(UseIconSizeModuleResult) == "table",
				Size = UseIconSizeModuleResult,
				ref = Ref,
				Rotation = WithDefaultsModuleResult.Rotation
			})
			CgResult[1] = Ref
			CgResult[2] = WithDefaultsModuleResult
			CgResult[3] = UseIconSizeModuleResult
			CgResult[4] = Style
			CgResult[5] = Variant1
			CgResult[6] = Image
			CgResult[7] = FontSize
			CgResult[8] = WithCommonPropsModuleResult
		end
		local UITextSizeConstraint = nil
		if UseTextSizeOffsetModuleResult > 0 and FontSize then
			local CgResultEntry1 = CgResult[15]
			
			if CgResult[14] ~= FontSize then
				CgResultEntry1 = ReactCompilerRuntimeModule.el("UITextSizeConstraint", { MaxTextSize = FontSize }, nil, ReactCompilerRuntimeModule.PK)
				CgResult[14] = FontSize
				CgResult[15] = CgResultEntry1
			end
			UITextSizeConstraint = CgResultEntry1
		else
			UITextSizeConstraint = nil
		end
		local Children = WithDefaultsModuleResult.children
		local _ = CgResult[19]
		local CgResultEntry = CgResult[20]
		
		if CgResult[16] ~= Children or CgResult[17] ~= WithCommonPropsModuleResult or CgResult[18] ~= UITextSizeConstraint then
			local Element = ReactModule.createElement(ReactModule.Fragment, nil, Children)
			CgResultEntry = ReactModule.createElement(TextModule, WithCommonPropsModuleResult, {
				UITextSizeConstraint = UITextSizeConstraint,
				Children = Element
			})
			CgResult[16] = Children
			CgResult[17] = WithCommonPropsModuleResult
			CgResult[18] = UITextSizeConstraint
			CgResult[19] = Element
			CgResult[20] = CgResultEntry
		end
		return CgResultEntry
	end
end

return ReactModule.memo(ReactModule.forwardRef(Icon))