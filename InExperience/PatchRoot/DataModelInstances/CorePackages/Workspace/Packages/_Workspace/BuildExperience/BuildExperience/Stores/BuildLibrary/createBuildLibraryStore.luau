local BuildExperience = script:FindFirstAncestor("BuildExperience")
local SignalsModule = require(BuildExperience.Parent.Signals)
local FFlagBuildExperienceLibraryPolish1204Module = require(BuildExperience.Flags.FFlagBuildExperienceLibraryPolish1204)
local BuildExperienceLibraryImageClasses = game:DefineFastString("BuildExperienceLibraryImageClasses", "Decal,Texture,ImageLabel,ImageButton")
local BuildExperienceLibrarySoundClasses = game:DefineFastString("BuildExperienceLibrarySoundClasses", "Sound")
local BuildExperienceLibraryRoots = game:DefineFastString("BuildExperienceLibraryRoots", "Workspace,ReplicatedStorage,ReplicatedFirst,Lighting,SoundService,StarterGui,StarterPack,StarterPlayer")
local BuildExperienceLibraryDescriptionAttribute = game:DefineFastString("BuildExperienceLibraryDescriptionAttribute", "SemanticDescription")
local config = {
	Decal = "Texture",
	Texture = "Texture",
	ImageLabel = "Image",
	ImageButton = "Image",
	ParticleEmitter = "Texture",
	Beam = "Texture",
	Trail = "Texture"
}
local config1 = { Sound = "SoundId", AudioPlayer = "Asset" }
local config2 = { Model = 1, Image = 2, Sound = 3 }
local config3 = { ["6372755229"] = true }

local function _(Text: string): boolean
	-- upvalues: config3 (copy)
	if string.sub(Text, 1, 11) == "rbxasset://" then
		return true
	else
		local Match: string = string.match(Text, "^rbxassetid://(%d+)$") or string.match(Text, "[?&][iI][dD]=(%d+)")
		
		return Match ~= nil and config3[Match] == true
	end
end

local function parseList(Text: string)
	local List = {}
	
	for i in string.gmatch(Text, "[^,]+") do
		local Match: string? = string.match(i, "^%s*(.-)%s*$")
		
		if Match ~= "" and not table.find(List, Match) then
			table.insert(List, Match)
		end
	end
	return List
end

return function(p1)
	-- upvalues: parseList (copy), BuildExperienceLibraryImageClasses (copy), BuildExperienceLibrarySoundClasses (copy), BuildExperienceLibraryRoots (copy), SignalsModule (copy), config (copy), config1 (copy), FFlagBuildExperienceLibraryPolish1204Module (copy), config3 (copy), BuildExperienceLibraryDescriptionAttribute (copy), config2 (copy)
	local P0 = p1 or game
	local ParseListResult = parseList(BuildExperienceLibraryImageClasses)
	local ParseListResult1 = parseList(BuildExperienceLibrarySoundClasses)
	local ParseListResult2 = parseList(BuildExperienceLibraryRoots)
	local Signal, Signal2 = SignalsModule.createSignal({})
	local self = setmetatable({}, { __mode = "k" })
	local Count = 0
	local Ancestor = nil
	
	local function _(Key)
		-- upvalues: self (copy), Count (ref)
		if self[Key] == nil then
			Count += 1
			self[Key] = `Instance:{Count}`
		end
		return self[Key]
	end
	
	local t = {}
	
	local function sameItems(p2, List): boolean
		if #p2 ~= #List then
			return false
		end
		for i, value in List do
			local v1 = p2[i]
			
			for i1, value1 in value do
				if v1[i1] ~= value1 then
					return false
				end
			end
			for i2 in v1 do
				if value[i2] == nil then
					return false
				end
			end
		end
		return true
	end
	
	return {
		refresh = function()
			-- upvalues: Ancestor (ref), self (copy), Count (ref), ParseListResult2 (copy), P0 (copy), ParseListResult (copy), config (upval), ParseListResult1 (copy), config1 (upval), FFlagBuildExperienceLibraryPolish1204Module (upval), config3 (upval), BuildExperienceLibraryDescriptionAttribute (upval), config2 (upval), sameItems (copy), Signal (copy), t (ref), Signal2 (copy)
			local List = {}
			local t1 = {}
			Ancestor = nil
			
			local function parentFolderId(Parent, Parent1, RootName, Kind): string?
				-- upvalues: self (upval), Count (upval), t1 (copy), List (copy), parentFolderId (copy)
				local Parent2 = Parent.Parent
				while Parent2 ~= nil and Parent2 ~= Parent1 do
					if Parent2.ClassName ~= "Folder" then
						Parent2 = Parent2.Parent
						continue
					end
					local v2 = "%*:%*"
					
					if self[Parent2] == nil then
						Count += 1
						self[Parent2] = `Instance:{Count}`
					end
					local FormatResult: string = v2:format(self[Parent2], Kind)
					
					if not t1[FormatResult] then
						t1[FormatResult] = true
						table.insert(List, {
							className = "Folder",
							id = FormatResult,
							instance = Parent2,
							displayName = Parent2.Name,
							path = Parent2:GetFullName(),
							kind = Kind,
							folderId = parentFolderId(Parent2, Parent1, RootName, Kind),
							rootName = RootName
						})
					end
					return FormatResult
				end
				return nil
			end
			
			for _, RootName in ParseListResult2 do
				local Success, Result = pcall(function()
					-- upvalues: P0 (upval), RootName (copy)
					return P0:GetService(RootName)
				end)
				
				if Success and Result ~= nil then
					if RootName == "Workspace" then
						Ancestor = Result
					end
					local Children = Result:GetChildren()
					local Count1 = 1
					while Count1 <= #Children do
						local Child = Children[Count1]
						Count1 += 1
						local ClassName = Child.ClassName
						
						if ClassName ~= "Model" then
							for _, child in Child:GetChildren() do
								table.insert(Children, child)
							end
						end
						local Entry = if table.find(ParseListResult, ClassName) then config[ClassName] else nil
						local Entry1 = if table.find(ParseListResult1, ClassName) then config1[ClassName] else nil
						local Kind = nil
						
						if ClassName == "Model" then
							Kind = "Model"
						elseif Entry1 == nil then
							if Entry == nil then continue end
							Kind = "Image"
						else
							Kind = "Sound"
							Entry = Entry1
						end
						local Text = if Entry == nil then nil else Child[Entry]
						
						if Text == "" then continue end
						if FFlagBuildExperienceLibraryPolish1204Module and Text ~= nil then
							local v3 = nil
							if string.sub(Text, 1, 11) == "rbxasset://" then
								v3 = true
							else
								local Match: string = string.match(Text, "^rbxassetid://(%d+)$") or string.match(Text, "[?&][iI][dD]=(%d+)")
								v3 = Match ~= nil and config3[Match] == true
							end
							if v3 then continue end
						end
						local Attribute = Child:GetAttribute(BuildExperienceLibraryDescriptionAttribute)
						local t2 = {}
						
						if self[Child] == nil then
							Count += 1
							self[Child] = `Instance:{Count}`
						end
						t2.id = self[Child]
						t2.instance = Child
						t2.displayName = Child.Name
						t2.path = Child:GetFullName()
						t2.className = ClassName
						t2.kind = Kind
						t2.folderId = parentFolderId(Child, Result, RootName, Kind)
						t2.rootName = RootName
						t2.description = if type(Attribute) == "string" and Attribute ~= "" then Attribute else nil
						t2.image = if Kind == "Image" then Text else nil
						t2.soundId = if Kind == "Sound" then Text else nil
						t2.model = if Kind == "Model" then Child else nil
						table.insert(List, t2)
					end
				end
			end
			local t3 = {}
			
			for _, value in List do
				t3[value] = string.lower(value.displayName)
			end
			table.sort(List, function(A, B): boolean
				-- upvalues: config2 (upval), t3 (copy)
				if A.kind == B.kind then
					local Entry = t3[A]
					local Entry1 = t3[B]
					
					return if Entry == Entry1 then if A.path == B.path then A.id < B.id else A.path < B.path else Entry < Entry1
				else
					return config2[A.kind] < config2[B.kind]
				end
			end)
			
			if sameItems(Signal(false), List) then return end
			t = {}
			
			for _, value1 in List do
				t[value1.id] = value1
			end
			Signal2(List)
		end,
		getItems = Signal,
		getItem = function(p3, p4)
			-- upvalues: Signal (copy), t (ref)
			Signal(p3)
			
			return t[p4]
		end,
		resolveWorldItem = function(Parent)
			-- upvalues: self (copy), t (ref), Ancestor (ref)
			local Parent1 = Parent
			local Entry = nil
			while Parent1 ~= nil do
				local SelfEntry = self[Parent1]
				Entry = if SelfEntry == nil then nil else t[SelfEntry]
				
				if Entry ~= nil and Entry.model == Parent1 then
					return if Ancestor == nil or not Parent1:IsDescendantOf(Ancestor) then nil else Entry
				end
				Parent1 = Parent1.Parent
			end
			return nil
		end
	}
end