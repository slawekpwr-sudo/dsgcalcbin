.class public Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider;
.super Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;
.source "CSPullLeaveMsgItemProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider$Clickable;,
        Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider<",
        "Lio/rong/message/CSPullLeaveMessage;",
        ">;"
    }
.end annotation

.annotation runtime Lio/rong/imkit/model/ProviderTag;
    centerInHorizontal = true
    messageContent = Lio/rong/message/CSPullLeaveMessage;
    showPortrait = false
    showProgress = false
    showSummaryWithName = false
    showWarning = false
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider;Landroid/view/View;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1, p2}, Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider;->onLeaveMessageClicked(Landroid/view/View;Lio/rong/imkit/model/UIMessage;)V

    return-void
.end method

.method private onLeaveMessageClicked(Landroid/view/View;Lio/rong/imkit/model/UIMessage;)V
    .locals 3

    .line 74
    invoke-virtual {p2}, Lio/rong/imkit/model/UIMessage;->getCsConfig()Lio/rong/imlib/CustomServiceConfig;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p2}, Lio/rong/imkit/model/UIMessage;->getCsConfig()Lio/rong/imlib/CustomServiceConfig;

    move-result-object v0

    iget-object v0, v0, Lio/rong/imlib/CustomServiceConfig;->leaveMessageConfigType:Lio/rong/imlib/CustomServiceConfig$CSLeaveMessageType;

    sget-object v1, Lio/rong/imlib/CustomServiceConfig$CSLeaveMessageType;->WEB:Lio/rong/imlib/CustomServiceConfig$CSLeaveMessageType;

    invoke-virtual {v0, v1}, Lio/rong/imlib/CustomServiceConfig$CSLeaveMessageType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 76
    new-instance v0, Landroid/content/Intent;

    const-string v1, "io.rong.imkit.intent.action.webview"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 77
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v1, 0x10000000

    .line 78
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 79
    invoke-virtual {p2}, Lio/rong/imkit/model/UIMessage;->getCsConfig()Lio/rong/imlib/CustomServiceConfig;

    move-result-object v1

    iget-object v1, v1, Lio/rong/imlib/CustomServiceConfig;->uri:Landroid/net/Uri;

    if-eqz v1, :cond_0

    .line 80
    invoke-virtual {p2}, Lio/rong/imkit/model/UIMessage;->getCsConfig()Lio/rong/imlib/CustomServiceConfig;

    move-result-object p2

    iget-object p2, p2, Lio/rong/imlib/CustomServiceConfig;->uri:Landroid/net/Uri;

    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v1, "url"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 82
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 83
    :cond_1
    invoke-virtual {p2}, Lio/rong/imkit/model/UIMessage;->getCsConfig()Lio/rong/imlib/CustomServiceConfig;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 84
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Lio/rong/imkit/activity/CSLeaveMessageActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 85
    invoke-virtual {p2}, Lio/rong/imkit/model/UIMessage;->getTargetId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "targetId"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 86
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 87
    invoke-virtual {p2}, Lio/rong/imkit/model/UIMessage;->getCsConfig()Lio/rong/imlib/CustomServiceConfig;

    move-result-object p2

    iget-object p2, p2, Lio/rong/imlib/CustomServiceConfig;->leaveMessageNativeInfo:Ljava/util/ArrayList;

    const-string v2, "itemList"

    invoke-virtual {v1, v2, p2}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 88
    invoke-virtual {v0, v1}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 89
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :cond_2
    :goto_0
    return-void
.end method


# virtual methods
.method public bridge synthetic bindView(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    .line 27
    check-cast p3, Lio/rong/message/CSPullLeaveMessage;

    invoke-virtual {p0, p1, p2, p3, p4}, Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider;->bindView(Landroid/view/View;ILio/rong/message/CSPullLeaveMessage;Lio/rong/imkit/model/UIMessage;)V

    return-void
.end method

.method public bindView(Landroid/view/View;ILio/rong/message/CSPullLeaveMessage;Lio/rong/imkit/model/UIMessage;)V
    .locals 7

    .line 37
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider$ViewHolder;

    if-eqz p3, :cond_2

    .line 40
    invoke-virtual {p3}, Lio/rong/message/CSPullLeaveMessage;->getContent()Ljava/lang/String;

    move-result-object p3

    .line 41
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 42
    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-direct {v0}, Landroid/text/SpannableStringBuilder;-><init>()V

    .line 43
    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lio/rong/imkit/R$string;->rc_cs_leave_message:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 44
    invoke-virtual {p3, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_1

    .line 46
    new-instance v3, Landroid/text/SpannableString;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v4, v2

    invoke-virtual {p3, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 47
    new-instance v4, Landroid/text/style/ForegroundColorSpan;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v5, Lio/rong/imkit/R$color;->rc_voice_color:I

    invoke-virtual {p1, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-direct {v4, p1}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v3}, Landroid/text/SpannableString;->length()I

    move-result p1

    const/16 v5, 0x21

    const/4 v6, 0x0

    invoke-virtual {v3, v4, v6, p1, v5}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 48
    new-instance p1, Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider$Clickable;

    new-instance v4, Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider$1;

    invoke-direct {v4, p0, p4}, Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider$1;-><init>(Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider;Lio/rong/imkit/model/UIMessage;)V

    invoke-direct {p1, p0, v4}, Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider$Clickable;-><init>(Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider;Landroid/view/View$OnClickListener;)V

    .line 53
    invoke-virtual {v3}, Landroid/text/SpannableString;->length()I

    move-result p4

    const/16 v4, 0x11

    .line 48
    invoke-virtual {v3, p1, v6, p4, v4}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 55
    invoke-virtual {p3, v6, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 56
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p4

    add-int/2addr v2, p4

    invoke-virtual {p3, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p3

    const-string p4, " "

    .line 58
    invoke-virtual {p1, p4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 59
    invoke-virtual {v0, p1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    goto :goto_0

    .line 61
    :cond_0
    invoke-virtual {v0, p1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    goto :goto_0

    .line 64
    :cond_1
    invoke-virtual {v0, p3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 66
    :goto_0
    iget-object p1, p2, Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider$ViewHolder;->contentTextView:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    return-void
.end method

.method public bridge synthetic getContentSummary(Lio/rong/imlib/model/MessageContent;)Landroid/text/Spannable;
    .locals 0

    .line 27
    check-cast p1, Lio/rong/message/CSPullLeaveMessage;

    invoke-virtual {p0, p1}, Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider;->getContentSummary(Lio/rong/message/CSPullLeaveMessage;)Landroid/text/Spannable;

    move-result-object p1

    return-object p1
.end method

.method public getContentSummary(Lio/rong/message/CSPullLeaveMessage;)Landroid/text/Spannable;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public newView(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    .line 110
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget p2, Lio/rong/imkit/R$layout;->rc_item_information_notification_message:I

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 111
    new-instance p2, Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider$ViewHolder;

    invoke-direct {p2, v0}, Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider$ViewHolder;-><init>(Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider$1;)V

    .line 112
    sget v0, Lio/rong/imkit/R$id;->rc_msg:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider$ViewHolder;->contentTextView:Landroid/widget/TextView;

    .line 113
    iget-object v0, p2, Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider$ViewHolder;->contentTextView:Landroid/widget/TextView;

    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 114
    invoke-virtual {p1, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    return-object p1
.end method

.method public bridge synthetic onItemClick(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    .line 27
    check-cast p3, Lio/rong/message/CSPullLeaveMessage;

    invoke-virtual {p0, p1, p2, p3, p4}, Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider;->onItemClick(Landroid/view/View;ILio/rong/message/CSPullLeaveMessage;Lio/rong/imkit/model/UIMessage;)V

    return-void
.end method

.method public onItemClick(Landroid/view/View;ILio/rong/message/CSPullLeaveMessage;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    return-void
.end method

.method public bridge synthetic onItemLongClick(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    .line 27
    check-cast p3, Lio/rong/message/CSPullLeaveMessage;

    invoke-virtual {p0, p1, p2, p3, p4}, Lio/rong/imkit/widget/provider/CSPullLeaveMsgItemProvider;->onItemLongClick(Landroid/view/View;ILio/rong/message/CSPullLeaveMessage;Lio/rong/imkit/model/UIMessage;)V

    return-void
.end method

.method public onItemLongClick(Landroid/view/View;ILio/rong/message/CSPullLeaveMessage;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    return-void
.end method
