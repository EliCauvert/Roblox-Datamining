-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.1ms ]]

local Result1 = false
local Success, Result = pcall(function()
	return UserSettings():IsUserFeatureEnabled("UserIsChatTranslationEnabled2")
end)
Result1 = Success and Result
local Players = game:GetService("Players")
local Parent = script.Parent.Parent
local ChatSettingsModule = require(Parent:WaitForChild("ChatSettings"))
local ChatConstantsModule = require(Parent:WaitForChild("ChatConstants"))
local UtilModule = require(script.Parent:WaitForChild("Util"))
local Character = utf8.char(57344)

function IsPlayerVerified(UserId)
	-- upvalues: Players (copy)
	local Player = Players:GetPlayerByUserId(UserId)
	
	if Player then
		local Success, Result = pcall(function()
			-- upvalues: Player (copy)
			return Player.HasVerifiedBadge
		end)
		
		return if Success then Result else false
	else
		return false
	end
end

function AppendVerifiedBadge(Text): string
	-- upvalues: Character (copy)
	return Text .. Character
end

function CreateMessageLabel(p1, OriginalChannel, Callback)
	-- upvalues: ChatSettingsModule (copy), UtilModule (copy), Result1 (ref)
	local FromSpeaker = p1.FromSpeaker
	local SpeakerDisplayName = if ChatSettingsModule.PlayerDisplayNamesEnabled and p1.SpeakerDisplayName then p1.SpeakerDisplayName else FromSpeaker
	
	if IsPlayerVerified(p1.SpeakerUserId) then
		SpeakerDisplayName = AppendVerifiedBadge(SpeakerDisplayName)
	end
	local _ = p1.Message
	local ExtraData = p1.ExtraData or {}
	local _Font = ExtraData.Font or ChatSettingsModule.DefaultFont
	local TextSize = ExtraData.TextSize or ChatSettingsModule.ChatWindowTextSize
	local NameColor = ExtraData.NameColor or ChatSettingsModule.DefaultNameColor
	local ChatColor = ExtraData.ChatColor or ChatSettingsModule.DefaultMessageColor
	local ChannelColor = ExtraData.ChannelColor or ChatColor
	local Tags = ExtraData.Tags or {}
	local Formatted = string.format("[%s]:", SpeakerDisplayName)
	local _ = UtilModule:GetStringTextBounds(Formatted, _Font, TextSize)
	local NewNumberOfSpaces = UtilModule:GetNumberOfSpaces(Formatted, _Font, TextSize) + 1
	local BaseMessage, BaseMessage2 = UtilModule:CreateBaseMessage("", _Font, TextSize, ChatColor)
	local AddNameButtonToBaseMessageResult = UtilModule:AddNameButtonToBaseMessage(BaseMessage2, NameColor, Formatted, FromSpeaker)
	local AddChannelButtonToBaseMessageResult = nil
	local _UDim2 = UDim2.new(0, 0, 0, 0)
	
	if OriginalChannel ~= p1.OriginalChannel then
		local Formatted1 = string.format("{%s}", p1.OriginalChannel)
		AddChannelButtonToBaseMessageResult = UtilModule:AddChannelButtonToBaseMessage(BaseMessage2, ChannelColor, Formatted1, p1.OriginalChannel)
		_UDim2 = UDim2.new(0, AddChannelButtonToBaseMessageResult.Size.X.Offset + UtilModule:GetStringTextBounds(" ", _Font, TextSize).X, 0, 0)
		local NumberOfSpaces: number = UtilModule:GetNumberOfSpaces(Formatted1, _Font, TextSize)
		NewNumberOfSpaces = NewNumberOfSpaces + NumberOfSpaces + 1
	end
	local AddTagLabelToBaseMessageResults = {}
	
	for _, Tag in pairs(Tags) do
		local TagColor = Tag.TagColor or Color3.fromRGB(255, 0, 255)
		local Formatted2 = string.format("[%s] ", Tag.TagText or "???")
		local AddTagLabelToBaseMessageResult = UtilModule:AddTagLabelToBaseMessage(BaseMessage2, TagColor, Formatted2)
		AddTagLabelToBaseMessageResult.Position = _UDim2
		local NumberOfSpaces: number = UtilModule:GetNumberOfSpaces(Formatted2, _Font, TextSize)
		NewNumberOfSpaces += NumberOfSpaces
		_UDim2 += UDim2.new(0, AddTagLabelToBaseMessageResult.Size.X.Offset, 0, 0)
		table.insert(AddTagLabelToBaseMessageResults, AddTagLabelToBaseMessageResult)
	end
	AddNameButtonToBaseMessageResult.Position = _UDim2
	local Flag = false
	local AddTranslationButtonToBaseMessageResult = nil
	
	if Result1 then
		pcall(function()
			-- upvalues: AddTranslationButtonToBaseMessageResult (ref), UtilModule (upval), BaseMessage2 (copy), _UDim2 (ref), AddNameButtonToBaseMessageResult (copy)
			AddTranslationButtonToBaseMessageResult = UtilModule:AddTranslationButtonToBaseMessage(BaseMessage2)
			_UDim2 += UDim2.new(0, AddNameButtonToBaseMessageResult.Size.X.Offset + 2, 0, 0)
			AddTranslationButtonToBaseMessageResult.Position = _UDim2
		end)
	end
	local function useOriginalText(p2)
		-- upvalues: Flag (ref), p1 (copy), BaseMessage2 (copy), UtilModule (upval), NewNumberOfSpaces (ref)
		Flag = false
		
		if p1.IsFiltered then
			BaseMessage2.Text = UtilModule:CreateLeadingSpaces(NewNumberOfSpaces) .. UtilModule:SanitizeForRichText(p2.Message)
		else
			BaseMessage2.Text = UtilModule:CreateLeadingSpaces(NewNumberOfSpaces) .. string.rep("_", p2.MessageLengthUtf8 or p2.MessageLength)
		end
	end
	
	local function useTranslatedText(p2) --[[ Line: 122 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: AddTranslationButtonToBaseMessageResult (ref), NewNumberOfSpaces (ref), Flag (ref), useOriginalText (copy), BaseMessage2 (copy), UtilModule (upval)
		if AddTranslationButtonToBaseMessageResult == nil then return end
		if AddTranslationButtonToBaseMessageResult.Visible == false then
			NewNumberOfSpaces += 6
		end
		AddTranslationButtonToBaseMessageResult.Visible = true
		Flag = true
		
		if p2.TranslatedMessage == "" then
			useOriginalText(p2)
		else
			BaseMessage2.Text = UtilModule:CreateLeadingSpaces(NewNumberOfSpaces) .. UtilModule:SanitizeForRichText(p2.TranslatedMessage)
		end
	end
	
	local function UpdateTextFunction_Chat(p2)
		-- upvalues: p1 (copy), AddTranslationButtonToBaseMessageResult (ref), NewNumberOfSpaces (ref), Flag (ref), useOriginalText (copy), BaseMessage2 (copy), UtilModule (upval)
		p1.TranslatedMessage = p2.TranslatedMessage
		
		if not p2.TranslatedMessage then
			useOriginalText(p2)
			
			return
		end
		if AddTranslationButtonToBaseMessageResult == nil then return end
		if AddTranslationButtonToBaseMessageResult.Visible == false then
			NewNumberOfSpaces += 6
		end
		AddTranslationButtonToBaseMessageResult.Visible = true
		Flag = true
		
		if p2.TranslatedMessage == "" then
			useOriginalText(p2)
		else
			BaseMessage2.Text = UtilModule:CreateLeadingSpaces(NewNumberOfSpaces) .. UtilModule:SanitizeForRichText(p2.TranslatedMessage)
		end
	end
	
	local function UpdateTextFunction(p2)
		-- upvalues: Result1 (upval), p1 (copy), AddTranslationButtonToBaseMessageResult (ref), NewNumberOfSpaces (ref), Flag (ref), useOriginalText (copy), BaseMessage2 (copy), UtilModule (upval)
		if Result1 then
			p1.TranslatedMessage = p2.TranslatedMessage
			
			if not p2.TranslatedMessage then
				useOriginalText(p2)
				
				return
			end
			if AddTranslationButtonToBaseMessageResult == nil then return end
			if AddTranslationButtonToBaseMessageResult.Visible == false then
				NewNumberOfSpaces += 6
			end
			AddTranslationButtonToBaseMessageResult.Visible = true
			Flag = true
			
			if p2.TranslatedMessage == "" then
				useOriginalText(p2)
			else
				BaseMessage2.Text = UtilModule:CreateLeadingSpaces(NewNumberOfSpaces) .. UtilModule:SanitizeForRichText(p2.TranslatedMessage)
			end
		elseif p1.IsFiltered then
			BaseMessage2.Text = UtilModule:CreateLeadingSpaces(NewNumberOfSpaces) .. UtilModule:SanitizeForRichText(p2.Message)
		else
			BaseMessage2.Text = UtilModule:CreateLeadingSpaces(NewNumberOfSpaces) .. string.rep("_", p2.MessageLengthUtf8 or p2.MessageLength)
		end
	end
	
	local function toggleTranslation() --[[ Line: 164 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Flag (ref), p1 (copy), AddTranslationButtonToBaseMessageResult (ref), NewNumberOfSpaces (ref), useOriginalText (copy), BaseMessage2 (copy), UtilModule (upval), Callback (copy), useTranslatedText (copy)
		if Flag or not p1.TranslatedMessage then
			useOriginalText(p1)
		else
			useTranslatedText(p1)
		end
		if Callback then
			Callback()
		end
	end
	
	if Result1 and AddTranslationButtonToBaseMessageResult ~= nil then
		local MouseButton1ClickConnection = AddTranslationButtonToBaseMessageResult.MouseButton1Click:connect(function()
			-- upvalues: Flag (ref), p1 (copy), AddTranslationButtonToBaseMessageResult (ref), NewNumberOfSpaces (ref), useOriginalText (copy), BaseMessage2 (copy), UtilModule (upval), Callback (copy), useTranslatedText (copy), toggleTranslation (copy)
			toggleTranslation()
		end)
		local Connection = nil
		Connection = AddTranslationButtonToBaseMessageResult.Changed:connect(function(p2)
			-- upvalues: MouseButton1ClickConnection (copy), Connection (ref)
			if p2 == "Parent" then
				MouseButton1ClickConnection:Disconnect()
				Connection:Disconnect()
			end
		end)
	end
	UpdateTextFunction(p1)
	
	local function GetHeightFunction(p2)
		-- upvalues: UtilModule (upval), BaseMessage2 (copy), BaseMessage (copy)
		return UtilModule:GetMessageHeight(BaseMessage2, BaseMessage, p2)
	end
	
	local Map = {
		[AddNameButtonToBaseMessageResult] = {
			TextTransparency = { FadedIn = 0, FadedOut = 1 },
			TextStrokeTransparency = { FadedIn = 0.75, FadedOut = 1 }
		}
	}
	
	if Result1 and AddTranslationButtonToBaseMessageResult ~= nil then
		Map[AddTranslationButtonToBaseMessageResult] = { ImageTransparency = { FadedIn = 0, FadedOut = 1 } }
	end
	Map[BaseMessage2] = {
		TextTransparency = { FadedIn = 0, FadedOut = 1 },
		TextStrokeTransparency = { FadedIn = 0.75, FadedOut = 1 }
	}
	
	for i, AddTagLabelToBaseMessageResult in pairs(AddTagLabelToBaseMessageResults) do
		local _ = string.format("Tag%d", i)
		Map[AddTagLabelToBaseMessageResult] = {
			TextTransparency = { FadedIn = 0, FadedOut = 1 },
			TextStrokeTransparency = { FadedIn = 0.75, FadedOut = 1 }
		}
	end
	if AddChannelButtonToBaseMessageResult then
		Map[AddChannelButtonToBaseMessageResult] = {
			TextTransparency = { FadedIn = 0, FadedOut = 1 },
			TextStrokeTransparency = { FadedIn = 0.75, FadedOut = 1 }
		}
	end
	local FadeFunctions, FadeFunctions2, FadeFunctions3 = UtilModule:CreateFadeFunctions(Map)
	
	return {
		[UtilModule.KEY_BASE_FRAME] = BaseMessage,
		[UtilModule.KEY_BASE_MESSAGE] = BaseMessage2,
		[UtilModule.KEY_UPDATE_TEXT_FUNC] = UpdateTextFunction,
		[UtilModule.KEY_GET_HEIGHT] = GetHeightFunction,
		[UtilModule.KEY_FADE_IN] = FadeFunctions,
		[UtilModule.KEY_FADE_OUT] = FadeFunctions2,
		[UtilModule.KEY_UPDATE_ANIMATION] = FadeFunctions3
	}
end

return {
	[UtilModule.KEY_MESSAGE_TYPE] = ChatConstantsModule.MessageTypeDefault,
	[UtilModule.KEY_CREATOR_FUNCTION] = CreateMessageLabel
}