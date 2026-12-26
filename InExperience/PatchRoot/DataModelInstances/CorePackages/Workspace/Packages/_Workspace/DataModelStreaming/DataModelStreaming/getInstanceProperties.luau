-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.1ms ]]

local Config = {
	GuiBase2d = {
		"AbsolutePosition", "AbsoluteRotation", "AbsoluteSize", "AutoLocalize",
		"ClippedRect", "IsNotOccluded", "RawRect2D", "ReplicatedInsertionOrder",
		"RootLocalizationTable", "SelectionBehaviorDown", "SelectionBehaviorLeft",
		"SelectionBehaviorRight", "SelectionBehaviorUp", "SelectionGroup",
		"TotalGroupScale"
	},
	GuiObject = {
		"Active", "AnchorPoint", "AutomaticSize", "BackgroundColor",
		"BackgroundColor3", "BackgroundTransparency", "BorderColor", "BorderColor3",
		"BorderMode", "BorderSizePixel", "ClipsDescendants", "Draggable", "GuiState",
		"Interactable", "LayoutOrder", "NextSelectionDown", "NextSelectionLeft",
		"NextSelectionRight", "NextSelectionUp", "Position", "Rotation", "Selectable",
		"SelectionImageObject", "SelectionOrder", "SelectionRect2D", "Size",
		"SizeConstraint", "Transparency", "Visible", "ZIndex"
	},
	TextLabel = {
		"Confidential", "ContentText", "Font", "FontFace", "LineHeight",
		"LocalizationMatchIdentifier", "LocalizationMatchedSourceText",
		"LocalizedText", "MaxVisibleGraphemes", "OpenTypeFeatures",
		"OpenTypeFeaturesError", "RichText", "Text", "TextBounds", "TextColor3",
		"TextDirection", "TextFits", "TextScaled", "TextSize", "TextStrokeColor3",
		"TextStrokeTransparency", "TextTransparency", "TextTruncate", "TextWrapped",
		"TextXAlignment", "TextYAlignment"
	},
	TextButton = {
		"Confidential", "ContentText", "Font", "FontFace", "LineHeight",
		"LocalizationMatchIdentifier", "LocalizationMatchedSourceText",
		"LocalizedText", "MaxVisibleGraphemes", "OpenTypeFeatures",
		"OpenTypeFeaturesError", "RichText", "Text", "TextBounds", "TextColor3",
		"TextDirection", "TextFits", "TextScaled", "TextSize", "TextStrokeColor3",
		"TextStrokeTransparency", "TextTransparency", "TextTruncate", "TextWrapped",
		"TextXAlignment", "TextYAlignment"
	},
	TextBox = {
		"ClearTextOnFocus", "Confidential", "ContentText", "CursorPosition", "Font",
		"FontFace", "LineHeight", "LocalizationMatchIdentifier",
		"LocalizationMatchedSourceText", "LocalizedText", "ManualFocusRelease",
		"MaxVisibleGraphemes", "MultiLine", "OpenTypeFeatures",
		"OpenTypeFeaturesError", "OverlayNativeInput", "PlaceholderColor3",
		"PlaceholderText", "ReturnKeyType", "RichText", "SelectionStart",
		"ShouldEmitReturnEvents", "ShouldEmitUpAndDownArrowEvents", "ShowNativeInput",
		"Text", "TextBounds", "TextColor3", "TextDirection", "TextEditable",
		"TextFits", "TextInputType", "TextScaled", "TextSize", "TextStrokeColor3",
		"TextStrokeTransparency", "TextTransparency", "TextTruncate", "TextWrapped",
		"TextXAlignment", "TextYAlignment"
	},
	ImageLabel = {
		"BackgroundTransparency", "ContentImageSize", "Image", "ImageColor3",
		"ImageRectOffset", "ImageRectSize", "ImageTransparency", "IsLoaded",
		"ResampleMode", "ScaleType", "SliceCenter", "SliceScale", "TileSize"
	},
	ImageButton = {
		"BackgroundTransparency", "ContentImageSize", "HoverImage", "Image",
		"ImageColor3", "ImageRectOffset", "ImageRectSize", "ImageTransparency",
		"IsLoaded", "PressedImage", "ResampleMode", "ScaleType", "SliceCenter",
		"SliceScale", "TileSize"
	},
	Frame = { "BackgroundTransparency", "Style" },
	ScrollingFrame = {
		"AbsoluteCanvasSize", "AbsoluteWindowSize", "AutomaticCanvasSize",
		"BottomImage", "CanvasPosition", "CanvasSize", "DraggingScrollBar",
		"ElasticBehavior", "HorizontalScrollBarInset", "HorizontalScrollBarPosition",
		"MidImage", "ScrollBarImageColor3", "ScrollBarImageTransparency",
		"ScrollBarThickness", "ScrollRate", "ScrollVelocity", "ScrollingDirection",
		"ScrollingEnabled", "SmoothScroll", "TopImage", "VerticalScrollBarInset",
		"VerticalScrollBarPosition"
	},
	LayerCollector = { "Enabled", "ResetOnSpawn", "ZIndexBehavior" }
}

local function getProperty(p1, p2)
	local Success, Result = pcall(function()
		-- upvalues: p1 (copy), p2 (copy)
		return p1[p2]
	end)
	
	if not Success or Result == nil then
		return nil
	end
	local function handleInf(X) --[[ Line: 226 | Recovered 13 calls inlined by the compiler ]]
		return if X == math.huge then "inf" elseif X == -math.huge then "-inf" else X
	end
	
	if typeof(Result) == "Vector2" then
		local X = Result.X
		local Y = Result.Y
		
		return { handleInf(X), handleInf(Y) }
	elseif typeof(Result) == "Vector3" then
		local X = Result.X
		local Y = Result.Y
		local Z = Result.Z
		
		return { handleInf(X), handleInf(Y), handleInf(Z) }
	elseif typeof(Result) == "Color3" then
		return { Result.R, Result.G, Result.B }
	elseif typeof(Result) == "UDim2" then
		local Scale = Result.X.Scale
		local Offset = Result.X.Offset
		local Scale1 = Result.Y.Scale
		local Offset1 = Result.Y.Offset
		
		return {
			handleInf(Scale),
			handleInf(Offset),
			handleInf(Scale1),
			handleInf(Offset1)
		}
	elseif typeof(Result) == "Rect" then
		local X = Result.Min.X
		local Y = Result.Min.Y
		local X1 = Result.Max.X
		local Y1 = Result.Max.Y
		
		return { handleInf(X), handleInf(Y), handleInf(X1), handleInf(Y1) }
	else
		return if typeof(Result) == "number" or typeof(Result) == "boolean" then Result else tostring(Result)
	end
end

return function(Object, List)
	-- upvalues: Config (copy), getProperty (copy)
	if not Object then
		return {}
	end
	local Data = { ClassName = Object.ClassName, Name = Object.Name }
	
	for ClassName, Value in Config do
		if Object:IsA(ClassName) then
			for _, Value1 in Value do
				if List == nil or table.find(List, Value1) then
					local Property = getProperty(Object, Value1)
					
					if Property ~= nil then
						Data[Value1] = Property
					end
				end
			end
		end
	end
	for _, Tag in Object:GetTags() do
		if string.sub(Tag, 1, 12) == "data-testid=" then
			Data.TestId = string.sub(Tag, 13)
		end
	end
	return Data
end