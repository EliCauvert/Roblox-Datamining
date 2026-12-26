-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.7ms ]]

local Parent = script.Parent.Parent
local _ = require(Parent.Enums.ColorMode)
local DeviceModule = require(Parent.Enums.Device)
local ThemeNameModule = require(Parent.Enums.ThemeName)
local _ = require(Parent.Providers.Style.Tokens)
local _ = require(script.Parent.Rules.Types)
local FlagsModule = require(Parent.Utility.Flags)
local DevAssertModule: (any, any) -> () = require(Parent.Utility.devAssert)
local GetGeneratedRulesModule = require(Parent.Utility.getGeneratedRules)
local GetMainGuiModule = require(Parent.Utility.getMainGui)
local GetOverrideAttributesModule = require(script.Parent.getOverrideAttributes)
local ScaleValueModule = require(Parent.Utility.scaleValue)
local Folder = Instance.new("Folder")
Folder.Name = "FoundationStyleSheets" .. game:GetService("HttpService"):GenerateGUID(false)
local MainGuiModule = GetMainGuiModule()
DevAssertModule(MainGuiModule ~= nil, "MainGui not found")
Folder.Parent = MainGuiModule
local T = {}
local T1 = {}
local Flag = false

local function createStyleSheet(ColorMode, Device, Scale, TokenOverrides, ThemeName)
	-- upvalues: DeviceModule (copy), ThemeNameModule (copy), Folder (copy), GetOverrideAttributesModule (copy), GetGeneratedRulesModule (copy)
	local Device1 = Device or DeviceModule.Desktop
	local Scale1 = Scale or 1
	local ThemeName1 = ThemeName or ThemeNameModule.Default
	local StyleSheet = Instance.new("StyleSheet")
	local Text: string = `{ThemeName1}-`
	StyleSheet.Name = if TokenOverrides == nil then `{Text}{ColorMode}-{Device1}-{Scale1}` else `{Text}{ColorMode}-{Device1}-{Scale1}-{tostring(TokenOverrides)}`
	StyleSheet.Parent = Folder
	
	return {
		refCount = 0,
		themeName = ThemeName1,
		colorMode = ColorMode,
		device = Device1,
		scale = Scale1,
		tokenOverrides = TokenOverrides,
		overrideAttributes = GetOverrideAttributesModule(ThemeName1, ColorMode, Device1, TokenOverrides),
		instance = StyleSheet,
		tags = {},
		rules = GetGeneratedRulesModule(ThemeName1, ColorMode, Device1),
		attributes = {}
	}
end

local function createStyleRule(Rule, Tag)
	local Text = "." .. Tag
	local Text1: string = if Rule.modifier == nil then "" else ":" .. Rule.modifier
	local Text2 = Text .. Text1 .. (if Rule.pseudo == nil then "" else " ::" .. Rule.pseudo)
	
	if Rule.pseudoName ~= nil then
		Text2 ..= " #" .. Rule.pseudoName
	end
	if Rule.pseudo ~= nil and Rule.pseudoName == nil then
		Text2 ..= ", " .. Text .. Text1 .. " > " .. Rule.pseudo
	end
	local StyleRule = Instance.new("StyleRule")
	StyleRule.Name = Text2
	StyleRule.Priority = Rule.priority or 1
	StyleRule.Selector = Text2
	StyleRule:SetProperties(Rule.properties)
	
	return StyleRule
end

local function applyAttributes(StyleSheet, Attributes)
	-- upvalues: FlagsModule (copy), ScaleValueModule (copy)
	if not Attributes then return end
	for _, Attribute in Attributes do
		if not StyleSheet.attributes[Attribute.name] then
			local OverrideAttribute = StyleSheet.overrideAttributes[Attribute.name]
			local Value = if OverrideAttribute == nil then Attribute.value else OverrideAttribute
			local Value1 = if FlagsModule.FoundationDisableTokenScaling then Value else ScaleValueModule(Value, StyleSheet.scale)
			StyleSheet.attributes[Attribute.name] = true
			StyleSheet.instance:SetAttribute(Attribute.name, Value1)
		end
	end
end

local function addRegisteredStyleSheetTags(StyleSheet, List)
	-- upvalues: createStyleRule (copy), applyAttributes (copy)
	for _, Value in List do
		if not StyleSheet.tags[Value] then
			local Rule = StyleSheet.rules[Value]
			
			if Rule then
				createStyleRule(Rule, Value).Parent = StyleSheet.instance
				applyAttributes(StyleSheet, Rule.attributes)
				
				if Rule.children then
					for _, Child in Rule.children do
						createStyleRule(Child, Child.tag).Parent = StyleSheet.instance
						applyAttributes(StyleSheet, Child.attributes)
					end
				end
				StyleSheet.tags[Value] = true
			end
		end
	end
end

local function resolveStyleSheet(ColorMode, p1, p2, TokenOverrides, p3)
	-- upvalues: DeviceModule (copy), ThemeNameModule (copy), T (copy), T1 (copy), createStyleSheet (copy)
	local p4 = p1 or DeviceModule.Desktop
	local p5 = p2 or 1
	local p6 = p3 or ThemeNameModule.Default
	
	for i, StyleSheet in T do
		if StyleSheet.themeName == p6 and StyleSheet.colorMode == ColorMode and StyleSheet.device == p4 and StyleSheet.scale == p5 and StyleSheet.tokenOverrides == TokenOverrides then
			T1[i] = nil
			
			return i
		end
	end
	local StyleSheet1 = createStyleSheet(ColorMode, p4, p5, TokenOverrides, p6)
	T[StyleSheet1.instance] = StyleSheet1
	
	return StyleSheet1.instance
end

local function destroyStyleSheet(Key)
	-- upvalues: T (copy)
	local Entry = T[Key]
	
	if not (Entry == nil or Entry.refCount > 0) then
		T[Key] = nil
		Key:Destroy()
	end
end

local function flushPendingCleanup()
	-- upvalues: Flag (ref), T1 (copy), T (copy)
	Flag = false
	
	for i in T1 do
		T1[i] = nil
		local Entry = T[i]
		
		if not (Entry == nil or Entry.refCount > 0) then
			T[i] = nil
			i:Destroy()
		end
	end
end

local function scheduleCleanup(Key)
	-- upvalues: T1 (copy), Flag (ref), flushPendingCleanup (copy)
	T1[Key] = true
	
	if not Flag then
		Flag = true
		task.delay(5, flushPendingCleanup)
	end
end

return {
	resolveStyleSheet = resolveStyleSheet,
	getStyleSheet = function(ColorMode, p7, p8, TokenOverrides, p9)
		-- upvalues: resolveStyleSheet (copy), T (copy), T1 (copy)
		local ResolveStyleSheetResult = resolveStyleSheet(ColorMode, p7, p8, TokenOverrides, p9)
		local Entry = T[ResolveStyleSheetResult]
		
		if Entry == nil then
			return ResolveStyleSheetResult
		else
			Entry.refCount += 1
			T1[ResolveStyleSheetResult] = nil
			
			return ResolveStyleSheetResult
		end
	end,
	addStyleTags = function(p7, p8)
		-- upvalues: T (copy), addRegisteredStyleSheetTags (copy)
		local Entry = T[p7]
		
		if not Entry then
			error("StyleSheet not found in registry")
		end
		addRegisteredStyleSheetTags(Entry, p8)
	end,
	acquireStyleSheet = function(Key)
		-- upvalues: T (copy), T1 (copy)
		local Entry = T[Key]
		
		if Entry ~= nil then
			Entry.refCount += 1
			T1[Key] = nil
		end
	end,
	releaseStyleSheet = function(Key)
		-- upvalues: T (copy), T1 (copy), Flag (ref), flushPendingCleanup (copy)
		local Entry = T[Key]
		
		if Entry == nil or Entry.refCount == 0 then return end
		Entry.refCount -= 1
		
		if Entry.refCount == 0 then
			T1[Key] = true
			
			if Flag then return end
			Flag = true
			task.delay(5, flushPendingCleanup)
		end
	end,
	flushPendingCleanup = flushPendingCleanup
}