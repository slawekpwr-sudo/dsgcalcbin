.class public Lio/rong/imkit/widget/provider/HandshakeMessageItemProvider;
.super Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;
.source "HandshakeMessageItemProvider.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider<",
        "Lio/rong/message/HandshakeMessage;",
        ">;"
    }
.end annotation

.annotation runtime Lio/rong/imkit/model/ProviderTag;
    centerInHorizontal = true
    hide = true
    messageContent = Lio/rong/message/HandshakeMessage;
    showPortrait = false
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic bindView(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    .line 14
    check-cast p3, Lio/rong/message/HandshakeMessage;

    invoke-virtual {p0, p1, p2, p3, p4}, Lio/rong/imkit/widget/provider/HandshakeMessageItemProvider;->bindView(Landroid/view/View;ILio/rong/message/HandshakeMessage;Lio/rong/imkit/model/UIMessage;)V

    return-void
.end method

.method public bindView(Landroid/view/View;ILio/rong/message/HandshakeMessage;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    return-void
.end method

.method public bridge synthetic getContentSummary(Landroid/content/Context;Lio/rong/imlib/model/MessageContent;)Landroid/text/Spannable;
    .locals 0

    .line 14
    check-cast p2, Lio/rong/message/HandshakeMessage;

    invoke-virtual {p0, p1, p2}, Lio/rong/imkit/widget/provider/HandshakeMessageItemProvider;->getContentSummary(Landroid/content/Context;Lio/rong/message/HandshakeMessage;)Landroid/text/Spannable;

    move-result-object p1

    return-object p1
.end method

.method public getContentSummary(Landroid/content/Context;Lio/rong/message/HandshakeMessage;)Landroid/text/Spannable;
    .locals 0

    if-eqz p2, :cond_0

    .line 30
    invoke-virtual {p2}, Lio/rong/message/HandshakeMessage;->getContent()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 31
    new-instance p1, Landroid/text/SpannableString;

    invoke-virtual {p2}, Lio/rong/message/HandshakeMessage;->getContent()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lio/rong/imkit/emoticon/AndroidEmoji;->ensure(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public bridge synthetic getContentSummary(Lio/rong/imlib/model/MessageContent;)Landroid/text/Spannable;
    .locals 0

    .line 14
    check-cast p1, Lio/rong/message/HandshakeMessage;

    invoke-virtual {p0, p1}, Lio/rong/imkit/widget/provider/HandshakeMessageItemProvider;->getContentSummary(Lio/rong/message/HandshakeMessage;)Landroid/text/Spannable;

    move-result-object p1

    return-object p1
.end method

.method public getContentSummary(Lio/rong/message/HandshakeMessage;)Landroid/text/Spannable;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public newView(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public bridge synthetic onItemClick(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    .line 14
    check-cast p3, Lio/rong/message/HandshakeMessage;

    invoke-virtual {p0, p1, p2, p3, p4}, Lio/rong/imkit/widget/provider/HandshakeMessageItemProvider;->onItemClick(Landroid/view/View;ILio/rong/message/HandshakeMessage;Lio/rong/imkit/model/UIMessage;)V

    return-void
.end method

.method public onItemClick(Landroid/view/View;ILio/rong/message/HandshakeMessage;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    return-void
.end method
