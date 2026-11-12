package common

var (
	ESAddresses       []string
	ESReviewIdx       = "review_info"
	ESReviewReplyIdx  = "review_reply_info"
	ESReviewAppealIdx = "review_appeal_info"
	ESAPIKey          string
)

func initESEnv() {
	ESAddresses = GetEnvOrDefaultStrings("ES_ADDRESSES", ESAddresses)
	ESAPIKey = GetEnvOrDefaultString("ES_API_KEY", ESAPIKey)
}
