.class public Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;
.super Lio/rong/imkit/widget/provider/TextMessageItemProvider;
.source "TextMessageProvider.java"


# annotations
.annotation runtime Lio/rong/imkit/model/ProviderTag;
    messageContent = Lio/rong/message/TextMessage;
    showReadState = true
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 52
    const-class v0, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 299
    invoke-direct {p0}, Lio/rong/imkit/widget/provider/TextMessageItemProvider;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;Landroid/view/View;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    .line 51
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;->msgReply(Landroid/view/View;Lio/rong/imkit/model/UIMessage;)V

    return-void
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 51
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;->translate(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;Landroid/content/Context;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    .line 51
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;->fast_translate(Landroid/content/Context;Lio/rong/imkit/model/UIMessage;)V

    return-void
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 51
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;->clipboardCopy(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    .line 51
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;->deleteMsg(Lio/rong/imkit/model/UIMessage;)V

    return-void
.end method

.method static synthetic access$500(Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;Landroid/content/Context;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    .line 51
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;->resendMsg(Landroid/content/Context;Lio/rong/imkit/model/UIMessage;)V

    return-void
.end method

.method static synthetic access$600()Ljava/lang/String;
    .locals 1

    .line 51
    sget-object v0, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method private clipboardCopy(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    :try_start_0
    const-string v0, "clipboard"

    .line 166
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/ClipboardManager;

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 169
    invoke-static {v0, p2}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 171
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 172
    sget-object p2, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;->TAG:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method private deleteMsg(Lio/rong/imkit/model/UIMessage;)V
    .locals 4

    .line 214
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [I

    invoke-virtual {p1}, Lio/rong/imkit/model/UIMessage;->getMessageId()I

    move-result v2

    const/4 v3, 0x0

    aput v2, v1, v3

    new-instance v2, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$2;

    invoke-direct {v2, p0, p1}, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$2;-><init>(Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;Lio/rong/imkit/model/UIMessage;)V

    invoke-virtual {v0, v1, v2}, Lio/rong/imkit/RongIM;->deleteMessages([ILio/rong/imlib/RongIMClient$ResultCallback;)V

    return-void
.end method

.method private fast_translate(Landroid/content/Context;Lio/rong/imkit/model/UIMessage;)V
    .locals 12

    .line 252
    invoke-virtual {p2}, Lio/rong/imkit/model/UIMessage;->getTargetId()Ljava/lang/String;

    move-result-object v2

    .line 253
    invoke-virtual {p2}, Lio/rong/imkit/model/UIMessage;->getSenderUserId()Ljava/lang/String;

    move-result-object v3

    .line 254
    invoke-virtual {p2}, Lio/rong/imkit/model/UIMessage;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    .line 255
    invoke-virtual {p2}, Lio/rong/imkit/model/UIMessage;->getTextMessageContent()Landroid/text/SpannableStringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/support/TranslateLanguage;->translate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 256
    invoke-virtual {p2}, Lio/rong/imkit/model/UIMessage;->getSentTime()J

    move-result-wide v4

    const-wide/16 v6, 0x1

    add-long v8, v4, v6

    .line 258
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v4

    invoke-virtual {p2}, Lio/rong/imkit/model/UIMessage;->getMessageId()I

    move-result v5

    const/4 v10, 0x0

    invoke-virtual {v4, v5, v10}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertFastTrans(II)J

    .line 259
    new-instance v11, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$3;

    invoke-direct {v11, p0, p2}, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$3;-><init>(Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;Lio/rong/imkit/model/UIMessage;)V

    if-nez v0, :cond_0

    const p2, 0x7f10055f

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 273
    sget-object v1, Lcom/yanhua/femv2/support/TranslateLanguage;->ErrorMsg:Ljava/lang/String;

    aput-object v1, v0, v10

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 278
    :cond_0
    new-instance v5, Lcom/yanhua/femv2/rongcloud/message/TransTextMessage;

    invoke-direct {v5, v0}, Lcom/yanhua/femv2/rongcloud/message/TransTextMessage;-><init>(Ljava/lang/String;)V

    .line 279
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/RongIM;->getCurrentUserId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 280
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    sget-object v3, Lio/rong/imlib/model/Message$SentStatus;->SENT:Lio/rong/imlib/model/Message$SentStatus;

    move-object v4, v5

    move-wide v5, v8

    move-object v7, v11

    invoke-virtual/range {v0 .. v7}, Lio/rong/imkit/RongIM;->insertOutgoingMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/model/Message$SentStatus;Lio/rong/imlib/model/MessageContent;JLio/rong/imlib/RongIMClient$ResultCallback;)V

    goto :goto_0

    .line 283
    :cond_1
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    .line 284
    invoke-virtual {p2}, Lio/rong/imkit/model/UIMessage;->getReceivedStatus()Lio/rong/imlib/model/Message$ReceivedStatus;

    move-result-object v4

    .line 285
    invoke-virtual {p2}, Lio/rong/imkit/model/UIMessage;->getSentTime()J

    move-result-wide p1

    add-long/2addr v6, p1

    move-object v8, v11

    .line 283
    invoke-virtual/range {v0 .. v8}, Lio/rong/imkit/RongIM;->insertIncomingMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/model/Message$ReceivedStatus;Lio/rong/imlib/model/MessageContent;JLio/rong/imlib/RongIMClient$ResultCallback;)V

    :goto_0
    return-void
.end method

.method private msgReply(Landroid/view/View;Lio/rong/imkit/model/UIMessage;)V
    .locals 3

    .line 193
    invoke-static {}, Lio/rong/imkit/mention/RongMentionManager;->getInstance()Lio/rong/imkit/mention/RongMentionManager;

    move-result-object v0

    invoke-virtual {p2}, Lio/rong/imkit/model/UIMessage;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    .line 194
    invoke-virtual {p2}, Lio/rong/imkit/model/UIMessage;->getTargetId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2}, Lio/rong/imkit/model/UIMessage;->getUserInfo()Lio/rong/imlib/model/UserInfo;

    move-result-object p2

    invoke-virtual {p2}, Lio/rong/imlib/model/UserInfo;->getUserId()Ljava/lang/String;

    move-result-object p2

    .line 193
    invoke-virtual {v0, v1, v2, p2}, Lio/rong/imkit/mention/RongMentionManager;->mentionMember(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;)V

    .line 196
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/activity/tech/ConversationActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->getInputView()Landroid/view/View;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;->showInputKeyBoard(Landroid/content/Context;Landroid/view/View;)V

    return-void
.end method

.method private recallMsg(Landroid/content/Context;Lio/rong/imkit/model/UIMessage;)V
    .locals 2

    .line 294
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    invoke-virtual {p2}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v1

    .line 295
    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;->getPushContent(Landroid/content/Context;Lio/rong/imkit/model/UIMessage;)Ljava/lang/String;

    move-result-object p1

    .line 294
    invoke-virtual {v0, v1, p1}, Lio/rong/imkit/RongIM;->recallMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;)V

    return-void
.end method

.method private resendMsg(Landroid/content/Context;Lio/rong/imkit/model/UIMessage;)V
    .locals 3

    .line 201
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/yanhua/femv2/activity/RongContactListActivity;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "activity_type_key"

    const/4 v2, 0x1

    .line 202
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 203
    instance-of v1, p1, Lcom/yanhua/femv2/activity/tech/ConversationActivity;

    if-eqz v1, :cond_0

    .line 204
    move-object v1, p1

    check-cast v1, Lcom/yanhua/femv2/activity/tech/ConversationActivity;

    invoke-virtual {p2}, Lio/rong/imkit/model/UIMessage;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->setMsgContent(Lio/rong/imlib/model/MessageContent;)V

    .line 206
    :cond_0
    check-cast p1, Landroid/app/Activity;

    const/16 p2, 0x20

    invoke-virtual {p1, v0, p2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 208
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 209
    sget-object p2, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;->TAG:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method private showInputKeyBoard(Landroid/content/Context;Landroid/view/View;)V
    .locals 1

    :try_start_0
    const-string v0, "input_method"

    .line 179
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    if-eqz p1, :cond_0

    .line 181
    invoke-virtual {p2}, Landroid/view/View;->requestFocus()Z

    const/4 v0, 0x0

    .line 182
    invoke-virtual {p1, p2, v0}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    move-result p2

    if-nez p2, :cond_0

    const/4 p2, 0x2

    .line 184
    invoke-virtual {p1, v0, p2}, Landroid/view/inputmethod/InputMethodManager;->toggleSoftInput(II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 188
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method private translate(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 235
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "trans_arg_tag_id"

    .line 236
    invoke-virtual {v0, v1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p3, "trans_arg_msg"

    .line 237
    invoke-virtual {v0, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 238
    check-cast p1, Landroid/app/Activity;

    const/16 p2, 0x10

    invoke-virtual {p1, v0, p2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 241
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 242
    sget-object p2, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;->TAG:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method


# virtual methods
.method public bridge synthetic getContentSummary(Lio/rong/imlib/model/MessageContent;)Landroid/text/Spannable;
    .locals 0

    .line 47
    check-cast p1, Lio/rong/message/TextMessage;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;->getContentSummary(Lio/rong/message/TextMessage;)Landroid/text/Spannable;

    move-result-object p1

    return-object p1
.end method

.method public getContentSummary(Lio/rong/message/TextMessage;)Landroid/text/Spannable;
    .locals 0

    .line 303
    invoke-super {p0, p1}, Lio/rong/imkit/widget/provider/TextMessageItemProvider;->getContentSummary(Lio/rong/message/TextMessage;)Landroid/text/Spannable;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic onItemLongClick(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    .line 47
    check-cast p3, Lio/rong/message/TextMessage;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;->onItemLongClick(Landroid/view/View;ILio/rong/message/TextMessage;Lio/rong/imkit/model/UIMessage;)V

    return-void
.end method

.method public onItemLongClick(Landroid/view/View;ILio/rong/message/TextMessage;Lio/rong/imkit/model/UIMessage;)V
    .locals 8

    .line 55
    sget-object p2, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;->TAG:Ljava/lang/String;

    const-string v0, "onItemLongClick"

    invoke-static {p2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 56
    instance-of p2, p1, Landroid/widget/TextView;

    if-eqz p2, :cond_0

    .line 57
    move-object p2, p1

    check-cast p2, Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p2

    .line 58
    instance-of v0, p2, Landroid/text/Spannable;

    if-eqz v0, :cond_0

    .line 59
    check-cast p2, Landroid/text/Spannable;

    invoke-static {p2}, Landroid/text/Selection;->removeSelection(Landroid/text/Spannable;)V

    .line 62
    :cond_0
    invoke-virtual {p4}, Lio/rong/imkit/model/UIMessage;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object p2

    check-cast p2, Lio/rong/message/TextMessage;

    .line 81
    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const p2, 0x7f10023c

    .line 82
    invoke-virtual {v5, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    const v0, 0x7f100558

    .line 83
    invoke-virtual {v5, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f10055b

    .line 84
    invoke-virtual {v5, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f100302

    .line 85
    invoke-virtual {v5, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v3, 0x7f100303

    .line 86
    invoke-virtual {v5, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    const v4, 0x7f100567

    .line 87
    invoke-virtual {v5, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 90
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 91
    invoke-interface {v6, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 92
    invoke-interface {v6, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 93
    invoke-interface {v6, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 94
    invoke-interface {v6, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 95
    invoke-interface {v6, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 96
    invoke-interface {v6, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 97
    new-instance v4, Landroid/util/SparseArray;

    invoke-direct {v4}, Landroid/util/SparseArray;-><init>()V

    .line 99
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v0

    .line 100
    invoke-virtual {p4}, Lio/rong/imkit/model/UIMessage;->getMessageId()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getFastTransFlag(I)I

    move-result v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v3, v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    if-eqz v3, :cond_2

    .line 123
    invoke-interface {v6, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 124
    :cond_2
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 125
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v0

    .line 126
    invoke-virtual {p4}, Lio/rong/imkit/model/UIMessage;->getSenderUserId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    if-ne v0, v1, :cond_3

    .line 127
    invoke-interface {v6, p2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 129
    :cond_3
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result p2

    new-array p2, p2, [Ljava/lang/String;

    .line 130
    :goto_1
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_4

    .line 131
    invoke-interface {v6, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v4, v2, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 132
    invoke-interface {v6, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    aput-object v0, p2, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 135
    :cond_4
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p2}, Lio/rong/imkit/utilities/OptionsPopupDialog;->newInstance(Landroid/content/Context;[Ljava/lang/String;)Lio/rong/imkit/utilities/OptionsPopupDialog;

    move-result-object p2

    new-instance v7, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$1;

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    move-object v3, p3

    move-object v6, p4

    invoke-direct/range {v0 .. v6}, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider$1;-><init>(Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;Landroid/view/View;Lio/rong/message/TextMessage;Landroid/util/SparseArray;Landroid/content/res/Resources;Lio/rong/imkit/model/UIMessage;)V

    invoke-virtual {p2, v7}, Lio/rong/imkit/utilities/OptionsPopupDialog;->setOptionsPopupDialogListener(Lio/rong/imkit/utilities/OptionsPopupDialog$OnOptionsItemClickedListener;)Lio/rong/imkit/utilities/OptionsPopupDialog;

    move-result-object p1

    .line 155
    invoke-virtual {p1}, Lio/rong/imkit/utilities/OptionsPopupDialog;->show()V

    return-void
.end method
