.class public Lio/rong/imlib/NativeObject;
.super Ljava/lang/Object;
.source "NativeObject.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imlib/NativeObject$SetOfflineMessageDurationListener;,
        Lio/rong/imlib/NativeObject$ConnectionEntry;,
        Lio/rong/imlib/NativeObject$ReceiptInfo;,
        Lio/rong/imlib/NativeObject$AccountInfo;,
        Lio/rong/imlib/NativeObject$DiscussionInfo;,
        Lio/rong/imlib/NativeObject$Conversation;,
        Lio/rong/imlib/NativeObject$UserInfo;,
        Lio/rong/imlib/NativeObject$Message;,
        Lio/rong/imlib/NativeObject$UserStatusListener;,
        Lio/rong/imlib/NativeObject$ChatroomInfoListener;,
        Lio/rong/imlib/NativeObject$HistoryMessageListener;,
        Lio/rong/imlib/NativeObject$GetUserDataListener;,
        Lio/rong/imlib/NativeObject$AccountInfoListener;,
        Lio/rong/imlib/NativeObject$TokenListener;,
        Lio/rong/imlib/NativeObject$SetBlacklistListener;,
        Lio/rong/imlib/NativeObject$BizAckListener;,
        Lio/rong/imlib/NativeObject$ExceptionListener;,
        Lio/rong/imlib/NativeObject$DiscussionInfoListener;,
        Lio/rong/imlib/NativeObject$SetPushSettingListener;,
        Lio/rong/imlib/NativeObject$PushSettingListener;,
        Lio/rong/imlib/NativeObject$ReceiveMessageListener;,
        Lio/rong/imlib/NativeObject$NativeLogInfoListener;,
        Lio/rong/imlib/NativeObject$GetSearchableWordListener;,
        Lio/rong/imlib/NativeObject$CreateDiscussionCallback;,
        Lio/rong/imlib/NativeObject$PublishAckListener;,
        Lio/rong/imlib/NativeObject$ConnectionCollectionListener;,
        Lio/rong/imlib/NativeObject$ConnectAckCallback;
    }
.end annotation


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    :try_start_0
    const-string v0, "RongIMLib"

    .line 12
    invoke-static {p1, v0}, Lio/rong/imlib/relinker/ReLinker;->loadLibrary(Landroid/content/Context;Ljava/lang/String;)V

    .line 13
    invoke-virtual {p0, p0}, Lio/rong/imlib/NativeObject;->setJNIEnv(Lio/rong/imlib/NativeObject;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 15
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 16
    invoke-virtual {p0, p0}, Lio/rong/imlib/NativeObject;->setJNIEnv(Lio/rong/imlib/NativeObject;)V

    :goto_0
    return-void
.end method


# virtual methods
.method protected native AddPushSetting(Ljava/lang/String;ILio/rong/imlib/NativeObject$PublishAckListener;)V
.end method

.method protected native AddToBlacklist(Ljava/lang/String;Lio/rong/imlib/NativeObject$PublishAckListener;)V
.end method

.method protected native CleanRemoteHistoryMessage(ILjava/lang/String;JLio/rong/imlib/NativeObject$BizAckListener;)V
.end method

.method protected native ClearConversations([I)Z
.end method

.method protected native ClearMessages(ILjava/lang/String;Z)Z
.end method

.method protected native ClearUnread(ILjava/lang/String;)Z
.end method

.method protected native ClearUnreadByReceipt(Ljava/lang/String;IJ)Z
.end method

.method protected native Connect(Ljava/lang/String;[Lio/rong/imlib/NativeObject$ConnectionEntry;Ljava/lang/String;Lio/rong/imlib/NativeObject$ConnectAckCallback;Ljava/lang/String;ZZ)V
.end method

.method protected native CreateInviteDiscussion(Ljava/lang/String;[Ljava/lang/String;Lio/rong/imlib/NativeObject$CreateDiscussionCallback;)V
.end method

.method protected native DeleteMessages([I)Z
.end method

.method protected native DeleteRemoteMessages(ILjava/lang/String;[Lio/rong/imlib/NativeObject$Message;ZLio/rong/imlib/NativeObject$PublishAckListener;)V
.end method

.method protected native Disconnect(I)V
.end method

.method protected native EnvironmentChangeNotify(I)V
.end method

.method protected native GetBlacklist(Lio/rong/imlib/NativeObject$SetBlacklistListener;)V
.end method

.method protected native GetBlacklistStatus(Ljava/lang/String;Lio/rong/imlib/NativeObject$BizAckListener;)V
.end method

.method protected native GetBlockPush(Ljava/lang/String;ILio/rong/imlib/NativeObject$BizAckListener;)V
.end method

.method protected native GetBlockedConversations([I)[Lio/rong/imlib/NativeObject$Conversation;
.end method

.method protected native GetCateUnreadCount([I)I
.end method

.method protected native GetChatroomHistoryMessage(Ljava/lang/String;JIILio/rong/imlib/NativeObject$HistoryMessageListener;)V
.end method

.method protected native GetConversationEx(Ljava/lang/String;I)Lio/rong/imlib/NativeObject$Conversation;
.end method

.method protected native GetConversationList([IJI)[Lio/rong/imlib/NativeObject$Conversation;
.end method

.method protected native GetConversationListEx([I)[Lio/rong/imlib/NativeObject$Conversation;
.end method

.method protected native GetDNDUnreadCount([Lio/rong/imlib/NativeObject$Conversation;)I
.end method

.method protected native GetDeltaTime()J
.end method

.method protected native GetDiscussionInfo(Ljava/lang/String;Lio/rong/imlib/NativeObject$DiscussionInfoListener;)V
.end method

.method protected native GetDiscussionInfoSync(Ljava/lang/String;)Lio/rong/imlib/NativeObject$DiscussionInfo;
.end method

.method protected native GetDownloadUrl(ILjava/lang/String;Ljava/lang/String;Lio/rong/imlib/NativeObject$TokenListener;)V
.end method

.method protected native GetHistoryMessagesByObjectNames(Ljava/lang/String;I[Ljava/lang/String;JIZ)[Lio/rong/imlib/NativeObject$Message;
.end method

.method protected native GetHistoryMessagesEx(Ljava/lang/String;ILjava/lang/String;IIZ)[Lio/rong/imlib/NativeObject$Message;
.end method

.method protected native GetLatestMessagesbyObjectName(Ljava/lang/String;ILjava/lang/String;I)[B
.end method

.method protected native GetMatchedMessages(Ljava/lang/String;IJII)[Lio/rong/imlib/NativeObject$Message;
.end method

.method protected native GetMentionMessages(Ljava/lang/String;I)[Lio/rong/imlib/NativeObject$Message;
.end method

.method protected native GetMessageById(I)Lio/rong/imlib/NativeObject$Message;
.end method

.method protected native GetMessageByUId(Ljava/lang/String;)Lio/rong/imlib/NativeObject$Message;
.end method

.method protected native GetMessageCount(Ljava/lang/String;I)I
.end method

.method protected native GetOfflineMessageDuration()Ljava/lang/String;
.end method

.method protected native GetPushSetting(I)Ljava/lang/String;
.end method

.method protected native GetSendTimeByMessageId(I)J
.end method

.method protected native GetTextMessageDraft(ILjava/lang/String;)Ljava/lang/String;
.end method

.method protected native GetTotalUnreadCount()I
.end method

.method protected native GetUnreadCount(Ljava/lang/String;I)I
.end method

.method protected native GetUploadToken(ILio/rong/imlib/NativeObject$TokenListener;)V
.end method

.method protected native GetUserData(Lio/rong/imlib/NativeObject$GetUserDataListener;)V
.end method

.method protected native GetUserInfoExSync(Ljava/lang/String;I)Lio/rong/imlib/NativeObject$UserInfo;
.end method

.method protected native GetUserStatus(Ljava/lang/String;Lio/rong/imlib/NativeObject$PushSettingListener;)V
.end method

.method protected native GetVendorToken(Ljava/lang/String;Lio/rong/imlib/NativeObject$TokenListener;)V
.end method

.method protected native GetVoIPKey(ILjava/lang/String;Ljava/lang/String;Lio/rong/imlib/NativeObject$TokenListener;)V
.end method

.method protected native InitClient(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
.end method

.method protected native InviteMemberToDiscussion(Ljava/lang/String;[Ljava/lang/String;Lio/rong/imlib/NativeObject$PublishAckListener;)V
.end method

.method protected native JoinChatRoom(Ljava/lang/String;IIZLio/rong/imlib/NativeObject$PublishAckListener;)V
.end method

.method protected native JoinExistingChatroom(Ljava/lang/String;IILio/rong/imlib/NativeObject$PublishAckListener;Z)V
.end method

.method protected native JoinGroup(Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/NativeObject$PublishAckListener;)V
.end method

.method protected native LoadAccountInfo()[Lio/rong/imlib/NativeObject$AccountInfo;
.end method

.method protected native LoadHistoryMessage(Ljava/lang/String;IJILio/rong/imlib/NativeObject$HistoryMessageListener;)V
.end method

.method protected native QueryChatroomInfo(Ljava/lang/String;IILio/rong/imlib/NativeObject$ChatroomInfoListener;)Z
.end method

.method protected native QueryPushSetting(Lio/rong/imlib/NativeObject$PushSettingListener;)V
.end method

.method protected native QueryReceiptStatus()[Lio/rong/imlib/NativeObject$ReceiptInfo;
.end method

.method protected native QuitChatRoom(Ljava/lang/String;ILio/rong/imlib/NativeObject$PublishAckListener;)V
.end method

.method protected native QuitDiscussion(Ljava/lang/String;Lio/rong/imlib/NativeObject$PublishAckListener;)V
.end method

.method protected native QuitGroup(Ljava/lang/String;Lio/rong/imlib/NativeObject$PublishAckListener;)V
.end method

.method protected native RecallMessage(Ljava/lang/String;[BLjava/lang/String;ILio/rong/imlib/NativeObject$PublishAckListener;)V
.end method

.method protected native RegisterCmdMsgType([Ljava/lang/String;)V
.end method

.method protected native RegisterMessageType(Ljava/lang/String;I)V
.end method

.method protected native RemoveConversation(ILjava/lang/String;)Z
.end method

.method protected native RemoveFromBlacklist(Ljava/lang/String;Lio/rong/imlib/NativeObject$PublishAckListener;)V
.end method

.method protected native RemoveMemberFromDiscussion(Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/NativeObject$PublishAckListener;)V
.end method

.method protected native RemoveMemberFromDiscussionSync(Ljava/lang/String;Ljava/lang/String;)Z
.end method

.method protected native RemovePushSetting(Lio/rong/imlib/NativeObject$PublishAckListener;)V
.end method

.method protected native RenameDiscussion(Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/NativeObject$PublishAckListener;)V
.end method

.method protected native SaveMessage(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;[BZIIJLjava/lang/String;I)I
.end method

.method protected native SearchAccount(Ljava/lang/String;IILio/rong/imlib/NativeObject$AccountInfoListener;)V
.end method

.method protected native SearchConversations(Ljava/lang/String;[I[Ljava/lang/String;)[Lio/rong/imlib/NativeObject$Conversation;
.end method

.method protected native SearchMessages(Ljava/lang/String;ILjava/lang/String;IJ)[Lio/rong/imlib/NativeObject$Message;
.end method

.method protected native SendMessage(Ljava/lang/String;IILjava/lang/String;[B[B[BI[Ljava/lang/String;Lio/rong/imlib/NativeObject$PublishAckListener;Z)V
.end method

.method protected native SetBlockPush(Ljava/lang/String;IZLio/rong/imlib/NativeObject$BizAckListener;)V
.end method

.method protected native SetConnectionCollectionListener(Lio/rong/imlib/NativeObject$ConnectionCollectionListener;)V
.end method

.method protected native SetDeviceInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end method

.method protected native SetEnvironment(Z)V
.end method

.method protected native SetExceptionListener(Lio/rong/imlib/NativeObject$ExceptionListener;)V
.end method

.method protected native SetGetSearchableWordListener(Lio/rong/imlib/NativeObject$GetSearchableWordListener;)V
.end method

.method protected native SetInviteStatus(Ljava/lang/String;ILio/rong/imlib/NativeObject$PublishAckListener;)V
.end method

.method protected native SetIsTop(ILjava/lang/String;Z)Z
.end method

.method protected native SetLogStatus(ILio/rong/imlib/NativeObject$NativeLogInfoListener;)V
.end method

.method protected native SetMessageContent(I[BLjava/lang/String;)Z
.end method

.method protected native SetMessageExtra(ILjava/lang/String;)Z
.end method

.method protected native SetMessageListener(Lio/rong/imlib/NativeObject$ReceiveMessageListener;)V
.end method

.method protected native SetOfflineMessageDuration(Ljava/lang/String;Lio/rong/imlib/NativeObject$SetOfflineMessageDurationListener;)V
.end method

.method protected native SetPushSetting(ILjava/lang/String;Lio/rong/imlib/NativeObject$SetPushSettingListener;)V
.end method

.method protected native SetRRReqStatus(Ljava/lang/String;I)Z
.end method

.method protected native SetReadStatus(II)Z
.end method

.method protected native SetReceiptStatus(Ljava/lang/String;IJLjava/lang/String;)Z
.end method

.method protected native SetSendStatus(II)Z
.end method

.method protected native SetSubscribeStatusListener(Lio/rong/imlib/NativeObject$UserStatusListener;)V
.end method

.method protected native SetTextMessageDraft(ILjava/lang/String;Ljava/lang/String;)Z
.end method

.method protected native SetUserData(Ljava/lang/String;Lio/rong/imlib/NativeObject$PublishAckListener;)V
.end method

.method protected native SetUserStatus(ILio/rong/imlib/NativeObject$TokenListener;)V
.end method

.method protected native SubscribeAccount(Ljava/lang/String;IZLio/rong/imlib/NativeObject$PublishAckListener;)V
.end method

.method protected native SubscribeStatus([Ljava/lang/String;Lio/rong/imlib/NativeObject$BizAckListener;)V
.end method

.method protected native SyncGroups([Ljava/lang/String;[Ljava/lang/String;Lio/rong/imlib/NativeObject$PublishAckListener;)V
.end method

.method protected native UpdateConversationInfo(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Z
.end method

.method protected native UpdateMessageReceiptStatus(Ljava/lang/String;IJ)Z
.end method

.method protected native UpdateRRRspUserList(Ljava/lang/String;Ljava/lang/String;)I
.end method

.method protected native UpdateReadReceiptRequestInfo(Ljava/lang/String;Ljava/lang/String;)Z
.end method

.method protected networkUnavailable()V
    .locals 1

    const/16 v0, 0x65

    .line 1169
    invoke-virtual {p0, v0}, Lio/rong/imlib/NativeObject;->EnvironmentChangeNotify(I)V

    return-void
.end method

.method protected ping()V
    .locals 1

    const/16 v0, 0x69

    .line 1165
    invoke-virtual {p0, v0}, Lio/rong/imlib/NativeObject;->EnvironmentChangeNotify(I)V

    return-void
.end method

.method protected native setJNIEnv(Lio/rong/imlib/NativeObject;)V
.end method
