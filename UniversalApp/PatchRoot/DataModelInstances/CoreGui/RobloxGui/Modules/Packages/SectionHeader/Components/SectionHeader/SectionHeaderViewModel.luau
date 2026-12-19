local Parent = script:FindFirstAncestor("Components").Parent.Parent
local HeightFunction = require(Parent.LayoutCore.textLinesHeight).height
local GetInputStoreModule = require(Parent.Adaptivity.Input.getInputStore)
local GetStoreModule = require(Parent.DesignTokens.getStore)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local CreateLazyTooltipModule = require(Parent.Tooltip.createLazyTooltip)
local RegisterTooltipAnchorModule = require(Parent.Tooltip.registerTooltipAnchor)

local function _()
	local v1 = nil
	local Config = nil
	
	return function(SubtitleColor)
		-- upvalues: Config (ref), v1 (ref)
		if typeof(SubtitleColor) ~= "Color3" then
			return SubtitleColor
		end
		if Config == nil or v1 ~= SubtitleColor then
			v1 = SubtitleColor
			Config = { Transparency = 0, Color3 = SubtitleColor }
		end
		return Config
	end
end

return function(p1)
	-- upvalues: GetInputStoreModule (copy), GetRuntimeHostFunction (copy), CreateLazyTooltipModule (copy), RegisterTooltipAnchorModule (copy), GetStoreModule (copy), HeightFunction (copy)
	local GetPreferredInputFunction = GetInputStoreModule().getPreferredInput
	local DisplayStore = GetRuntimeHostFunction().getDisplayStore()
	
	local function _(p2): boolean
		-- upvalues: p1 (copy), GetPreferredInputFunction (copy)
		return p1.inputs(p2).allowInteractionForDirectionalInput == true or GetPreferredInputFunction(p2) ~= "Directional"
	end
	
	local function isTitleInteractable(p2): boolean
		-- upvalues: p1 (copy), GetPreferredInputFunction (copy)
		return (p1.inputs(p2).allowInteractionForDirectionalInput == true or GetPreferredInputFunction(p2) ~= "Directional") and p1.inputs(p2).onTitleActivated ~= nil
	end
	
	local function hasInfoIcon(p2): boolean
		-- upvalues: p1 (copy), GetPreferredInputFunction (copy)
		return p1.inputs(p2).infoText ~= nil and (p1.inputs(p2).allowInteractionForDirectionalInput == true or GetPreferredInputFunction(p2) ~= "Directional")
	end
	
	local AnchorRef = nil
	local LazyTooltipModule, LazyTooltipModule2 = CreateLazyTooltipModule(p1, function(p2)
		-- upvalues: p1 (copy), AnchorRef (ref)
		return {
			title = "",
			side = "Bottom",
			hoverDelay = 0.2,
			text = p1.inputs(p2).infoText or "",
			anchorRef = AnchorRef
		}
	end)
	
	local function infoTooltip(p2)
		-- upvalues: p1 (copy), GetPreferredInputFunction (copy), LazyTooltipModule (copy)
		local IsAllowInteractionForDirectionalInput: boolean = p1.inputs(p2).infoText ~= nil and (p1.inputs(p2).allowInteractionForDirectionalInput == true or GetPreferredInputFunction(p2) ~= "Directional")
		
		return if IsAllowInteractionForDirectionalInput then LazyTooltipModule(p2) else nil
	end
	
	local function toggleInfo(p2)
		-- upvalues: LazyTooltipModule2 (copy)
		LazyTooltipModule2("toggle", p2)
	end
	
	local v1 = nil
	
	local function onInfoAnchorRef(Current)
		-- upvalues: AnchorRef (ref), p1 (copy), RegisterTooltipAnchorModule (upval), toggleInfo (copy), LazyTooltipModule (copy), LazyTooltipModule2 (copy), v1 (ref)
		local AnchorRef1 = AnchorRef
		
		if AnchorRef1 == nil then
			if Current == nil then return end
			local config = { current = nil }
			AnchorRef = config
			config.current = Current
			p1.whileAttached(function(p2)
				-- upvalues: RegisterTooltipAnchorModule (upval), toggleInfo (upval), LazyTooltipModule (upval), LazyTooltipModule2 (upval), v1 (upval), AnchorRef (upval)
				local Connection = nil
				local Callback: (() -> ())? = nil
				
				local function _()
					-- upvalues: Connection (ref), Callback (ref)
					if Connection ~= nil then
						Connection:Disconnect()
						Connection = nil
					end
					if Callback ~= nil then
						Callback()
						Callback = nil
					end
				end
				
				local function follow(Current)
					-- upvalues: Connection (ref), Callback (ref), RegisterTooltipAnchorModule (upval), toggleInfo (upval), LazyTooltipModule (upval), LazyTooltipModule2 (upval)
					if Connection ~= nil then
						Connection:Disconnect()
						Connection = nil
					end
					if Callback ~= nil then
						Callback()
						Callback = nil
					end
					if Current == nil then return end
					Callback = RegisterTooltipAnchorModule(Current, toggleInfo)
					
					if LazyTooltipModule(false) ~= nil then return end
					if Current.GuiState == Enum.GuiState.Hover then
						LazyTooltipModule2("hover")
						
						return
					else
						Connection = Current:GetPropertyChangedSignal("GuiState"):Connect(function()
							-- upvalues: Current (copy), Connection (upval), LazyTooltipModule2 (upval)
							if Current.GuiState == Enum.GuiState.Hover then
								local Connection1 = Connection
								Connection = nil
								
								if Connection1 ~= nil then
									Connection1:Disconnect()
								end
								LazyTooltipModule2("hover")
							end
						end)
					end
				end
				
				v1 = follow
				follow(AnchorRef.current)
				p2.onDispose(function()
					-- upvalues: v1 (upval), Connection (ref), Callback (ref)
					v1 = nil
					
					if Connection ~= nil then
						Connection:Disconnect()
						Connection = nil
					end
					if Callback ~= nil then
						Callback()
						Callback = nil
					end
				end)
			end)
		else
			AnchorRef1.current = Current
			local Callback: (any) -> () = v1
			
			if Callback ~= nil then
				Callback(Current)
			end
		end
		if Current == nil then
			LazyTooltipModule2("unmount")
		end
	end
	
	local StoreModule = GetStoreModule()
	
	local _ = function(p2): boolean
		-- upvalues: p1 (copy), GetPreferredInputFunction (copy)
		return (p1.inputs(p2).allowInteractionForDirectionalInput == true or GetPreferredInputFunction(p2) ~= "Directional") and ((if p1.inputs(p2).allowInteractionForDirectionalInput == true then p1.inputs(p2).onTitleActivated ~= nil elseif GetPreferredInputFunction(p2) ~= "Directional" then p1.inputs(p2).onTitleActivated ~= nil else GetPreferredInputFunction(p2) ~= "Directional") or p1.inputs(p2).onSubtitleActivated ~= nil)
	end
	
	local v2 = nil
	local Config = nil
	
	local function v23(SubtitleColor)
		-- upvalues: Config (ref), v2 (ref)
		if typeof(SubtitleColor) ~= "Color3" then
			return SubtitleColor
		end
		if Config == nil or v2 ~= SubtitleColor then
			v2 = SubtitleColor
			Config = { Transparency = 0, Color3 = SubtitleColor }
		end
		return Config
	end
	
	local v3 = nil
	local Config1 = nil
	
	local function v26(SubtitleColor)
		-- upvalues: Config1 (ref), v3 (ref)
		if typeof(SubtitleColor) ~= "Color3" then
			return SubtitleColor
		end
		if Config1 == nil or v3 ~= SubtitleColor then
			v3 = SubtitleColor
			Config1 = { Transparency = 0, Color3 = SubtitleColor }
		end
		return Config1
	end
	
	local function titleRow(p2)
		-- upvalues: p1 (copy), StoreModule (copy), v23 (copy), GetPreferredInputFunction (copy), HeightFunction (upval), DisplayStore (copy)
		local InputsResult = p1.inputs(p2)
		local TitleText = InputsResult.titleText
		
		if TitleText == nil or TitleText == "" then
			return nil
		else
			local Tokens = StoreModule.getTokens(p2)
			local IconColor = v23(InputsResult.titleColor or Tokens.Color.Content.Emphasis)
			local TitleFontStyle = InputsResult.titleFontStyle or Tokens.Typography.HeadingSmall
			local TitleGap = InputsResult.titleGap or Tokens.Gap.XXSmall
			local IsAllowInteractionForDirectionalInput: boolean = p1.inputs(p2).allowInteractionForDirectionalInput == true or GetPreferredInputFunction(p2) ~= "Directional"
			
			return {
				testId = "--section-header-title",
				gap = TitleGap,
				text = TitleText,
				fontStyle = TitleFontStyle,
				textColor = IconColor,
				textFlexMode = Enum.UIFlexMode.Shrink,
				icon = if IsAllowInteractionForDirectionalInput then InputsResult.titleIcon else nil,
				iconWidth = InputsResult.titleIconWidth or Tokens.Size.Size_600,
				iconColor = IconColor,
				height = HeightFunction(TitleFontStyle, 1, DisplayStore.getTextSizeOffset(p2))
			}
		end
	end
	
	local function forwardOnSubtitleActivated(p2)
		-- upvalues: p1 (copy)
		local OnSubtitleActivatedFunction: (any) -> () = p1.peekInputs().onSubtitleActivated
		
		if OnSubtitleActivatedFunction then
			OnSubtitleActivatedFunction(p2)
		end
	end
	
	local function forwardOnTitleActivated(p2)
		-- upvalues: p1 (copy)
		local OnTitleActivatedFunction: (any) -> () = p1.peekInputs().onTitleActivated
		
		if OnTitleActivatedFunction then
			OnTitleActivatedFunction(p2)
		end
	end
	
	local function subtitleRow(p2)
		-- upvalues: p1 (copy), StoreModule (copy), v26 (copy), GetPreferredInputFunction (copy), forwardOnSubtitleActivated (copy), forwardOnTitleActivated (copy), HeightFunction (upval), DisplayStore (copy)
		local InputsResult = p1.inputs(p2)
		local SubtitleText = InputsResult.subtitleText
		
		if SubtitleText == nil or SubtitleText == "" then
			return nil
		else
			local Tokens = StoreModule.getTokens(p2)
			local IconColor = v26(InputsResult.subtitleColor or Tokens.Color.Content.Default)
			local SubtitleFontStyle = InputsResult.subtitleFontStyle or Tokens.Typography.BodyMedium
			local HasOnTitleActivated: boolean = if p1.inputs(p2).allowInteractionForDirectionalInput == true then (if p1.inputs(p2).allowInteractionForDirectionalInput == true then p1.inputs(p2).onTitleActivated ~= nil elseif GetPreferredInputFunction(p2) ~= "Directional" then p1.inputs(p2).onTitleActivated ~= nil else GetPreferredInputFunction(p2) ~= "Directional") or p1.inputs(p2).onSubtitleActivated ~= nil else GetPreferredInputFunction(p2) ~= "Directional" and ((if p1.inputs(p2).allowInteractionForDirectionalInput == true then p1.inputs(p2).onTitleActivated ~= nil elseif GetPreferredInputFunction(p2) ~= "Directional" then p1.inputs(p2).onTitleActivated ~= nil else GetPreferredInputFunction(p2) ~= "Directional") or p1.inputs(p2).onSubtitleActivated ~= nil)
			local SubtitleGap = InputsResult.subtitleGap or Tokens.Gap.XXSmall
			local IsAllowInteractionForDirectionalInput: boolean = p1.inputs(p2).allowInteractionForDirectionalInput == true or GetPreferredInputFunction(p2) ~= "Directional"
			
			return {
				testId = "--section-header-subtitle",
				onActivated = if HasOnTitleActivated then if p1.inputs(p2).onSubtitleActivated == nil then if p1.inputs(p2).onTitleActivated == nil then nil else forwardOnTitleActivated else forwardOnSubtitleActivated else nil,
				gap = SubtitleGap,
				text = SubtitleText,
				isRichText = InputsResult.isSubtitleRichText,
				fontStyle = SubtitleFontStyle,
				textColor = IconColor,
				textFlexMode = Enum.UIFlexMode.Shrink,
				icon = if IsAllowInteractionForDirectionalInput then InputsResult.subtitleIcon else nil,
				iconWidth = InputsResult.subtitleIconWidth or Tokens.Size.Size_400,
				iconColor = IconColor,
				height = HeightFunction(SubtitleFontStyle, 1, DisplayStore.getTextSizeOffset(p2))
			}
		end
	end
	
	return {
		estimatedListHeight = function(p2)
			-- upvalues: p1 (copy), StoreModule (copy), titleRow (copy), subtitleRow (copy), GetPreferredInputFunction (copy)
			local InputsResult = p1.inputs(p2)
			
			if InputsResult.size ~= nil or InputsResult.automaticSize ~= nil then
				return nil
			end
			local Tokens = StoreModule.getTokens(p2)
			local TitleRowResult = titleRow(p2)
			local SubtitleRowResult = subtitleRow(p2)
			local Height = if TitleRowResult == nil then 0 else TitleRowResult.height
			
			if SubtitleRowResult ~= nil then
				Height += (if TitleRowResult == nil then 0 else InputsResult.verticalGap or Tokens.Gap.XXSmall) + SubtitleRowResult.height
			end
			local IsAllowInteractionForDirectionalInput: boolean = p1.inputs(p2).infoText ~= nil and (p1.inputs(p2).allowInteractionForDirectionalInput == true or GetPreferredInputFunction(p2) ~= "Directional")
			
			return if IsAllowInteractionForDirectionalInput then math.max(Height, Tokens.Size.Size_700) else Height
		end,
		content = function(p2)
			-- upvalues: p1 (copy)
			local InputsResult = p1.inputs(p2)
			
			return {
				position = InputsResult.position,
				size = InputsResult.size,
				automaticSize = InputsResult.automaticSize,
				layoutOrder = InputsResult.layoutOrder,
				zIndex = InputsResult.zIndex,
				onTitleActivated = InputsResult.onTitleActivated,
				verticalGap = InputsResult.verticalGap,
				sideGap = InputsResult.sideGap,
				iconAlign = InputsResult.iconAlign
			}
		end,
		isTitleInteractable = isTitleInteractable,
		hasInfoIcon = hasInfoIcon,
		infoTooltip = infoTooltip,
		onInfoIconActivated = function(p2)
			-- upvalues: p1 (copy)
			local OnInfoIconActivatedFunction: (any) -> () = p1.peekInputs().onInfoIconActivated
			
			if OnInfoIconActivatedFunction then
				OnInfoIconActivatedFunction(p2)
			end
		end,
		onInfoAnchorRef = onInfoAnchorRef,
		rootTag = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).tag
		end,
		titleRow = titleRow,
		subtitleRow = subtitleRow
	}
end