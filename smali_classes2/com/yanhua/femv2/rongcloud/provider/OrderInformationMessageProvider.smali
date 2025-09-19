.class public Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider;
.super Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;
.source "OrderInformationMessageProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider$ViewHolder;
    }
.end annotation

.annotation runtime Lio/rong/imkit/model/ProviderTag;
    messageContent = Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;
    showPortrait = true
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 58
    const-class v0, Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 61
    invoke-direct {p0}, Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;-><init>()V

    return-void
.end method

.method private getJsonfromString(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 2

    .line 208
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 209
    new-instance p1, Lorg/json/JSONObject;

    const-string v1, "content"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-direct {p1, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 210
    new-instance p1, Lorg/json/JSONObject;

    const-string v1, "user"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-direct {p1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 214
    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public bindView(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    .line 67
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider$ViewHolder;

    .line 78
    :try_start_0
    iget-object p2, p1, Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider$ViewHolder;->msg_title:Landroid/widget/TextView;

    move-object p4, p3

    check-cast p4, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;

    invoke-virtual {p4}, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->getMsggoodsTitle()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 83
    iget-object p2, p1, Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider$ViewHolder;->imageView:Lcom/yanhua/femv2/ui/UrlImageView;

    move-object p4, p3

    check-cast p4, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;

    invoke-virtual {p4}, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->getMsggoodsPic()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p4}, Lcom/yanhua/femv2/ui/UrlImageView;->setImageURL(Ljava/lang/String;)V

    .line 87
    move-object p2, p3

    check-cast p2, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;

    invoke-virtual {p2}, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->getMsgsendstatus()Ljava/lang/String;

    move-result-object p2

    const-string p4, "1"

    .line 88
    invoke-virtual {p4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_0

    .line 89
    iget-object p2, p1, Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider$ViewHolder;->item_msg_send:Landroid/widget/TextView;

    const/16 p4, 0x8

    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const-string p4, "0"

    .line 90
    invoke-virtual {p4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 91
    iget-object p2, p1, Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider$ViewHolder;->item_msg_send:Landroid/widget/TextView;

    const/4 p4, 0x0

    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 93
    :cond_1
    :goto_0
    move-object p2, p3

    check-cast p2, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;

    invoke-virtual {p2}, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->getMsgid()Ljava/lang/String;

    move-result-object p2

    .line 95
    iget-object p1, p1, Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider$ViewHolder;->item_msg_send:Landroid/widget/TextView;

    new-instance p4, Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider$1;

    invoke-direct {p4, p0, p2, p3}, Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider$1;-><init>(Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider;Ljava/lang/String;Lio/rong/imlib/model/MessageContent;)V

    invoke-virtual {p1, p4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 146
    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    :goto_1
    return-void
.end method

.method public bindView(Landroid/view/View;ILjava/lang/Object;)V
    .locals 1

    .line 191
    check-cast p3, Lio/rong/imkit/model/UIMessage;

    .line 192
    invoke-virtual {p3}, Lio/rong/imkit/model/UIMessage;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0, p3}, Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider;->bindView(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V

    return-void
.end method

.method public getContentSummary(Lio/rong/imlib/model/MessageContent;)Landroid/text/Spannable;
    .locals 1

    .line 154
    new-instance p1, Landroid/text/SpannableString;

    const-string v0, ""

    invoke-direct {p1, v0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    return-object p1
.end method

.method public newView(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    .line 179
    new-instance p2, Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider$ViewHolder;

    const/4 v0, 0x0

    invoke-direct {p2, v0}, Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider$ViewHolder;-><init>(Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider$1;)V

    .line 180
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const v1, 0x7f0c0169

    invoke-virtual {p1, v1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const v0, 0x7f0901f1

    .line 181
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider$ViewHolder;->msg_title:Landroid/widget/TextView;

    const v0, 0x7f0901e1

    .line 182
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider$ViewHolder;->msg_desc:Landroid/widget/TextView;

    const v0, 0x7f0901e3

    .line 183
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/ui/UrlImageView;

    iput-object v0, p2, Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider$ViewHolder;->imageView:Lcom/yanhua/femv2/ui/UrlImageView;

    const v0, 0x7f0901ed

    .line 184
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider$ViewHolder;->item_msg_send:Landroid/widget/TextView;

    .line 185
    invoke-virtual {p1, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    return-object p1
.end method

.method public onItemClick(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
    .locals 1

    .line 159
    check-cast p3, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;

    invoke-virtual {p3}, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;->getMsggoodsLink()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 161
    new-instance p3, Landroid/content/Intent;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p4

    const-class v0, Lcom/yanhua/femv2/activity/ShopActivity;

    invoke-direct {p3, p4, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p4, "load_url_key"

    .line 162
    invoke-virtual {p3, p4, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 163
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
