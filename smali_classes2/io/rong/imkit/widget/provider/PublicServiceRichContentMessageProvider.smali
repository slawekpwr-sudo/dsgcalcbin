.class public Lio/rong/imkit/widget/provider/PublicServiceRichContentMessageProvider;
.super Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;
.source "PublicServiceRichContentMessageProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/widget/provider/PublicServiceRichContentMessageProvider$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider<",
        "Lio/rong/message/PublicServiceRichContentMessage;",
        ">;"
    }
.end annotation

.annotation runtime Lio/rong/imkit/model/ProviderTag;
    centerInHorizontal = true
    messageContent = Lio/rong/message/PublicServiceRichContentMessage;
    showPortrait = false
    showSummaryWithName = false
.end annotation


# instance fields
.field private final TAG:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;-><init>()V

    .line 30
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imkit/widget/provider/PublicServiceRichContentMessageProvider;->TAG:Ljava/lang/String;

    return-void
.end method

.method private formatDate(JLjava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 64
    new-instance v0, Ljava/text/SimpleDateFormat;

    invoke-direct {v0, p3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 65
    new-instance p3, Ljava/util/Date;

    invoke-direct {p3, p1, p2}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, p3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public bridge synthetic bindView(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    .line 28
    check-cast p3, Lio/rong/message/PublicServiceRichContentMessage;

    invoke-virtual {p0, p1, p2, p3, p4}, Lio/rong/imkit/widget/provider/PublicServiceRichContentMessageProvider;->bindView(Landroid/view/View;ILio/rong/message/PublicServiceRichContentMessage;Lio/rong/imkit/model/UIMessage;)V

    return-void
.end method

.method public bindView(Landroid/view/View;ILio/rong/message/PublicServiceRichContentMessage;Lio/rong/imkit/model/UIMessage;)V
    .locals 1

    .line 50
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imkit/widget/provider/PublicServiceRichContentMessageProvider$ViewHolder;

    .line 52
    invoke-virtual {p4}, Lio/rong/imkit/model/UIMessage;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object p2

    check-cast p2, Lio/rong/message/PublicServiceRichContentMessage;

    .line 54
    invoke-virtual {p2}, Lio/rong/message/PublicServiceRichContentMessage;->getMessage()Lio/rong/message/RichContentItem;

    move-result-object p3

    if-eqz p3, :cond_0

    .line 55
    iget-object p3, p1, Lio/rong/imkit/widget/provider/PublicServiceRichContentMessageProvider$ViewHolder;->title:Landroid/widget/TextView;

    invoke-virtual {p2}, Lio/rong/message/PublicServiceRichContentMessage;->getMessage()Lio/rong/message/RichContentItem;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/message/RichContentItem;->getTitle()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 56
    iget-object p3, p1, Lio/rong/imkit/widget/provider/PublicServiceRichContentMessageProvider$ViewHolder;->description:Landroid/widget/TextView;

    invoke-virtual {p2}, Lio/rong/message/PublicServiceRichContentMessage;->getMessage()Lio/rong/message/RichContentItem;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/message/RichContentItem;->getDigest()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 57
    iget-object p3, p1, Lio/rong/imkit/widget/provider/PublicServiceRichContentMessageProvider$ViewHolder;->imageView:Lio/rong/imkit/widget/AsyncImageView;

    invoke-virtual {p2}, Lio/rong/message/PublicServiceRichContentMessage;->getMessage()Lio/rong/message/RichContentItem;

    move-result-object p2

    invoke-virtual {p2}, Lio/rong/message/RichContentItem;->getImageUrl()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p3, p2, v0}, Lio/rong/imkit/widget/AsyncImageView;->setResource(Ljava/lang/String;I)V

    .line 59
    :cond_0
    invoke-virtual {p4}, Lio/rong/imkit/model/UIMessage;->getReceivedTime()J

    move-result-wide p2

    const-string p4, "MM\u6708dd\u65e5 HH:mm"

    invoke-direct {p0, p2, p3, p4}, Lio/rong/imkit/widget/provider/PublicServiceRichContentMessageProvider;->formatDate(JLjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 60
    iget-object p1, p1, Lio/rong/imkit/widget/provider/PublicServiceRichContentMessageProvider$ViewHolder;->time:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public bridge synthetic getContentSummary(Landroid/content/Context;Lio/rong/imlib/model/MessageContent;)Landroid/text/Spannable;
    .locals 0

    .line 28
    check-cast p2, Lio/rong/message/PublicServiceRichContentMessage;

    invoke-virtual {p0, p1, p2}, Lio/rong/imkit/widget/provider/PublicServiceRichContentMessageProvider;->getContentSummary(Landroid/content/Context;Lio/rong/message/PublicServiceRichContentMessage;)Landroid/text/Spannable;

    move-result-object p1

    return-object p1
.end method

.method public getContentSummary(Landroid/content/Context;Lio/rong/message/PublicServiceRichContentMessage;)Landroid/text/Spannable;
    .locals 0

    if-eqz p2, :cond_0

    .line 75
    invoke-virtual {p2}, Lio/rong/message/PublicServiceRichContentMessage;->getMessage()Lio/rong/message/RichContentItem;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 76
    new-instance p1, Landroid/text/SpannableString;

    invoke-virtual {p2}, Lio/rong/message/PublicServiceRichContentMessage;->getMessage()Lio/rong/message/RichContentItem;

    move-result-object p2

    invoke-virtual {p2}, Lio/rong/message/RichContentItem;->getTitle()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    return-object p1

    .line 78
    :cond_0
    iget-object p1, p0, Lio/rong/imkit/widget/provider/PublicServiceRichContentMessageProvider;->TAG:Ljava/lang/String;

    const-string p2, "The content of the message is null! Check your message content!"

    invoke-static {p1, p2}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    new-instance p1, Landroid/text/SpannableString;

    const-string p2, ""

    invoke-direct {p1, p2}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    return-object p1
.end method

.method public bridge synthetic getContentSummary(Lio/rong/imlib/model/MessageContent;)Landroid/text/Spannable;
    .locals 0

    .line 28
    check-cast p1, Lio/rong/message/PublicServiceRichContentMessage;

    invoke-virtual {p0, p1}, Lio/rong/imkit/widget/provider/PublicServiceRichContentMessageProvider;->getContentSummary(Lio/rong/message/PublicServiceRichContentMessage;)Landroid/text/Spannable;

    move-result-object p1

    return-object p1
.end method

.method public getContentSummary(Lio/rong/message/PublicServiceRichContentMessage;)Landroid/text/Spannable;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public newView(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3

    .line 34
    new-instance p2, Lio/rong/imkit/widget/provider/PublicServiceRichContentMessageProvider$ViewHolder;

    invoke-direct {p2}, Lio/rong/imkit/widget/provider/PublicServiceRichContentMessageProvider$ViewHolder;-><init>()V

    .line 35
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lio/rong/imkit/R$layout;->rc_item_public_service_rich_content_message:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 37
    sget v0, Lio/rong/imkit/R$id;->rc_title:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lio/rong/imkit/widget/provider/PublicServiceRichContentMessageProvider$ViewHolder;->title:Landroid/widget/TextView;

    .line 38
    sget v0, Lio/rong/imkit/R$id;->rc_time:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lio/rong/imkit/widget/provider/PublicServiceRichContentMessageProvider$ViewHolder;->time:Landroid/widget/TextView;

    .line 39
    sget v0, Lio/rong/imkit/R$id;->rc_content:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lio/rong/imkit/widget/provider/PublicServiceRichContentMessageProvider$ViewHolder;->description:Landroid/widget/TextView;

    .line 40
    sget v0, Lio/rong/imkit/R$id;->rc_img:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lio/rong/imkit/widget/AsyncImageView;

    iput-object v0, p2, Lio/rong/imkit/widget/provider/PublicServiceRichContentMessageProvider$ViewHolder;->imageView:Lio/rong/imkit/widget/AsyncImageView;

    .line 42
    invoke-static {}, Lio/rong/imkit/utilities/RongUtils;->getScreenWidth()I

    move-result v0

    const/high16 v1, 0x42000000    # 32.0f

    invoke-static {v1}, Lio/rong/imkit/utilities/RongUtils;->dip2px(F)I

    move-result v1

    sub-int/2addr v0, v1

    .line 43
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v0, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 44
    invoke-virtual {p1, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    return-object p1
.end method

.method public bridge synthetic onItemClick(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    .line 28
    check-cast p3, Lio/rong/message/PublicServiceRichContentMessage;

    invoke-virtual {p0, p1, p2, p3, p4}, Lio/rong/imkit/widget/provider/PublicServiceRichContentMessageProvider;->onItemClick(Landroid/view/View;ILio/rong/message/PublicServiceRichContentMessage;Lio/rong/imkit/model/UIMessage;)V

    return-void
.end method

.method public onItemClick(Landroid/view/View;ILio/rong/message/PublicServiceRichContentMessage;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    .line 86
    invoke-virtual {p3}, Lio/rong/message/PublicServiceRichContentMessage;->getMessage()Lio/rong/message/RichContentItem;

    move-result-object p2

    invoke-virtual {p2}, Lio/rong/message/RichContentItem;->getUrl()Ljava/lang/String;

    move-result-object p2

    .line 88
    new-instance p3, Landroid/content/Intent;

    const-string p4, "io.rong.imkit.intent.action.webview"

    invoke-direct {p3, p4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 89
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p4

    invoke-virtual {p4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const-string p4, "url"

    .line 90
    invoke-virtual {p3, p4, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 91
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, p3}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
