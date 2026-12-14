local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local Uiblox = require(Parent.BuilderIcons).Migration.uiblox
local IconModule = require(Foundation.Components.Icon)
local ImageModule = require(Foundation.Components.Image)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local IconMigrationUtilsModule = require(Foundation.Utility.iconMigrationUtils)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local IsMigratedFunction = IconMigrationUtilsModule.isMigrated
local IsBuilderOrMigratedIconFunction = IconMigrationUtilsModule.isBuilderOrMigratedIcon
local StateLayerAffordanceModule = require(Parent.Foundation.Enums.StateLayerAffordance)
local AccessoryTypeModule = require(Foundation.Enums.AccessoryType)
local AvatarModule = require(Foundation.Components.Avatar)
local UseListAccessoryVariantsModule = require(script.Parent.useListAccessoryVariants)
local _ = require(Foundation.Enums.InputSize)
local StateLayers = { false }

return ReactModule.memo(function(Frame: Frame)
	-- upvalues: ReactCompilerRuntimeModule (copy), UseTokensModule (copy), ReactModule (copy), AccessoryTypeModule (copy), IsBuilderOrMigratedIconFunction (copy), UseListAccessoryVariantsModule (copy), AvatarModule (copy), IsMigratedFunction (copy), Uiblox (copy), IconModule (copy), ImageModule (copy), StateLayers (copy), StateLayerAffordanceModule (copy), ViewModule (copy)
	local CResult = ReactCompilerRuntimeModule.c(18)
	local UseTokensModuleResult = UseTokensModule()
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Frame (copy)
		return if type(Frame.config) == "string" then { iconName = Frame.config } else Frame.config
	end, { Frame.config })
	local Avatar = nil
	
	if UseMemoResult.type == AccessoryTypeModule.Avatar then
		Avatar = AccessoryTypeModule.Avatar
	else
		local IsString = type(Frame.config) == "string" or IsBuilderOrMigratedIconFunction(UseMemoResult.iconName)
		Avatar = if IsString then AccessoryTypeModule.Icon else AccessoryTypeModule.Media
	end
	local UseListAccessoryVariantsModuleResult = UseListAccessoryVariantsModule(UseTokensModuleResult, Frame.size, Avatar)
	local JsxResult = nil
	
	if UseMemoResult.type == AccessoryTypeModule.Avatar then
		local Shift200 = UseTokensModuleResult.Color.Shift.Shift_200
		local Size = Frame.size
		local CResultEntry = CResult[12]
		
		if CResult[9] ~= Frame.size or CResult[10] ~= Shift200 or CResult[11] ~= UseMemoResult.userId then
			CResultEntry = ReactCompilerRuntimeModule.jsx(AvatarModule, {
				userId = UseMemoResult.userId,
				backplateStyle = Shift200,
				size = Size
			})
			local UserId = UseMemoResult.userId
			CResult[9] = Frame.size
			CResult[10] = Shift200
			CResult[11] = UserId
			CResult[12] = CResultEntry
		end
		JsxResult = CResultEntry
	elseif IsBuilderOrMigratedIconFunction(UseMemoResult.iconName) then
		local Name = if IsMigratedFunction(UseMemoResult.iconName) then Uiblox[UseMemoResult.iconName].name else UseMemoResult.iconName
		local Variant = if IsMigratedFunction(UseMemoResult.iconName) then Uiblox[UseMemoResult.iconName].variant else UseMemoResult.iconVariant
		local Offset = UseListAccessoryVariantsModuleResult.accessory.Size.Y.Offset
		local CResultEntry = CResult[8]
		
		if CResult[5] ~= Offset or CResult[6] ~= Name or CResult[7] ~= Variant then
			CResultEntry = ReactCompilerRuntimeModule.jsx(IconModule, { name = Name, variant = Variant, size = Offset })
			CResult[5] = Offset
			CResult[6] = Name
			CResult[7] = Variant
			CResult[8] = CResultEntry
		end
		JsxResult = CResultEntry
	else
		local Size1 = UseListAccessoryVariantsModuleResult.accessory.Size
		local CornerRadius = UseListAccessoryVariantsModuleResult.accessory.cornerRadius
		local CResultEntry1 = CResult[4]
		
		if CResult[1] ~= UseMemoResult.iconName or CResult[2] ~= Size1 or CResult[3] ~= CornerRadius then
			CResultEntry1 = ReactCompilerRuntimeModule.jsx(ImageModule, {
				Image = UseMemoResult.iconName,
				Size = Size1,
				cornerRadius = CornerRadius
			})
			CResult[1] = UseMemoResult.iconName
			CResult[2] = Size1
			CResult[3] = CornerRadius
			CResult[4] = CResultEntry1
		end
		JsxResult = CResultEntry1
	end
	local Size = UseListAccessoryVariantsModuleResult.container.Size
	local StateLayer = StateLayers[1]
	
	if StateLayer == false then
		StateLayer = { affordance = StateLayerAffordanceModule.None }
		StateLayers[1] = StateLayer
	end
	local IsDisabled = Frame.isDisabled
	local LayoutOrder = Frame.LayoutOrder
	local TestId = Frame.testId
	local CResultEntry = CResult[18]
	
	if CResult[13] ~= Frame.LayoutOrder or CResult[14] ~= Frame.isDisabled or CResult[15] ~= Frame.testId or CResult[16] ~= Size or CResult[17] ~= JsxResult then
		CResultEntry = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = "align-x-center align-y-center",
			Size = Size,
			stateLayer = StateLayer,
			isDisabled = IsDisabled,
			LayoutOrder = LayoutOrder,
			testId = TestId
		}, JsxResult)
		local IsDisabled1 = Frame.isDisabled
		local TestId1 = Frame.testId
		CResult[13] = Frame.LayoutOrder
		CResult[14] = IsDisabled1
		CResult[15] = TestId1
		CResult[16] = Size
		CResult[17] = JsxResult
		CResult[18] = CResultEntry
	end
	return CResultEntry
end)