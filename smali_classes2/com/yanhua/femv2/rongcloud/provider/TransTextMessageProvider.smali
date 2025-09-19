.class public Lcom/yanhua/femv2/rongcloud/provider/TransTextMessageProvider;
.super Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;
.source "TransTextMessageProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/rongcloud/provider/TransTextMessageProvider$ViewHolder;
    }
.end annotation

.annotation runtime Lio/rong/imkit/model/ProviderTag;
    messageContent = Lcom/yanhua/femv2/rongcloud/message/TransTextMessage;
    showPortrait = false
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 25
    const-class v0, Lcom/yanhua/femv2/rongcloud/provider/TransTextMessageProvider;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/rongcloud/provider/TransTextMessageProvider;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public bindView(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    .line 33
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/rongcloud/provider/TransTextMessageProvider$ViewHolder;

    .line 41
    iget-object p1, p1, Lcom/yanhua/femv2/rongcloud/provider/TransTextMessageProvider$ViewHolder;->message:Landroid/widget/TextView;

    check-cast p3, Lcom/yanhua/femv2/rongcloud/message/TransTextMessage;

    invoke-virtual {p3}, Lcom/yanhua/femv2/rongcloud/message/TransTextMessage;->getContent()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public bindView(Landroid/view/View;ILjava/lang/Object;)V
    .locals 1

    .line 81
    check-cast p3, Lio/rong/imkit/model/UIMessage;

    .line 82
    invoke-virtual {p3}, Lio/rong/imkit/model/UIMessage;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0, p3}, Lcom/yanhua/femv2/rongcloud/provider/TransTextMessageProvider;->bindView(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V

    return-void
.end method

.method public getContentSummary(Lio/rong/imlib/model/MessageContent;)Landroid/text/Spannable;
    .locals 1

    .line 48
    new-instance p1, Landroid/text/SpannableString;

    const-string v0, ""

    invoke-direct {p1, v0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    return-object p1
.end method

.method public newView(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    .line 68
    new-instance p2, Lcom/yanhua/femv2/rongcloud/provider/TransTextMessageProvider$ViewHolder;

    const/4 v0, 0x0

    invoke-direct {p2, v0}, Lcom/yanhua/femv2/rongcloud/provider/TransTextMessageProvider$ViewHolder;-><init>(Lcom/yanhua/femv2/rongcloud/provider/TransTextMessageProvider$1;)V

    .line 73
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const v1, 0x7f0c0165

    invoke-virtual {p1, v1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const v0, 0x7f0901df

    .line 74
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lcom/yanhua/femv2/rongcloud/provider/TransTextMessageProvider$ViewHolder;->message:Landroid/widget/TextView;

    .line 75
    invoke-virtual {p1, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    return-object p1
.end method

.method public onItemClick(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    return-void
.end method

.method public onItemLongClick(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    return-void
.end method

.method public onItemLongClickAction(Landroid/view/View;ILio/rong/imkit/model/UIMessage;)V
    .locals 0

    return-void
.end method
