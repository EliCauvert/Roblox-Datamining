-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local Parent = script.Parent.Parent.Parent
local Parent1 = Parent.Parent
local RoduxModule = require(Parent1.Rodux)
local LlamaModule = require(Parent1.llama)
local Actions = Parent.Actions
local AliasUpdatedModule = require(Actions.AliasUpdated)
local AliasRemovedModule = require(Actions.AliasRemoved)
local ReceivedCanShowUserAliasModule = require(Actions.ReceivedCanShowUserAlias)
local _ = require(Parent.RoduxAliasesTypes)

local function addUserIdsToState(p1, TargetUserTags) --[[ Line: 17 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: LlamaModule (copy)
	return LlamaModule.Dictionary.join(p1, TargetUserTags)
end

local function addUsersIdsToInternalState(p1, TargetUserTags)
	-- upvalues: LlamaModule (copy), addUserIdsToState (copy)
	return addUserIdsToState(p1, {
		_INTERNAL_HIDDEN_DATA = LlamaModule.Dictionary.join(p1._INTERNAL_HIDDEN_DATA, TargetUserTags)
	})
end

local Flags = { ShowUserAlias = true }

return function(p1)
	-- upvalues: RoduxModule (copy), Flags (copy), AliasUpdatedModule (copy), addUserIdsToState (copy), addUsersIdsToInternalState (copy), AliasRemovedModule (copy), LlamaModule (copy), ReceivedCanShowUserAliasModule (copy)
	local AliasNetworking = p1.aliasNetworking
	
	return RoduxModule.createReducer(Flags, {
		[AliasUpdatedModule.name] = function(p2, p3)
			-- upvalues: addUserIdsToState (upval), addUsersIdsToInternalState (upval)
			assert(type(p3.payload.userId) == "string", "Expected userId to be a string")
			assert(type(p3.payload.newAlias) == "string", "Expected newAlias to be a string")
			local Map = { [p3.payload.userId] = p3.payload.newAlias }
			
			if p2.ShowUserAlias or p2.ShowUserAlias == nil then
				return addUserIdsToState(p2, Map)
			else
				return addUsersIdsToInternalState(p2, Map)
			end
		end,
		[AliasRemovedModule.name] = function(p2, p3)
			-- upvalues: LlamaModule (upval), addUserIdsToState (upval), addUsersIdsToInternalState (upval)
			assert(type(p3.payload.userId) == "string", "Expected userId to be a string")
			local Map = { [p3.payload.userId] = LlamaModule.None }
			
			if p2.ShowUserAlias or p2.ShowUserAlias == nil then
				return addUserIdsToState(p2, Map)
			else
				return addUsersIdsToInternalState(p2, Map)
			end
		end,
		[ReceivedCanShowUserAliasModule.name] = function(p2, p3)
			-- upvalues: LlamaModule (upval)
			assert(type(p3.payload.showUserAlias) == "boolean", "Expected showUserAlias to be a boolean")
			
			if p3.payload.showUserAlias == p2.ShowUserAlias then
				return p2
			elseif p3.payload.showUserAlias then
				return LlamaModule.Dictionary.join(p2._INTERNAL_HIDDEN_DATA or {}, {
					ShowUserAlias = p3.payload.showUserAlias,
					_INTERNAL_HIDDEN_DATA = LlamaModule.None
				})
			else
				return {
					ShowUserAlias = p3.payload.showUserAlias,
					_INTERNAL_HIDDEN_DATA = LlamaModule.Dictionary.join(p2, {
						ShowUserAlias = LlamaModule.None,
						_INTERNAL_HIDDEN_DATA = LlamaModule.None
					})
				}
			end
		end,
		[AliasNetworking.GetTagsFromUserIds.Succeeded.name] = function(p2, p3)
			-- upvalues: addUserIdsToState (upval), addUsersIdsToInternalState (upval)
			local TargetUserTags = {}
			
			for _, Value in ipairs(p3.responseBody) do
				TargetUserTags[tostring(Value.targetUserId)] = Value.targetUserTag
			end
			if p2.ShowUserAlias or p2.ShowUserAlias == nil then
				return addUserIdsToState(p2, TargetUserTags)
			else
				return addUsersIdsToInternalState(p2, TargetUserTags)
			end
		end,
		[AliasNetworking.SetUserTag.Succeeded.name] = function(p4, p5)
			-- upvalues: LlamaModule (upval)
			return LlamaModule.Dictionary.join(p4, {
				[tostring(p5.postBody.targetUserId)] = p5.postBody.userTag
			})
		end
	})
end