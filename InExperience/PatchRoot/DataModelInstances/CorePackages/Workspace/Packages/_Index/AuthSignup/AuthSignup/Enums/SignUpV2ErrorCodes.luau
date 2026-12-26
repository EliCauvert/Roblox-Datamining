-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return {
	TokenValidationFailed = 0,
	Captcha = 2,
	TooManyAttempts = 3,
	InvalidBirthdate = 4,
	InvalidUsername = 5,
	UsernameAlreadyTaken = 6,
	InvalidPassword = 7,
	UsernameAndPasswordTheSame = 8,
	PasswordTooSimple = 9,
	InvalidEmail = 10,
	InvalidAsset = 11,
	EmptyAccountSwitchBlobRequired = 21,
	ParentEmptyAccountSwitchBlobRequired = 23,
	VNGAgeUnder12 = 24,
	PasskeyRegistrationFailed = 27,
	AccountLinkingRequired = 28,
	PlatformAccountAlreadyLinked = 29,
	AccountLinkingFailed = 30,
	UnavailableInRegion = game:DefineFastInt("UnavailableInRegionErrorCode", 26)
}