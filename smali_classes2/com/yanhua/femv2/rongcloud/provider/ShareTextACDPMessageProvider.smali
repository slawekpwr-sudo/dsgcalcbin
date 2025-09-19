.class public Lcom/yanhua/femv2/rongcloud/provider/ShareTextACDPMessageProvider;
.super Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;
.source "ShareTextACDPMessageProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/rongcloud/provider/ShareTextACDPMessageProvider$ViewHolder;
    }
.end annotation

.annotation runtime Lio/rong/imkit/model/ProviderTag;
    messageContent = Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;
    showPortrait = true
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 26
    const-class v0, Lcom/yanhua/femv2/rongcloud/provider/ShareTextACDPMessageProvider;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/rongcloud/provider/ShareTextACDPMessageProvider;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public bindView(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    .line 34
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/rongcloud/provider/ShareTextACDPMessageProvider$ViewHolder;

    .line 36
    iget-object p2, p1, Lcom/yanhua/femv2/rongcloud/provider/ShareTextACDPMessageProvider$ViewHolder;->item_msg_sharetextacdp_title:Landroid/widget/TextView;

    check-cast p3, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;

    invoke-virtual {p3}, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;->getTitle()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 37
    iget-object p2, p1, Lcom/yanhua/femv2/rongcloud/provider/ShareTextACDPMessageProvider$ViewHolder;->item_msg_sharetextacdp_content:Landroid/widget/TextView;

    invoke-virtual {p3}, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;->getContent()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 38
    iget-object p1, p1, Lcom/yanhua/femv2/rongcloud/provider/ShareTextACDPMessageProvider$ViewHolder;->item_msg_sharetextacdp_link:Landroid/widget/TextView;

    invoke-virtual {p3}, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;->getLink()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public bindView(Landroid/view/View;ILjava/lang/Object;)V
    .locals 1

    .line 76
    check-cast p3, Lio/rong/imkit/model/UIMessage;

    .line 77
    invoke-virtual {p3}, Lio/rong/imkit/model/UIMessage;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0, p3}, Lcom/yanhua/femv2/rongcloud/provider/ShareTextACDPMessageProvider;->bindView(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V

    return-void
.end method

.method public getContentSummary(Lio/rong/imlib/model/MessageContent;)Landroid/text/Spannable;
    .locals 1

    .line 45
    new-instance p1, Landroid/text/SpannableString;

    const-string v0, ""

    invoke-direct {p1, v0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    return-object p1
.end method

.method public newView(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    .line 65
    new-instance p2, Lcom/yanhua/femv2/rongcloud/provider/ShareTextACDPMessageProvider$ViewHolder;

    const/4 v0, 0x0

    invoke-direct {p2, v0}, Lcom/yanhua/femv2/rongcloud/provider/ShareTextACDPMessageProvider$ViewHolder;-><init>(Lcom/yanhua/femv2/rongcloud/provider/ShareTextACDPMessageProvider$1;)V

    .line 66
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const v1, 0x7f0c016a

    invoke-virtual {p1, v1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const v0, 0x7f0901f0

    .line 67
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lcom/yanhua/femv2/rongcloud/provider/ShareTextACDPMessageProvider$ViewHolder;->item_msg_sharetextacdp_title:Landroid/widget/TextView;

    const v0, 0x7f0901ee

    .line 68
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lcom/yanhua/femv2/rongcloud/provider/ShareTextACDPMessageProvider$ViewHolder;->item_msg_sharetextacdp_content:Landroid/widget/TextView;

    const v0, 0x7f0901ef

    .line 69
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lcom/yanhua/femv2/rongcloud/provider/ShareTextACDPMessageProvider$ViewHolder;->item_msg_sharetextacdp_link:Landroid/widget/TextView;

    .line 70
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
