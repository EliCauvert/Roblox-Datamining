-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.3ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local SignalsModule = require(BuildExperience.Parent.Signals)
local FFlagBuildExperienceLibraryPolish1204Module = require(BuildExperience.Flags.FFlagBuildExperienceLibraryPolish1204)
local BuildExperienceLibraryImageClasses = game:DefineFastString("BuildExperienceLibraryImageClasses", "Decal,Texture,ImageLabel,ImageButton")
local BuildExperienceLibrarySoundClasses = game:DefineFastString("BuildExperienceLibrarySoundClasses", "Sound")
local BuildExperienceLibraryRoots = game:DefineFastString("BuildExperienceLibraryRoots", "Workspace,ReplicatedStorage,ReplicatedFirst,Lighting,SoundService,StarterGui,StarterPack,StarterPlayer")
local BuildExperienceLibraryDescriptionAttribute = game:DefineFastString("BuildExperienceLibraryDescriptionAttribute", "SemanticDescription")
local Config = {
	Decal = "Texture",
	Texture = "Texture",
	ImageLabel = "Image",
	ImageButton = "Image",
	ParticleEmitter = "Texture",
	Beam = "Texture",
	Trail = "Texture"
}
local Config1 = { Sound = "SoundId", AudioPlayer = "Asset" }
local Config2 = { Model = 1, Image = 2, Sound = 3 }
local Map = { ["6372755229"] = true }

local function isSystemMedia(Text: string): boolean --[[ Line: 59 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Map (copy)
	if string.sub(Text, 1, 11) == "rbxasset://" then
		return true
	else
		local Match: string = string.match(Text, "^rbxassetid://(%d+)$") or string.match(Text, "[?&][iI][dD]=(%d+)")
		
		return Match ~= nil and Map[Match] == true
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
	-- upvalues: parseList (copy), BuildExperienceLibraryImageClasses (copy), BuildExperienceLibrarySoundClasses (copy), BuildExperienceLibraryRoots (copy), SignalsModule (copy), Config (copy), Config1 (copy), FFlagBuildExperienceLibraryPolish1204Module (copy), Map (copy), BuildExperienceLibraryDescriptionAttribute (copy), Config2 (copy), isSystemMedia (copy)
	local p2 = p1 or game
	local ParseListResult = parseList(BuildExperienceLibraryImageClasses)
	local ParseListResult1 = parseList(BuildExperienceLibrarySoundClasses)
	local ParseListResult2 = parseList(BuildExperienceLibraryRoots)
	local Signal, Signal2 = SignalsModule.createSignal({})
	local Meta = setmetatable({}, { __mode = "k" })
	local Count = 0
	local Ancestor = nil
	
	local function getId(Parent) --[[ Line: 87 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Meta (copy), Count (ref)
		if Meta[Parent] == nil then
			Count += 1
			Meta[Parent] = `Instance:{Count}`
		end
		return Meta[Parent]
	end
	
	local T = {}
	
	local function sameItems(p3, List): boolean
		if #p3 ~= #List then
			return false
		end
		for i, Value in List do
			local v1 = p3[i]
			
			for i1, Value1 in Value do
				if v1[i1] ~= Value1 then
					return false
				end
			end
			for i2 in v1 do
				if Value[i2] == nil then
					return false
				end
			end
		end
		return true
	end
	
	return {
		refresh = function()
			-- upvalues: Ancestor (ref), Meta (copy), Count (ref), ParseListResult2 (copy), p2 (copy), ParseListResult (copy), Config (upval), ParseListResult1 (copy), Config1 (upval), FFlagBuildExperienceLibraryPolish1204Module (upval), Map (upval), BuildExperienceLibraryDescriptionAttribute (upval), Config2 (upval), sameItems (copy), Signal (copy), T (ref), Signal2 (copy), getId (copy), isSystemMedia (upval)
			local List = {}
			local T1 = {}
			Ancestor = nil
			
			local function parentFolderId(Parent, Parent1, RootName, Kind): string?
				-- upvalues: Meta (upval), Count (upval), T1 (copy), List (copy), parentFolderId (copy), getId (upval)
				local Parent2 = Parent.Parent
				while Parent2 ~= nil and Parent2 ~= Parent1 do
					if Parent2.ClassName ~= "Folder" then
						Parent2 = Parent2.Parent
						continue
					end
					local Str = "%*:%*"
					local FormatResult: string = Str:format(getId(Parent2), Kind)
					
					if not T1[FormatResult] then
						T1[FormatResult] = true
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
					-- upvalues: p2 (upval), RootName (copy)
					return p2:GetService(RootName)
				end)
				
				if Success and Result ~= nil then
					if RootName == "Workspace" then
						Ancestor = Result
					end
					local Children = Result:GetChildren()
					local Index = 1
					while Index <= #Children do
						local Child = Children[Index]
						Index += 1
						local ClassName = Child.ClassName
						
						if ClassName ~= "Model" then
							for _, Child1 in Child:GetChildren() do
								table.insert(Children, Child1)
							end
						end
						local Setting = if table.find(ParseListResult, ClassName) then Config[ClassName] else nil
						local Setting1 = if table.find(ParseListResult1, ClassName) then Config1[ClassName] else nil
						local Kind = nil
						
						if ClassName == "Model" then
							Kind = "Model"
						elseif Setting1 == nil then
							if Setting == nil then continue end
							Kind = "Image"
						else
							Kind = "Sound"
							Setting = Setting1
						end
						local ChildEntry = if Setting == nil then nil else Child[Setting]
						
						if ChildEntry == "" then continue end
						if FFlagBuildExperienceLibraryPolish1204Module and ChildEntry ~= nil then
							local IsSystemMedia: boolean = isSystemMedia(ChildEntry)
							if IsSystemMedia then continue end
						end
						local Attribute = Child:GetAttribute(BuildExperienceLibraryDescriptionAttribute)
						local T2 = {}
						T2.id = getId(Child)
						T2.instance = Child
						T2.displayName = Child.Name
						T2.path = Child:GetFullName()
						T2.className = ClassName
						T2.kind = Kind
						T2.folderId = parentFolderId(Child, Result, RootName, Kind)
						T2.rootName = RootName
						T2.description = if type(Attribute) == "string" and Attribute ~= "" then Attribute else nil
						T2.image = if Kind == "Image" then ChildEntry else nil
						T2.soundId = if Kind == "Sound" then ChildEntry else nil
						T2.model = if Kind == "Model" then Child else nil
						table.insert(List, T2)
					end
				end
			end
			local T3 = {}
			
			for _, Value in List do
				T3[Value] = string.lower(Value.displayName)
			end
			table.sort(List, function(A, B): boolean
				-- upvalues: Config2 (upval), T3 (copy)
				if A.kind == B.kind then
					local Entry = T3[A]
					local Entry1 = T3[B]
					
					return if Entry == Entry1 then if A.path == B.path then A.id < B.id else A.path < B.path else Entry < Entry1
				else
					return Config2[A.kind] < Config2[B.kind]
				end
			end)
			
			if sameItems(Signal(false), List) then return end
			T = {}
			
			for _, Value1 in List do
				T[Value1.id] = Value1
			end
			Signal2(List)
		end,
		getItems = Signal,
		getItem = function(p4, p5)
			-- upvalues: Signal (copy), T (ref)
			Signal(p4)
			
			return T[p5]
		end,
		resolveWorldItem = function(Parent)
			-- upvalues: Meta (copy), T (ref), Ancestor (ref)
			local Parent1 = Parent
			local Entry1 = nil
			while Parent1 ~= nil do
				local Entry = Meta[Parent1]
				Entry1 = if Entry == nil then nil else T[Entry]
				
				if Entry1 ~= nil and Entry1.model == Parent1 then
					return if Ancestor == nil or not Parent1:IsDescendantOf(Ancestor) then nil else Entry1
				end
				Parent1 = Parent1.Parent
			end
			return nil
		end
	}
end