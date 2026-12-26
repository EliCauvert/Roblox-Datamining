-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return {
	ChallengeHeaders = require(script.ChallengeHeaders),
	IsChallengeHttpResponse = require(script.IsChallengeHttpResponse),
	BuildChallengeWebViewUrl = require(script.BuildChallengeWebViewUrl),
	ChallengeWebView = require(script.ChallengeWebView),
	InterceptChallenge = require(script.InterceptChallenge),
	ChallengeError = require(script.ChallengeError),
	ChallengeRequestWrapper = require(script.ChallengeRequestWrapper),
	ChallengeNetworkWrapper = require(script.ChallengeNetworkWrapper),
	createChallengeNetwork = require(script.createChallengeNetwork),
	RenderChallenge = require(script.RenderChallenge),
	renderTwoStepVerification = require(script.renderTwoStepVerification),
	Challenges = require(script.Challenges),
	InitExperienceChallengeInterceptor = require(script.InitExperienceChallengeInterceptor)
}