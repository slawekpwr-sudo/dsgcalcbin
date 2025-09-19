.class public Lio/rong/imkit/model/UIMessage;
.super Ljava/lang/Object;
.source "UIMessage.java"


# instance fields
.field public continuePlayAudio:Z

.field private csConfig:Lio/rong/imlib/CustomServiceConfig;

.field private evaluated:Z

.field private isChecked:Z

.field private isHistoryMessage:Z

.field private isListening:Z

.field private mMessage:Lio/rong/imlib/model/Message;

.field private mNickName:Z

.field private mProgress:I

.field private mUserInfo:Lio/rong/imlib/model/UserInfo;

.field private textMessageContent:Landroid/text/SpannableStringBuilder;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 18
    iput-boolean v0, p0, Lio/rong/imkit/model/UIMessage;->evaluated:Z

    const/4 v0, 0x1

    .line 19
    iput-boolean v0, p0, Lio/rong/imkit/model/UIMessage;->isHistoryMessage:Z

    return-void
.end method

.method public static obtain(Lio/rong/imlib/model/Message;)Lio/rong/imkit/model/UIMessage;
    .locals 1

    .line 149
    new-instance v0, Lio/rong/imkit/model/UIMessage;

    invoke-direct {v0}, Lio/rong/imkit/model/UIMessage;-><init>()V

    .line 150
    iput-object p0, v0, Lio/rong/imkit/model/UIMessage;->mMessage:Lio/rong/imlib/model/Message;

    const/4 p0, 0x0

    .line 151
    iput-boolean p0, v0, Lio/rong/imkit/model/UIMessage;->continuePlayAudio:Z

    return-object v0
.end method


# virtual methods
.method public getContent()Lio/rong/imlib/model/MessageContent;
    .locals 1

    .line 137
    iget-object v0, p0, Lio/rong/imkit/model/UIMessage;->mMessage:Lio/rong/imlib/model/Message;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    return-object v0
.end method

.method public getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;
    .locals 1

    .line 97
    iget-object v0, p0, Lio/rong/imkit/model/UIMessage;->mMessage:Lio/rong/imlib/model/Message;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    return-object v0
.end method

.method public getCsConfig()Lio/rong/imlib/CustomServiceConfig;
    .locals 1

    .line 145
    iget-object v0, p0, Lio/rong/imkit/model/UIMessage;->csConfig:Lio/rong/imlib/CustomServiceConfig;

    return-object v0
.end method

.method public getEvaluated()Z
    .locals 1

    .line 204
    iget-boolean v0, p0, Lio/rong/imkit/model/UIMessage;->evaluated:Z

    return v0
.end method

.method public getExtra()Ljava/lang/String;
    .locals 1

    .line 141
    iget-object v0, p0, Lio/rong/imkit/model/UIMessage;->mMessage:Lio/rong/imlib/model/Message;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getExtra()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getIsHistoryMessage()Z
    .locals 1

    .line 212
    iget-boolean v0, p0, Lio/rong/imkit/model/UIMessage;->isHistoryMessage:Z

    return v0
.end method

.method public getMessage()Lio/rong/imlib/model/Message;
    .locals 1

    .line 52
    iget-object v0, p0, Lio/rong/imkit/model/UIMessage;->mMessage:Lio/rong/imlib/model/Message;

    return-object v0
.end method

.method public getMessageDirection()Lio/rong/imlib/model/Message$MessageDirection;
    .locals 1

    .line 109
    iget-object v0, p0, Lio/rong/imkit/model/UIMessage;->mMessage:Lio/rong/imlib/model/Message;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getMessageDirection()Lio/rong/imlib/model/Message$MessageDirection;

    move-result-object v0

    return-object v0
.end method

.method public getMessageId()I
    .locals 1

    .line 105
    iget-object v0, p0, Lio/rong/imkit/model/UIMessage;->mMessage:Lio/rong/imlib/model/Message;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v0

    return v0
.end method

.method public getObjectName()Ljava/lang/String;
    .locals 1

    .line 133
    iget-object v0, p0, Lio/rong/imkit/model/UIMessage;->mMessage:Lio/rong/imlib/model/Message;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getObjectName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getProgress()I
    .locals 1

    .line 196
    iget v0, p0, Lio/rong/imkit/model/UIMessage;->mProgress:I

    return v0
.end method

.method public getReadReceiptInfo()Lio/rong/imlib/model/ReadReceiptInfo;
    .locals 1

    .line 172
    iget-object v0, p0, Lio/rong/imkit/model/UIMessage;->mMessage:Lio/rong/imlib/model/Message;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getReadReceiptInfo()Lio/rong/imlib/model/ReadReceiptInfo;

    move-result-object v0

    return-object v0
.end method

.method public getReceivedStatus()Lio/rong/imlib/model/Message$ReceivedStatus;
    .locals 1

    .line 117
    iget-object v0, p0, Lio/rong/imkit/model/UIMessage;->mMessage:Lio/rong/imlib/model/Message;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getReceivedStatus()Lio/rong/imlib/model/Message$ReceivedStatus;

    move-result-object v0

    return-object v0
.end method

.method public getReceivedTime()J
    .locals 2

    .line 125
    iget-object v0, p0, Lio/rong/imkit/model/UIMessage;->mMessage:Lio/rong/imlib/model/Message;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getReceivedTime()J

    move-result-wide v0

    return-wide v0
.end method

.method public getSenderUserId()Ljava/lang/String;
    .locals 1

    .line 113
    iget-object v0, p0, Lio/rong/imkit/model/UIMessage;->mMessage:Lio/rong/imlib/model/Message;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getSenderUserId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSentStatus()Lio/rong/imlib/model/Message$SentStatus;
    .locals 1

    .line 121
    iget-object v0, p0, Lio/rong/imkit/model/UIMessage;->mMessage:Lio/rong/imlib/model/Message;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getSentStatus()Lio/rong/imlib/model/Message$SentStatus;

    move-result-object v0

    return-object v0
.end method

.method public getSentTime()J
    .locals 2

    .line 129
    iget-object v0, p0, Lio/rong/imkit/model/UIMessage;->mMessage:Lio/rong/imlib/model/Message;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getSentTime()J

    move-result-wide v0

    return-wide v0
.end method

.method public getTargetId()Ljava/lang/String;
    .locals 1

    .line 101
    iget-object v0, p0, Lio/rong/imkit/model/UIMessage;->mMessage:Lio/rong/imlib/model/Message;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getTextMessageContent()Landroid/text/SpannableStringBuilder;
    .locals 2

    .line 156
    iget-object v0, p0, Lio/rong/imkit/model/UIMessage;->textMessageContent:Landroid/text/SpannableStringBuilder;

    if-nez v0, :cond_0

    .line 157
    iget-object v0, p0, Lio/rong/imkit/model/UIMessage;->mMessage:Lio/rong/imlib/model/Message;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    .line 158
    instance-of v1, v0, Lio/rong/message/TextMessage;

    if-eqz v1, :cond_0

    .line 159
    check-cast v0, Lio/rong/message/TextMessage;

    .line 160
    invoke-virtual {v0}, Lio/rong/message/TextMessage;->getContent()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 161
    new-instance v1, Landroid/text/SpannableStringBuilder;

    invoke-virtual {v0}, Lio/rong/message/TextMessage;->getContent()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 162
    invoke-static {v1}, Lio/rong/imkit/emoticon/AndroidEmoji;->ensure(Landroid/text/Spannable;)V

    .line 163
    invoke-virtual {p0, v1}, Lio/rong/imkit/model/UIMessage;->setTextMessageContent(Landroid/text/SpannableStringBuilder;)V

    .line 168
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/model/UIMessage;->textMessageContent:Landroid/text/SpannableStringBuilder;

    return-object v0
.end method

.method public getUId()Ljava/lang/String;
    .locals 1

    .line 93
    iget-object v0, p0, Lio/rong/imkit/model/UIMessage;->mMessage:Lio/rong/imlib/model/Message;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getUId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getUserInfo()Lio/rong/imlib/model/UserInfo;
    .locals 1

    .line 184
    iget-object v0, p0, Lio/rong/imkit/model/UIMessage;->mUserInfo:Lio/rong/imlib/model/UserInfo;

    return-object v0
.end method

.method public isChecked()Z
    .locals 1

    .line 28
    iget-boolean v0, p0, Lio/rong/imkit/model/UIMessage;->isChecked:Z

    return v0
.end method

.method public isListening()Z
    .locals 1

    .line 36
    iget-boolean v0, p0, Lio/rong/imkit/model/UIMessage;->isListening:Z

    return v0
.end method

.method public isNickName()Z
    .locals 1

    .line 44
    iget-boolean v0, p0, Lio/rong/imkit/model/UIMessage;->mNickName:Z

    return v0
.end method

.method public setChecked(Z)V
    .locals 0

    .line 32
    iput-boolean p1, p0, Lio/rong/imkit/model/UIMessage;->isChecked:Z

    return-void
.end method

.method public setContent(Lio/rong/imlib/model/MessageContent;)V
    .locals 1

    .line 76
    iget-object v0, p0, Lio/rong/imkit/model/UIMessage;->mMessage:Lio/rong/imlib/model/Message;

    invoke-virtual {v0, p1}, Lio/rong/imlib/model/Message;->setContent(Lio/rong/imlib/model/MessageContent;)V

    return-void
.end method

.method public setCsConfig(Lio/rong/imlib/CustomServiceConfig;)V
    .locals 0

    .line 88
    iput-object p1, p0, Lio/rong/imkit/model/UIMessage;->csConfig:Lio/rong/imlib/CustomServiceConfig;

    return-void
.end method

.method public setEvaluated(Z)V
    .locals 0

    .line 200
    iput-boolean p1, p0, Lio/rong/imkit/model/UIMessage;->evaluated:Z

    return-void
.end method

.method public setExtra(Ljava/lang/String;)V
    .locals 1

    .line 80
    iget-object v0, p0, Lio/rong/imkit/model/UIMessage;->mMessage:Lio/rong/imlib/model/Message;

    invoke-virtual {v0, p1}, Lio/rong/imlib/model/Message;->setExtra(Ljava/lang/String;)V

    return-void
.end method

.method public setIsHistoryMessage(Z)V
    .locals 0

    .line 208
    iput-boolean p1, p0, Lio/rong/imkit/model/UIMessage;->isHistoryMessage:Z

    return-void
.end method

.method public setListening(Z)V
    .locals 0

    .line 40
    iput-boolean p1, p0, Lio/rong/imkit/model/UIMessage;->isListening:Z

    return-void
.end method

.method public setMessage(Lio/rong/imlib/model/Message;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lio/rong/imkit/model/UIMessage;->mMessage:Lio/rong/imlib/model/Message;

    return-void
.end method

.method public setNickName(Z)V
    .locals 0

    .line 48
    iput-boolean p1, p0, Lio/rong/imkit/model/UIMessage;->mNickName:Z

    return-void
.end method

.method public setProgress(I)V
    .locals 0

    .line 192
    iput p1, p0, Lio/rong/imkit/model/UIMessage;->mProgress:I

    return-void
.end method

.method public setReadReceiptInfo(Lio/rong/imlib/model/ReadReceiptInfo;)V
    .locals 1

    .line 176
    iget-object v0, p0, Lio/rong/imkit/model/UIMessage;->mMessage:Lio/rong/imlib/model/Message;

    invoke-virtual {v0, p1}, Lio/rong/imlib/model/Message;->setReadReceiptInfo(Lio/rong/imlib/model/ReadReceiptInfo;)V

    return-void
.end method

.method public setReceivedStatus(Lio/rong/imlib/model/Message$ReceivedStatus;)V
    .locals 1

    .line 60
    iget-object v0, p0, Lio/rong/imkit/model/UIMessage;->mMessage:Lio/rong/imlib/model/Message;

    invoke-virtual {v0, p1}, Lio/rong/imlib/model/Message;->setReceivedStatus(Lio/rong/imlib/model/Message$ReceivedStatus;)V

    return-void
.end method

.method public setReceivedTime(J)V
    .locals 1

    .line 68
    iget-object v0, p0, Lio/rong/imkit/model/UIMessage;->mMessage:Lio/rong/imlib/model/Message;

    invoke-virtual {v0, p1, p2}, Lio/rong/imlib/model/Message;->setReceivedTime(J)V

    return-void
.end method

.method public setSenderUserId(Ljava/lang/String;)V
    .locals 1

    .line 84
    iget-object v0, p0, Lio/rong/imkit/model/UIMessage;->mMessage:Lio/rong/imlib/model/Message;

    invoke-virtual {v0, p1}, Lio/rong/imlib/model/Message;->setSenderUserId(Ljava/lang/String;)V

    return-void
.end method

.method public setSentStatus(Lio/rong/imlib/model/Message$SentStatus;)V
    .locals 1

    .line 64
    iget-object v0, p0, Lio/rong/imkit/model/UIMessage;->mMessage:Lio/rong/imlib/model/Message;

    invoke-virtual {v0, p1}, Lio/rong/imlib/model/Message;->setSentStatus(Lio/rong/imlib/model/Message$SentStatus;)V

    return-void
.end method

.method public setSentTime(J)V
    .locals 1

    .line 72
    iget-object v0, p0, Lio/rong/imkit/model/UIMessage;->mMessage:Lio/rong/imlib/model/Message;

    invoke-virtual {v0, p1, p2}, Lio/rong/imlib/model/Message;->setSentTime(J)V

    return-void
.end method

.method public setTextMessageContent(Landroid/text/SpannableStringBuilder;)V
    .locals 0

    .line 180
    iput-object p1, p0, Lio/rong/imkit/model/UIMessage;->textMessageContent:Landroid/text/SpannableStringBuilder;

    return-void
.end method

.method public setUserInfo(Lio/rong/imlib/model/UserInfo;)V
    .locals 0

    .line 188
    iput-object p1, p0, Lio/rong/imkit/model/UIMessage;->mUserInfo:Lio/rong/imlib/model/UserInfo;

    return-void
.end method
