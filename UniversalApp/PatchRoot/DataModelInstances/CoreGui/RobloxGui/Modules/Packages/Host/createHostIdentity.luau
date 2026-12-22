local SignalsModule = require(script:FindFirstAncestor("Host").Parent.Signals)

local function _(p1, p2): boolean
	return p1.username ~= p2.username or (p1.displayName ~= p2.displayName or (p1.membershipType ~= p2.membershipType or (p1.isUnder13 ~= p2.isUnder13 or p1.hasRobloxSubscription ~= p2.hasRobloxSubscription))) or p1.countryCode ~= p2.countryCode
end

local _ = function(p1): boolean
	return p1.userId >= 1 and p1.userId % 1 == 0
end

return function(p1, p2)
	-- upvalues: SignalsModule (copy)
	local function _(p3)
		-- upvalues: p1 (copy)
		pcall(p1.log, p3)
	end
	
	if p2.state == "signedIn" and p2.cachedUser == nil then
		pcall(p1.log, "createHostIdentity: a signedIn launch has no cached user, starting signedOut")
		p2 = { state = "signedOut", cachedUser = nil }
	end
	local CachedUser = if p2.state == "signedOut" then nil else p2.cachedUser
	local Signal, Signal2 = SignalsModule.createSignal({
		state = p2.state,
		user = if p2.state == "signedIn" then p2.cachedUser else nil
	})
	local Flag = false
	
	local _ = function(State, User)
		-- upvalues: Flag (ref), Signal2 (copy), p1 (copy)
		local Flag1: boolean = Flag
		Flag = true
		local Success, Result = pcall(Signal2, { state = State, user = User })
		Flag = Flag1
		
		if not Success then
			pcall(p1.log, `a reader failed on the {State} write: {Result}`)
		end
	end
	
	local _ = function(Value)
		-- upvalues: CachedUser (ref), Flag (ref), Signal2 (copy), p1 (copy)
		CachedUser = Value
		local Flag1: boolean = Flag
		Flag = true
		local Success, Result = pcall(Signal2, { state = "signedIn", user = Value })
		Flag = Flag1
		
		if not Success then
			pcall(p1.log, `a reader failed on the signedIn write: {Result}`)
		end
	end
	
	local function signInInPlace(p3)
		-- upvalues: p1 (copy), CachedUser (ref), Flag (ref), Signal2 (copy)
		local User = p3.user
		p1.setLocalPlayer(User)
		p1.writeCachedUser(User)
		p1.initializeUserLayers(User.userId)
		p1.flush()
		CachedUser = User
		local Flag1: boolean = Flag
		Flag = true
		local Success, Result = pcall(Signal2, { state = "signedIn", user = User })
		Flag = Flag1
		
		if not Success then
			pcall(p1.log, `a reader failed on the signedIn write: {Result}`)
		end
		p1.notify("didLogIn", User, p3.method)
	end
	
	local _ = function(State)
		-- upvalues: p1 (copy), CachedUser (ref), Flag (ref), Signal2 (copy)
		p1.writeCachedUser(nil)
		p1.clearUserLayers()
		CachedUser = nil
		local Flag1: boolean = Flag
		Flag = true
		local Success, Result = pcall(Signal2, { user = nil, state = State })
		Flag = Flag1
		
		if not Success then
			pcall(p1.log, `a reader failed on the {State} write: {Result}`)
		end
	end
	
	local _ = function(p3, p4)
		-- upvalues: p1 (copy)
		local Success, Result = pcall(p4)
		
		if not Success then
			pcall(p1.log, `{p3} failed: {Result}`)
		end
	end
	
	local _ = function(p3)
		-- upvalues: Flag (ref), p1 (copy)
		Flag = true
		local Success, Result = pcall(p3)
		Flag = false
		
		if not Success then
			pcall(p1.log, `fenced sequence failed: {Result}`)
		end
	end
	
	local function toSignedOut()
		-- upvalues: p1 (copy), CachedUser (ref), Flag (ref), Signal2 (copy)
		local Success, Result = pcall(function()
			-- upvalues: p1 (upval)
			p1.setLocalPlayer(nil)
		end)
		
		if not Success then
			pcall(p1.log, `setLocalPlayer failed: {Result}`)
		end
		local Success1, Result1 = pcall(function()
			-- upvalues: p1 (upval)
			p1.writeCachedUser(nil)
		end)
		
		if not Success1 then
			pcall(p1.log, `writeCachedUser failed: {Result1}`)
		end
		local Success2, Result2 = pcall(p1.clearUserLayers)
		
		if not Success2 then
			pcall(p1.log, `clearUserLayers failed: {Result2}`)
		end
		CachedUser = nil
		local Flag1: boolean = Flag
		Flag = true
		local Success3, Result3 = pcall(Signal2, { state = "signedOut", user = nil })
		Flag = Flag1
		
		if not Success3 then
			pcall(p1.log, `a reader failed on the signedOut write: {Result3}`)
		end
		local Success4, Result4 = pcall(p1.flush)
		
		if not Success4 then
			pcall(p1.log, `flush failed: {Result4}`)
		end
	end
	
	local function write(p3, Callback1: () -> (), Callback: () -> ()): string
		-- upvalues: CachedUser (ref), p1 (copy), Signal (copy), Flag (ref), Signal2 (copy), signInInPlace (copy)
		local CachedUser1 = CachedUser
		local IsNotUserIdMatch = p3.method ~= "startup" and (if p3.method == "multiPageSignUp" then CachedUser1 ~= nil and CachedUser1.userId ~= p3.user.userId else CachedUser1 ~= nil or p3.method == "ticket" and p1.hasSavedAccounts())
		local IsUserIdMatch: boolean = CachedUser1 ~= nil and CachedUser1.userId == p3.user.userId
		local IsNotUsernameMatch = false
		
		if CachedUser1 ~= nil then
			IsNotUsernameMatch = IsUserIdMatch
			
			if IsNotUsernameMatch then
				local User = p3.user
				IsNotUsernameMatch = CachedUser1.username ~= User.username or (CachedUser1.displayName ~= User.displayName or (CachedUser1.membershipType ~= User.membershipType or (CachedUser1.isUnder13 ~= User.isUnder13 or CachedUser1.hasRobloxSubscription ~= User.hasRobloxSubscription))) or CachedUser1.countryCode ~= User.countryCode
			end
		end
		local IsSignedIn = Signal(false).state == "signedIn"
		
		if not IsNotUserIdMatch and IsUserIdMatch and not IsNotUsernameMatch and IsSignedIn then
			Callback()
		end
		local AccountBlob = p3.accountBlob
		
		if not IsNotUserIdMatch and AccountBlob ~= nil then
			p1.writeAccountBlob(AccountBlob)
		end
		if IsNotUserIdMatch then
			if p1.canRelaunch() and p3.skipRelaunch ~= true then
				Flag = true
				p1.writeCachedUser(nil)
				p1.clearUserLayers()
				CachedUser = nil
				local Flag4: boolean = Flag
				Flag = true
				local Success3, Result3 = pcall(Signal2, { state = "unknown", user = nil })
				Flag = Flag4
				
				if not Success3 then
					pcall(p1.log, `a reader failed on the unknown write: {Result3}`)
				end
				if AccountBlob ~= nil then
					p1.writeAccountBlob(AccountBlob)
				end
				p1.writeSwitchStatus(p3.method)
				Callback1()
				
				if p3.startupQueryParameters ~= nil then
					p1.writeSwitchStartupQueryParameters(p3.startupQueryParameters)
				end
				p1.flush()
				p1.notify("didSwitchAccount", nil, p3.method)
				
				return "switching"
			else
				p1.writeCachedUser(nil)
				p1.clearUserLayers()
				CachedUser = nil
				local Flag3: boolean = Flag
				Flag = true
				local Success2, Result2 = pcall(Signal2, { state = "unknown", user = nil })
				Flag = Flag3
				
				if not Success2 then
					pcall(p1.log, `a reader failed on the unknown write: {Result2}`)
				end
				if AccountBlob ~= nil then
					p1.writeAccountBlob(AccountBlob)
				end
				signInInPlace(p3)
				
				return "signedIn"
			end
		elseif CachedUser1 == nil or not IsUserIdMatch or IsNotUsernameMatch then
			if CachedUser1 ~= nil then
				p1.writeCachedUser(nil)
				p1.clearUserLayers()
				CachedUser = nil
				local Flag2: boolean = Flag
				Flag = true
				local Success1, Result1 = pcall(Signal2, { state = "unknown", user = nil })
				Flag = Flag2
				
				if not Success1 then
					pcall(p1.log, `a reader failed on the unknown write: {Result1}`)
				end
			end
			signInInPlace(p3)
			
			return if IsUserIdMatch and IsSignedIn then "updated" else "signedIn"
		else
			local IsIsVerifiedMatch = CachedUser1.isVerified == p3.user.isVerified
			
			if IsIsVerifiedMatch then
				if AccountBlob ~= nil then
					p1.flush()
				end
			else
				p1.setLocalPlayer(p3.user)
				p1.writeCachedUser(p3.user)
				p1.flush()
			end
			if not IsSignedIn or not IsIsVerifiedMatch then
				local User = p3.user
				CachedUser = User
				local Flag1: boolean = Flag
				Flag = true
				local Success, Result = pcall(Signal2, { state = "signedIn", user = User })
				Flag = Flag1
				
				if not Success then
					pcall(p1.log, `a reader failed on the signedIn write: {Result}`)
				end
			end
			p1.notify("didLogIn", p3.user, p3.method)
			
			return if IsSignedIn then if IsIsVerifiedMatch then "unchanged" else "updated" else "signedIn"
		end
	end
	
	return {
		userId = SignalsModule.createComputed(function(p3)
			-- upvalues: Signal (copy)
			local User = Signal(p3).user
			
			return if User == nil then nil else User.userId
		end),
		signInState = SignalsModule.createComputed(function(p3)
			-- upvalues: Signal (copy)
			return Signal(p3).state
		end),
		localUser = SignalsModule.createComputed(function(p3)
			-- upvalues: Signal (copy)
			local User = Signal(p3).user
			
			return if User == nil then nil else {
				displayName = User.displayName,
				username = User.username,
				isVerified = User.isVerified,
				hasRobloxSubscription = User.hasRobloxSubscription
			}
		end),
		completeSignIn = function(p3)
			-- upvalues: Flag (ref), p1 (copy), Signal (copy), CachedUser (ref), write (copy), Signal2 (copy), toSignedOut (copy)
			if Flag then
				pcall(p1.log, "completeSignIn refused: an account switch is waiting for the app to relaunch")
				
				return "refused"
			end
			local User = p3.user
			
			if User.userId < 1 or User.userId % 1 ~= 0 then
				pcall(p1.log, `completeSignIn refused: user id {p3.user.userId} is not a positive integer`)
				
				return "refused"
			end
			local State = Signal(false).state
			local User1 = CachedUser
			local Flag1 = false
			local Flag2 = false
			local Success, Result = pcall(write, p3, function()
				-- upvalues: Flag1 (ref)
				Flag1 = true
			end, function()
				-- upvalues: Flag2 (ref)
				Flag2 = true
			end)
			
			if Success then
				return Result
			end
			pcall(p1.log, `completeSignIn: the engine calls failed: {Result}`)
			
			local function v74()
				-- upvalues: Flag2 (ref), User1 (copy), p1 (upval), CachedUser (upval), Flag (upval), Signal2 (upval), Flag1 (ref), toSignedOut (upval), State (copy)
				if Flag2 then
					if User1 ~= nil then
						local Success, Result = pcall(function()
							-- upvalues: p1 (upval), User1 (upval)
							p1.setLocalPlayer(User1)
						end)
						
						if not Success then
							pcall(p1.log, `setLocalPlayer failed: {Result}`)
						end
						local Success1, Result1 = pcall(function()
							-- upvalues: p1 (upval), User1 (upval)
							p1.writeCachedUser(User1)
						end)
						
						if not Success1 then
							pcall(p1.log, `writeCachedUser failed: {Result1}`)
						end
						CachedUser = User1
						local Flag3: boolean = Flag
						Flag = true
						local Success2, Result2 = pcall(Signal2, { state = "signedIn", user = User1 })
						Flag = Flag3
						
						if not Success2 then
							pcall(p1.log, `a reader failed on the signedIn write: {Result2}`)
						end
						local Success3, Result3 = pcall(p1.flush)
						
						if not Success3 then
							pcall(p1.log, `flush failed: {Result3}`)
							
							return
						end
					end
				else
					if Flag1 then
						local Success4, Result4 = pcall(function()
							-- upvalues: p1 (upval)
							p1.takeSwitch()
						end)
						
						if not Success4 then
							pcall(p1.log, `takeSwitch failed: {Result4}`)
						end
					end
					toSignedOut()
					
					if State == "signedIn" then
						local Success5, Result5 = pcall(function()
							-- upvalues: p1 (upval)
							p1.notify("didLogOut", nil)
						end)
						
						if not Success5 then
							pcall(p1.log, `notify failed: {Result5}`)
						end
					end
				end
			end
			
			Flag = true
			local Success1, Result1 = pcall(v74)
			Flag = false
			
			if not Success1 then
				pcall(p1.log, `fenced sequence failed: {Result1}`)
			end
			return "refused"
		end,
		signOut = function()
			-- upvalues: Flag (ref), Signal (copy), toSignedOut (copy), p1 (copy)
			if Flag or Signal(false).state == "signedOut" then return end
			Flag = true
			local Success, Result = pcall(function()
				-- upvalues: toSignedOut (upval), p1 (upval)
				toSignedOut()
				local Success, Result = pcall(function()
					-- upvalues: p1 (upval)
					p1.notify("didLogOut", nil)
				end)
				
				if not Success then
					pcall(p1.log, `notify failed: {Result}`)
				end
			end)
			Flag = false
			
			if not Success then
				pcall(p1.log, `fenced sequence failed: {Result}`)
			end
		end,
		reportSignedOut = function()
			-- upvalues: Signal (copy), Flag (ref), CachedUser (ref), toSignedOut (copy), p1 (copy), Signal2 (copy)
			if Signal(false).state == "unknown" and not Flag then
				if CachedUser == nil then
					local Flag1: boolean = Flag
					Flag = true
					local Success1, Result1 = pcall(Signal2, { state = "signedOut", user = nil })
					Flag = Flag1
					
					if not Success1 then
						pcall(p1.log, `a reader failed on the signedOut write: {Result1}`)
					end
				else
					Flag = true
					local Success, Result = pcall(toSignedOut)
					Flag = false
					
					if not Success then
						pcall(p1.log, `fenced sequence failed: {Result}`)
						
						return
					end
				end
			end
		end,
		takeLaunchSwitch = function()
			-- upvalues: p1 (copy)
			local Success, Result = pcall(p1.takeSwitch)
			
			if Success then
				return Result
			else
				pcall(p1.log, `takeSwitch failed: {Result}`)
				
				return false
			end
		end
	}
end