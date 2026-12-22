local Parent = script:FindFirstAncestor("PageRuntime").Parent
local FoundationModule = require(Parent.Foundation)
local GetLocalizationStoreFunction = require(Parent.Localization.createLocalizationStore).getLocalizationStore
local UseLocaleIdModule = require(Parent.Localization.View.React.useLocaleId)
local UseTextModule = require(Parent.Localization.View.React.useText)
local TypedReactModule = require(Parent.TypedReact.TypedReact)

return table.freeze({
	LoadingSlot = TypedReactModule.memo(function(_)
		-- upvalues: TypedReactModule (copy), FoundationModule (copy)
		return TypedReactModule.createElement("Frame", {
			Size = UDim2.fromScale(0, 0),
			AutomaticSize = Enum.AutomaticSize.XY,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			[TypedReactModule.Tag] = "data-testid=PageBody"
		}, {
			Loading = TypedReactModule.createElement(FoundationModule.Loading, {})
		})
	end),
	ErrorSlot = TypedReactModule.memo(function(p1)
		-- upvalues: UseLocaleIdModule (copy), GetLocalizationStoreFunction (copy), TypedReactModule (copy), FoundationModule (copy)
		UseLocaleIdModule()
		local GetTextFunction = GetLocalizationStoreFunction().getText
		local Title = GetTextFunction("CommonUI.Messages.Response.PageError")(false)
		local Description = GetTextFunction("Feature.Toast.NetworkingError.SomethingIsWrong")(false)
		local Text = GetTextFunction("InGame.CommonUI.Button.Retry")(false)
		local Resource = p1.resource
		local UseResult = TypedReactModule.useCallback(function()
			-- upvalues: Resource (copy)
			Resource.refresh({ cause = "retry" })
		end, { Resource })
		
		return TypedReactModule.createElement(FoundationModule.SystemBanner, {
			testId = "PageBody",
			severity = FoundationModule.Enums.AlertSeverity.Error,
			title = Title,
			description = Description,
			actions = TypedReactModule.useMemo(function()
				-- upvalues: Text (copy), FoundationModule (upval), UseResult (copy)
				return {
					{
						text = Text,
						variant = FoundationModule.Enums.ButtonVariant.Standard,
						onActivated = UseResult
					}
				}
			end, { Text, UseResult })
		})
	end),
	EmptySlot = TypedReactModule.memo(function(_)
		-- upvalues: UseTextModule (copy), TypedReactModule (copy), FoundationModule (copy)
		return TypedReactModule.createElement(FoundationModule.Empty, {
			testId = "PageBody",
			text = UseTextModule("CommonUI.Controls.NoResultsFound")
		})
	end)
})