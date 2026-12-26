-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.2ms ]]

local Parent = script:FindFirstAncestor("InGameAssetReporting").Parent
local ReactModule = require(Parent.React)
local UIBloxModule = require(Parent.UIBlox)
local NormalizeFontFaceFunction = require(Parent.Foundation).Utility.normalizeFontFace
local ButtonStack = UIBloxModule.App.Button.ButtonStack
local ButtonType = UIBloxModule.App.Button.Enum.ButtonType
local HeaderBar = UIBloxModule.App.Bar.HeaderBar
local IconButton = UIBloxModule.App.Button.IconButton
local IconSize = UIBloxModule.App.ImageSet.Enum.IconSize
local Images = UIBloxModule.App.ImageSet.Images
local WithStyleFunction = UIBloxModule.Style.withStyle

local function renderHeaderBarLeft(OnActivated, _, _)
	-- upvalues: ReactModule (copy), IconButton (copy), IconSize (copy), Images (copy)
	return function()
		-- upvalues: ReactModule (upval), IconButton (upval), IconSize (upval), Images (upval), OnActivated (copy)
		return ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.new(0, 30, 1, 0)
		}, {
			Layout = ReactModule.createElement("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal,
				HorizontalAlignment = Enum.HorizontalAlignment.Left,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				SortOrder = Enum.SortOrder.LayoutOrder
			}),
			BackButton = ReactModule.createElement(IconButton, {
				layoutOrder = 1,
				iconSize = IconSize.Medium,
				icon = Images["icons/navigation/pushBack"],
				onActivated = OnActivated
			})
		})
	end
end

local function renderHeaderBarCenter(Text)
	-- upvalues: WithStyleFunction (copy), ReactModule (copy), NormalizeFontFaceFunction (copy)
	return function()
		-- upvalues: WithStyleFunction (upval), ReactModule (upval), Text (copy), NormalizeFontFaceFunction (upval)
		return WithStyleFunction(function(p1)
			-- upvalues: ReactModule (upval), Text (upval), NormalizeFontFaceFunction (upval)
			local CurrentCamera = game.Workspace.CurrentCamera
			local XDelta: number = if CurrentCamera == nil then 300 else CurrentCamera.ViewportSize.X - 150
			local Theme = p1.Theme
			
			return ReactModule.createElement("TextLabel", {
				TextSize = 20,
				TextWrapped = true,
				BackgroundTransparency = 1,
				Text = Text,
				FontFace = NormalizeFontFaceFunction(p1.Tokens.Typography.TitleLarge.Font),
				TextColor3 = Theme.TextEmphasis.Color,
				TextTransparency = Theme.TextEmphasis.Transparency,
				TextXAlignment = Enum.TextXAlignment.Center,
				TextYAlignment = Enum.TextYAlignment.Center,
				Size = UDim2.new(0, XDelta, 1, 0)
			})
		end)
	end
end

local function renderHeaderBarRight(_, OnActivated, OnActivated1, p1, p2)
	-- upvalues: ReactModule (copy), IconButton (copy), IconSize (copy), Images (copy)
	return function()
		-- upvalues: ReactModule (upval), IconButton (upval), IconSize (upval), Images (upval), p1 (copy), OnActivated (copy), p2 (copy), OnActivated1 (copy)
		return ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.new(0, 60, 1, 0)
		}, {
			Layout = ReactModule.createElement("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal,
				HorizontalAlignment = Enum.HorizontalAlignment.Center,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				SortOrder = Enum.SortOrder.LayoutOrder
			}),
			UndoButton = ReactModule.createElement(IconButton, {
				layoutOrder = 1,
				iconSize = IconSize.Medium,
				icon = Images["icons/actions/edit/undo"],
				isDisabled = not p1,
				onActivated = OnActivated
			}),
			RedoButton = ReactModule.createElement(IconButton, {
				layoutOrder = 2,
				iconSize = IconSize.Medium,
				icon = Images["icons/actions/edit/redo"],
				isDisabled = not p2,
				onActivated = OnActivated1
			})
		})
	end
end

return {
	PortraitModeHeader = function(p1)
		-- upvalues: ReactModule (copy), HeaderBar (copy), IconButton (copy), IconSize (copy), Images (copy), WithStyleFunction (copy), NormalizeFontFaceFunction (copy)
		local IsRedoEnabled = p1.isRedoEnabled or p1.isUndoEnabled
		local CreateElementFunction1 = ReactModule.createElement
		local Str = "Frame"
		local Properties = {
			BorderSizePixel = 0,
			BackgroundTransparency = 0.1,
			LayoutOrder = 1,
			ZIndex = 2,
			BackgroundColor3 = Color3.fromHex("#000000"),
			Size = UDim2.new(1, 0, 0, 72)
		}
		local T = {}
		local CreateElementFunction = ReactModule.createElement
		local BackAction = p1.backAction
		local _ = p1.isRedoEnabled
		local _ = p1.isUndoEnabled
		local Data = {
			backgroundTransparency = 1,
			barHeight = 72,
			margin = 12,
			isSecondary = true,
			renderLeft = function()
				-- upvalues: ReactModule (upval), IconButton (upval), IconSize (upval), Images (upval), BackAction (copy)
				return ReactModule.createElement("Frame", {
					BackgroundTransparency = 1,
					Size = UDim2.new(0, 30, 1, 0)
				}, {
					Layout = ReactModule.createElement("UIListLayout", {
						FillDirection = Enum.FillDirection.Horizontal,
						HorizontalAlignment = Enum.HorizontalAlignment.Left,
						VerticalAlignment = Enum.VerticalAlignment.Center,
						SortOrder = Enum.SortOrder.LayoutOrder
					}),
					BackButton = ReactModule.createElement(IconButton, {
						layoutOrder = 1,
						iconSize = IconSize.Medium,
						icon = Images["icons/navigation/pushBack"],
						onActivated = BackAction
					})
				})
			end
		}
		local RenderRight = nil
		
		if IsRedoEnabled then
			local _ = p1.annotationPoints
			local UndoAnnotationPoints = p1.undoAnnotationPoints
			local RedoAnnotationPoints = p1.redoAnnotationPoints
			local IsUndoEnabled = p1.isUndoEnabled
			local IsRedoEnabled1 = p1.isRedoEnabled
			
			RenderRight = function()
				-- upvalues: ReactModule (upval), IconButton (upval), IconSize (upval), Images (upval), IsUndoEnabled (copy), UndoAnnotationPoints (copy), IsRedoEnabled1 (copy), RedoAnnotationPoints (copy)
				return ReactModule.createElement("Frame", {
					BackgroundTransparency = 1,
					Size = UDim2.new(0, 60, 1, 0)
				}, {
					Layout = ReactModule.createElement("UIListLayout", {
						FillDirection = Enum.FillDirection.Horizontal,
						HorizontalAlignment = Enum.HorizontalAlignment.Center,
						VerticalAlignment = Enum.VerticalAlignment.Center,
						SortOrder = Enum.SortOrder.LayoutOrder
					}),
					UndoButton = ReactModule.createElement(IconButton, {
						layoutOrder = 1,
						iconSize = IconSize.Medium,
						icon = Images["icons/actions/edit/undo"],
						isDisabled = not IsUndoEnabled,
						onActivated = UndoAnnotationPoints
					}),
					RedoButton = ReactModule.createElement(IconButton, {
						layoutOrder = 2,
						iconSize = IconSize.Medium,
						icon = Images["icons/actions/edit/redo"],
						isDisabled = not IsRedoEnabled1,
						onActivated = RedoAnnotationPoints
					})
				})
			end
		else
			RenderRight = function() end
		end
		Data.renderRight = RenderRight
		local TitleText = p1.titleText
		
		function Data.renderCenter()
			-- upvalues: WithStyleFunction (upval), ReactModule (upval), TitleText (copy), NormalizeFontFaceFunction (upval)
			return WithStyleFunction(function(p2)
				-- upvalues: ReactModule (upval), TitleText (upval), NormalizeFontFaceFunction (upval)
				local CurrentCamera = game.Workspace.CurrentCamera
				local XDelta: number = if CurrentCamera == nil then 300 else CurrentCamera.ViewportSize.X - 150
				local Theme = p2.Theme
				
				return ReactModule.createElement("TextLabel", {
					TextSize = 20,
					TextWrapped = true,
					BackgroundTransparency = 1,
					Text = TitleText,
					FontFace = NormalizeFontFaceFunction(p2.Tokens.Typography.TitleLarge.Font),
					TextColor3 = Theme.TextEmphasis.Color,
					TextTransparency = Theme.TextEmphasis.Transparency,
					TextXAlignment = Enum.TextXAlignment.Center,
					TextYAlignment = Enum.TextYAlignment.Center,
					Size = UDim2.new(0, XDelta, 1, 0)
				})
			end)
		end
		
		T.Bar = CreateElementFunction(HeaderBar, Data)
		
		return CreateElementFunction1(Str, Properties, T)
	end,
	PortraitModeFooter = function(p1)
		-- upvalues: ReactModule (copy), ButtonStack (copy), ButtonType (copy)
		return ReactModule.createElement("Frame", {
			BorderSizePixel = 0,
			BackgroundTransparency = 0.1,
			LayoutOrder = 4,
			Size = UDim2.new(1, 0, 0, 60),
			BackgroundColor3 = Color3.fromHex("#000000"),
			AnchorPoint = Vector2.new(0, 1),
			Position = UDim2.fromScale(0, 1)
		}, {
			Layout = ReactModule.createElement("UIListLayout", {
				FillDirection = Enum.FillDirection.Vertical,
				HorizontalAlignment = Enum.HorizontalAlignment.Center
			}),
			Container = ReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				Size = UDim2.new(0, 400, 1, 0)
			}, {
				Padding = ReactModule.createElement("UIPadding", {
					PaddingTop = UDim.new(0, 12),
					PaddingBottom = UDim.new(0, 12),
					PaddingLeft = UDim.new(0, 32),
					PaddingRight = UDim.new(0, 32)
				}),
				ActionButtons = ReactModule.createElement(ButtonStack, {
					marginBetween = 8,
					buttons = {
						{
							buttonType = ButtonType.PrimarySystem,
							props = { onActivated = p1.nextAction, text = p1.nextText }
						}
					}
				})
			})
		})
	end
}