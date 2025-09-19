.class public Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider;
.super Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;
.source "BargainingOrderMessageProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$ViewHolder;
    }
.end annotation

.annotation runtime Lio/rong/imkit/model/ProviderTag;
    messageContent = Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;
    showPortrait = true
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 36
    const-class v0, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public bindView(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
    .locals 1

    .line 44
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$ViewHolder;

    .line 46
    iget-object p2, p1, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$ViewHolder;->item_msg_ordertitle:Landroid/widget/TextView;

    move-object p4, p3

    check-cast p4, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;

    invoke-virtual {p4}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->getOrderTitle()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 47
    iget-object p2, p1, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$ViewHolder;->item_msg_ordersn:Landroid/widget/TextView;

    invoke-virtual {p4}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->getOrderSn()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 48
    iget-object p2, p1, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$ViewHolder;->item_msg_productprice:Landroid/widget/TextView;

    invoke-virtual {p4}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->getProductPrice()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 49
    iget-object p2, p1, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$ViewHolder;->item_msg_expressprice:Landroid/widget/TextView;

    invoke-virtual {p4}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->getExpressPrice()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 50
    iget-object p2, p1, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$ViewHolder;->item_msg_totalprice:Landroid/widget/TextView;

    invoke-virtual {p4}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->getTotalPrice()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 51
    iget-object p2, p1, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$ViewHolder;->item_msg_send:Landroid/widget/TextView;

    invoke-virtual {p4}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->getButtonTip()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 52
    invoke-virtual {p4}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->getMsgsendstatus()Ljava/lang/String;

    move-result-object p2

    const-string v0, "1"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 53
    iget-object p2, p1, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$ViewHolder;->item_msg_send:Landroid/widget/TextView;

    const/16 p4, 0x8

    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 54
    :cond_0
    invoke-virtual {p4}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->getMsgsendstatus()Ljava/lang/String;

    move-result-object p2

    const-string p4, "0"

    invoke-virtual {p4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 55
    iget-object p2, p1, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$ViewHolder;->item_msg_send:Landroid/widget/TextView;

    const/4 p4, 0x0

    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 57
    :cond_1
    :goto_0
    iget-object p1, p1, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$ViewHolder;->item_msg_send:Landroid/widget/TextView;

    new-instance p2, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1;

    invoke-direct {p2, p0, p3}, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1;-><init>(Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider;Lio/rong/imlib/model/MessageContent;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public bindView(Landroid/view/View;ILjava/lang/Object;)V
    .locals 1

    .line 155
    check-cast p3, Lio/rong/imkit/model/UIMessage;

    .line 156
    invoke-virtual {p3}, Lio/rong/imkit/model/UIMessage;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0, p3}, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider;->bindView(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V

    return-void
.end method

.method public getContentSummary(Lio/rong/imlib/model/MessageContent;)Landroid/text/Spannable;
    .locals 1

    .line 115
    new-instance p1, Landroid/text/SpannableString;

    const-string v0, ""

    invoke-direct {p1, v0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    return-object p1
.end method

.method public newView(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    .line 140
    new-instance p2, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$ViewHolder;

    const/4 v0, 0x0

    invoke-direct {p2, v0}, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$ViewHolder;-><init>(Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$1;)V

    .line 141
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const v1, 0x7f0c0164

    invoke-virtual {p1, v1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const v0, 0x7f0901eb

    .line 142
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$ViewHolder;->item_msg_ordertitle:Landroid/widget/TextView;

    const v0, 0x7f0901ea

    .line 143
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$ViewHolder;->item_msg_ordersn:Landroid/widget/TextView;

    const v0, 0x7f0901ec

    .line 144
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$ViewHolder;->item_msg_productprice:Landroid/widget/TextView;

    const v0, 0x7f0901e2

    .line 145
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$ViewHolder;->item_msg_expressprice:Landroid/widget/TextView;

    const v0, 0x7f0901f2

    .line 146
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$ViewHolder;->item_msg_totalprice:Landroid/widget/TextView;

    const v0, 0x7f0901ed

    .line 147
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider$ViewHolder;->item_msg_send:Landroid/widget/TextView;

    .line 149
    invoke-virtual {p1, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    return-object p1
.end method

.method public onItemClick(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
    .locals 1

    .line 120
    check-cast p3, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;

    invoke-virtual {p3}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;->getLink()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 122
    new-instance p3, Landroid/content/Intent;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p4

    const-class v0, Lcom/yanhua/femv2/activity/ShopActivity;

    invoke-direct {p3, p4, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p4, "load_url_key"

    .line 123
    invoke-virtual {p3, p4, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 124
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, p3}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :cond_0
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
