-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local RenderFunction = require(Parent.Dev.ReactTestingLibrary).render
local BenchmarkUtilsModule = require(Parent.Dev.BenchmarkUtils)
local BenchFileFunction: (any, any) -> () = BenchmarkUtilsModule.benchFile
local BenchmarkWarmFunction = BenchmarkUtilsModule.benchmarkWarm
local BenchmarkInstanceCountFunction = BenchmarkUtilsModule.benchmarkInstanceCount
local ConfigModule = require(ExpChat.Config)
local Helpers = ExpChat.ChatWindow.Helpers
local GetMessageSettingsModule = require(Helpers.getMessageSettings)
local GetMessageTextModule = require(Helpers.getMessageText)
local TranslatedTextMessageV2Module = require(ExpChat.ChatWindow.UI.TranslatedTextMessageV2)
local Properties = {
	FontFace = ConfigModule.ChatWindowFont,
	TextColor3 = ConfigModule.ChatWindowTextColor3,
	TextSize = ConfigModule.ChatWindowTextSize,
	TextStrokeColor3 = ConfigModule.ChatWindowTextStrokeColor,
	TextStrokeTransparency = ConfigModule.ChatWindowTextStrokeTransparency,
	BackgroundColor3 = ConfigModule.ChatWindowBackgroundColor3,
	BackgroundTransparency = ConfigModule.ChatWindowBackgroundTransparency
}

local function createMessageElement(List)
	-- upvalues: GetMessageSettingsModule (copy), Properties (copy), ReactModule (copy), TranslatedTextMessageV2Module (copy), GetMessageTextModule (copy)
	local Config = {
		text = "Sample text chat message text!",
		translation = "Exemple de texte de message de chat !",
		useTranslation = false,
		prefixText = "<font color=\"#FFA500\">PrefixText</font>",
		chatWindowMessageProperties = nil,
		isUserVerified = false,
		isSpatialUIEnabled = false,
		isTrustedConnection = false,
		wasRewritten = false,
		isRewriteWindowOpen = false
	}
	
	if List then
		for i, Value in List do
			Config[i] = Value
		end
	end
	local Message = {
		current = {
			userId = 0,
			messageId = "0",
			text = Config.text,
			translation = Config.translation,
			useTranslation = Config.useTranslation,
			prefixText = Config.prefixText,
			chatWindowMessageProperties = Config.chatWindowMessageProperties
		}
	}
	local MessageSettingsModule = GetMessageSettingsModule(Message.current, Properties)
	
	return ReactModule.createElement(TranslatedTextMessageV2Module, {
		chatWindowSettings = Properties,
		textTransparency = ReactModule.createBinding(0),
		onTextMessageLabelButtonActivated = function() end,
		isSpatialUIEnabled = Config.isSpatialUIEnabled,
		originalBodyText = ReactModule.createBinding(GetMessageTextModule(Message.current.useTranslation, MessageSettingsModule.translation, MessageSettingsModule.text)),
		originalPrefixText = ReactModule.createBinding(MessageSettingsModule.prefixText or ""),
		shouldShowTranslationToggle = ReactModule.createBinding(false),
		bodyTextProperties = ReactModule.createBinding(MessageSettingsModule.bodyTextProperties),
		prefixTextProperties = ReactModule.createBinding(MessageSettingsModule.prefixTextProperties),
		layoutOrder = ReactModule.createBinding(0),
		visible = ReactModule.createBinding(true),
		isUserVerified = ReactModule.createBinding(Config.isUserVerified),
		message = Message,
		isTrustedConnection = ReactModule.createBinding(Config.isTrustedConnection),
		wasRewritten = ReactModule.createBinding(Config.wasRewritten),
		isRewriteWindowOpen = ReactModule.createBinding(Config.isRewriteWindowOpen),
		chatWindowTransparencyBindable = ReactModule.createBinding(0),
		arButtonPadding = ReactModule.createBinding(UDim.new(0, 0))
	})
end

local function messageList(p1)
	-- upvalues: createMessageElement (copy), ReactModule (copy), FoundationModule (copy)
	local T = {}
	
	for i = 1, 50 do
		T[i] = createMessageElement(p1)
	end
	return ReactModule.createElement(FoundationModule.FoundationProvider, { device = "Desktop", colorMode = "Dark" }, {
		List = ReactModule.createElement("Frame", { Size = UDim2.fromScale(1, 1) }, T)
	})
end

local MessageListResult = messageList()
local MessageListResult1 = messageList({ useTranslation = true })
local MessageListResult2 = messageList({ isUserVerified = true })
BenchFileFunction(script, function()
	-- upvalues: BenchmarkWarmFunction (copy), RenderFunction (copy), MessageListResult (copy), MessageListResult1 (copy), MessageListResult2 (copy), BenchmarkInstanceCountFunction (copy)
	BenchmarkWarmFunction(`Render {50} TranslatedTextMessages`, function()
		-- upvalues: RenderFunction (upval), MessageListResult (upval)
		RenderFunction(MessageListResult):unmount()
	end)
	BenchmarkWarmFunction(`Render {50} TranslatedTextMessages with translation`, function()
		-- upvalues: RenderFunction (upval), MessageListResult1 (upval)
		RenderFunction(MessageListResult1):unmount()
	end)
	BenchmarkWarmFunction(`Render {50} TranslatedTextMessages (verified user)`, function()
		-- upvalues: RenderFunction (upval), MessageListResult2 (upval)
		RenderFunction(MessageListResult2):unmount()
	end)
	BenchmarkInstanceCountFunction(`Mount {50} TranslatedTextMessages`, MessageListResult)
end)