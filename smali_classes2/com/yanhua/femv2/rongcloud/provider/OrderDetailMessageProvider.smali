.class public Lcom/yanhua/femv2/rongcloud/provider/OrderDetailMessageProvider;
.super Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;
.source "OrderDetailMessageProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/rongcloud/provider/OrderDetailMessageProvider$ViewHolder;
    }
.end annotation

.annotation runtime Lio/rong/imkit/model/ProviderTag;
    messageContent = Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;
    showPortrait = true
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 32
    const-class v0, Lcom/yanhua/femv2/rongcloud/provider/OrderDetailMessageProvider;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/rongcloud/provider/OrderDetailMessageProvider;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public bindView(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
    .locals 1

    .line 41
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/yanhua/femv2/rongcloud/provider/OrderDetailMessageProvider$ViewHolder;

    .line 43
    iget-object p4, p2, Lcom/yanhua/femv2/rongcloud/provider/OrderDetailMessageProvider$ViewHolder;->item_msg_orderdetail_title:Landroid/widget/TextView;

    check-cast p3, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;

    invoke-virtual {p3}, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->getOrderTitle()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 44
    iget-object p4, p2, Lcom/yanhua/femv2/rongcloud/provider/OrderDetailMessageProvider$ViewHolder;->item_msg_orderdetail_status:Landroid/widget/TextView;

    invoke-virtual {p3}, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->getOrderStatus()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 45
    iget-object p4, p2, Lcom/yanhua/femv2/rongcloud/provider/OrderDetailMessageProvider$ViewHolder;->item_msg_orderdetail_sn:Landroid/widget/TextView;

    invoke-virtual {p3}, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->getOrderSn()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 46
    iget-object p4, p2, Lcom/yanhua/femv2/rongcloud/provider/OrderDetailMessageProvider$ViewHolder;->item_msg_orderdetail_goosnum:Landroid/widget/TextView;

    invoke-virtual {p3}, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->getOrderGoodsNum()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 48
    iget-object p4, p2, Lcom/yanhua/femv2/rongcloud/provider/OrderDetailMessageProvider$ViewHolder;->item_msg_orderdetail_img:Lcom/yanhua/femv2/ui/UrlImageView;

    invoke-virtual {p3}, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;->getLink()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p4, p3}, Lcom/yanhua/femv2/ui/UrlImageView;->setImageURL(Ljava/lang/String;)V

    .line 49
    iget-object p3, p2, Lcom/yanhua/femv2/rongcloud/provider/OrderDetailMessageProvider$ViewHolder;->item_msg_orderdetail_copy:Landroid/widget/TextView;

    new-instance p4, Lcom/yanhua/femv2/rongcloud/provider/OrderDetailMessageProvider$1;

    invoke-direct {p4, p0, p1, p2}, Lcom/yanhua/femv2/rongcloud/provider/OrderDetailMessageProvider$1;-><init>(Lcom/yanhua/femv2/rongcloud/provider/OrderDetailMessageProvider;Landroid/view/View;Lcom/yanhua/femv2/rongcloud/provider/OrderDetailMessageProvider$ViewHolder;)V

    invoke-virtual {p3, p4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public bindView(Landroid/view/View;ILjava/lang/Object;)V
    .locals 1

    .line 99
    check-cast p3, Lio/rong/imkit/model/UIMessage;

    .line 100
    invoke-virtual {p3}, Lio/rong/imkit/model/UIMessage;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0, p3}, Lcom/yanhua/femv2/rongcloud/provider/OrderDetailMessageProvider;->bindView(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V

    return-void
.end method

.method public getContentSummary(Lio/rong/imlib/model/MessageContent;)Landroid/text/Spannable;
    .locals 1

    .line 64
    new-instance p1, Landroid/text/SpannableString;

    const-string v0, ""

    invoke-direct {p1, v0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    return-object p1
.end method

.method public newView(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    .line 85
    new-instance p2, Lcom/yanhua/femv2/rongcloud/provider/OrderDetailMessageProvider$ViewHolder;

    const/4 v0, 0x0

    invoke-direct {p2, v0}, Lcom/yanhua/femv2/rongcloud/provider/OrderDetailMessageProvider$ViewHolder;-><init>(Lcom/yanhua/femv2/rongcloud/provider/OrderDetailMessageProvider$1;)V

    .line 86
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const v1, 0x7f0c0168

    invoke-virtual {p1, v1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const v0, 0x7f0901e9

    .line 87
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lcom/yanhua/femv2/rongcloud/provider/OrderDetailMessageProvider$ViewHolder;->item_msg_orderdetail_title:Landroid/widget/TextView;

    const v0, 0x7f0901e8

    .line 88
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lcom/yanhua/femv2/rongcloud/provider/OrderDetailMessageProvider$ViewHolder;->item_msg_orderdetail_status:Landroid/widget/TextView;

    const v0, 0x7f0901e7

    .line 89
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lcom/yanhua/femv2/rongcloud/provider/OrderDetailMessageProvider$ViewHolder;->item_msg_orderdetail_sn:Landroid/widget/TextView;

    const v0, 0x7f0901e5

    .line 90
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lcom/yanhua/femv2/rongcloud/provider/OrderDetailMessageProvider$ViewHolder;->item_msg_orderdetail_goosnum:Landroid/widget/TextView;

    const v0, 0x7f0901e4

    .line 91
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lcom/yanhua/femv2/rongcloud/provider/OrderDetailMessageProvider$ViewHolder;->item_msg_orderdetail_copy:Landroid/widget/TextView;

    const v0, 0x7f0901e6

    .line 92
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/ui/UrlImageView;

    iput-object v0, p2, Lcom/yanhua/femv2/rongcloud/provider/OrderDetailMessageProvider$ViewHolder;->item_msg_orderdetail_img:Lcom/yanhua/femv2/ui/UrlImageView;

    .line 93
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
