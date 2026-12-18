local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local CanonicalJsonModule = require(MomentsCreation.Reframe.Camera.canonicalJson)
local ReframeModesModule = require(MomentsCreation.Reframe.reframeModes)
local CameraSpecModule = {
	PRESET_VERSION = 4,
	MAX_YAW_OFFSET = 180,
	MAX_PITCH_OFFSET = 85
}
local t = {}

for _, mODE in ReframeModesModule.MODES do
	t[mODE.id] = true
end
local t1 = {}

for _, cROP in ReframeModesModule.CROPS do
	t1[cROP] = true
end
local function _(p1): boolean
	return type(p1) == "number" and p1 == p1 and (p1 ~= 1e999 and p1 ~= -1e999)
end

local _ = function(Value: number, MinValue: number, MaxValue: number, p1)
	local IsNotValueMatch: boolean = type(Value) == "number" and Value == Value and (Value ~= 1e999 and Value ~= -1e999)
	
	return if IsNotValueMatch then math.clamp(Value, MinValue, MaxValue) else p1
end

local _ = function(p1): boolean
	return p1 == "action"
end

local function canonicalShot(Mode, Value: number, Value1: number, Value2: number, Enabled)
	-- upvalues: ReframeModesModule (copy), CameraSpecModule (copy)
	if Mode == "action" then
		return {
			start = 0,
			yawOffset = 0,
			pitchOffset = 0,
			reverse = false,
			mode = Mode,
			distance = ReframeModesModule.DEFAULT_DISTANCE
		}
	else
		local DEFAULTDISTANCE = ReframeModesModule.DEFAULT_DISTANCE
		local IsNotValueMatch: boolean = type(Value) == "number" and Value == Value and (Value ~= 1e999 and Value ~= -1e999)
		local Negated = -CameraSpecModule.MAX_YAW_OFFSET
		local MAXYAWOFFSET: number = CameraSpecModule.MAX_YAW_OFFSET
		local IsNotValueMatch1: boolean = type(Value1) == "number" and Value1 == Value1 and (Value1 ~= 1e999 and Value1 ~= -1e999)
		local Negated1 = -CameraSpecModule.MAX_PITCH_OFFSET
		local MAXPITCHOFFSET: number = CameraSpecModule.MAX_PITCH_OFFSET
		local IsNotValueMatch2: boolean = type(Value2) == "number" and Value2 == Value2 and (Value2 ~= 1e999 and Value2 ~= -1e999)
		
		return {
			start = 0,
			mode = Mode,
			distance = if IsNotValueMatch then math.clamp(Value, 0, 1) else DEFAULTDISTANCE,
			yawOffset = if IsNotValueMatch1 then math.clamp(Value1, Negated, MAXYAWOFFSET) else 0,
			pitchOffset = if IsNotValueMatch2 then math.clamp(Value2, Negated1, MAXPITCHOFFSET) else 0,
			reverse = Enabled == true and ReframeModesModule.isReversible(Mode)
		}
	end
end

function CameraSpecModule.fromDraft(Draft, p1)
	-- upvalues: CameraSpecModule (copy), t1 (copy), ReframeModesModule (copy), canonicalShot (copy)
	local P5 = p1 or {}
	local UserId = P5.userId
	
	return {
		presetVersion = CameraSpecModule.PRESET_VERSION,
		aspect = if t1[Draft.crop] then Draft.crop else ReframeModesModule.DEFAULT_DRAFT.crop,
		target = if UserId == nil then nil else { kind = "player", userId = UserId },
		shots = {
			(canonicalShot(Draft.mode, Draft.distance, P5.yawOffset, P5.pitchOffset, Draft.reverse))
		}
	}
end

function CameraSpecModule.toDraft(p1)
	local Shot = p1.shots[1]
	
	return {
		crop = p1.aspect,
		mode = Shot.mode,
		distance = Shot.distance,
		reverse = Shot.reverse
	}
end

function CameraSpecModule.serialize(p1)
	-- upvalues: CanonicalJsonModule (copy)
	local Shots = {}
	
	for i, shot in p1.shots do
		Shots[i] = {
			start = shot.start,
			mode = shot.mode,
			distance = shot.distance,
			yawOffset = shot.yawOffset,
			pitchOffset = shot.pitchOffset,
			reverse = shot.reverse
		}
	end
	local config = {
		presetVersion = p1.presetVersion,
		aspect = p1.aspect,
		shots = Shots
	}
	local Target = p1.target
	
	if Target ~= nil then
		config.target = { kind = Target.kind, userId = Target.userId }
	end
	return CanonicalJsonModule(config)
end

local _ = function(Target)
	if type(Target) ~= "table" then
		return nil
	end
	if Target.kind == "player" then
		local UserId = Target.userId
		
		if type(UserId) == "number" and (UserId == UserId and (UserId ~= 1e999 and UserId ~= -1e999)) then
			return { kind = "player", userId = Target.userId }
		end
	end
	return nil
end

function CameraSpecModule.fromTable(p2)
	-- upvalues: CameraSpecModule (copy), t (copy), t1 (copy), ReframeModesModule (copy), canonicalShot (copy)
	if type(p2) ~= "table" then
		return nil
	end
	if p2.presetVersion ~= CameraSpecModule.PRESET_VERSION or type(p2.shots) ~= "table" then
		return nil
	end
	local Shots = p2.shots
	
	if #Shots ~= 1 or type(Shots[1]) ~= "table" then
		return nil
	end
	local Shot = Shots[1]
	
	if type(Shot.mode) ~= "string" or not t[Shot.mode] then
		return nil
	end
	local config = {
		presetVersion = CameraSpecModule.PRESET_VERSION,
		aspect = if type(p2.aspect) == "string" and t1[p2.aspect] then p2.aspect else ReframeModesModule.DEFAULT_DRAFT.crop
	}
	local Target = p2.target
	local Target1 = nil
	repeat
		if type(Target) ~= "table" then
			Target1 = nil
			break
		end
		if Target.kind == "player" then
			local UserId = Target.userId
			
			if type(UserId) == "number" and (UserId == UserId and (UserId ~= 1e999 and UserId ~= -1e999)) then
				Target1 = { kind = "player", userId = Target.userId }
				break
			end
		end
		Target1 = nil
	until true
	config.target = Target1
	config.shots = {
		(canonicalShot(Shot.mode, Shot.distance, Shot.yawOffset, Shot.pitchOffset, Shot.reverse))
	}
	
	return config
end

function CameraSpecModule.parse(p2, p3)
	-- upvalues: CameraSpecModule (copy)
	if p2 == "" then
		return nil
	else
		local Success, Result = pcall(p3 or function(Input)
			return game:GetService("HttpService"):JSONDecode(Input)
		end, p2)
		
		return if Success then CameraSpecModule.fromTable(Result) else nil
	end
end

return CameraSpecModule