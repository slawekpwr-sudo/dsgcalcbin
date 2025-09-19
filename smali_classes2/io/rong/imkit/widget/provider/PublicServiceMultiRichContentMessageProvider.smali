.class public Lio/rong/imkit/widget/provider/PublicServiceMultiRichContentMessageProvider;
.super Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;
.source "PublicServiceMultiRichContentMessageProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/widget/provider/PublicServiceMultiRichContentMessageProvider$PublicAccountMsgAdapter;,
        Lio/rong/imkit/widget/provider/PublicServiceMultiRichContentMessageProvider$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider<",
        "Lio/rong/message/PublicServiceMultiRichContentMessage;",
        ">;"
    }
.end annotation

.annotation runtime Lio/rong/imkit/model/ProviderTag;
    centerInHorizontal = true
    messageContent = Lio/rong/message/PublicServiceMultiRichContentMessage;
    showPortrait = false
    showSummaryWithName = false
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;-><init>()V

    return-void
.end method

.method private getListViewHeight(Landroid/widget/ListView;)I
    .locals 4

    .line 76
    invoke-virtual {p1}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 77
    :goto_0
    invoke-interface {v0}, Landroid/widget/ListAdapter;->getCount()I

    move-result v3

    if-ge v1, v3, :cond_0

    const/4 v3, 0x0

    .line 78
    invoke-interface {v0, v1, v3, p1}, Landroid/widget/ListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    .line 79
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    iget v3, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return v2
.end method


# virtual methods
.method public bridge synthetic bindView(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    .line 31
    check-cast p3, Lio/rong/message/PublicServiceMultiRichContentMessage;

    invoke-virtual {p0, p1, p2, p3, p4}, Lio/rong/imkit/widget/provider/PublicServiceMultiRichContentMessageProvider;->bindView(Landroid/view/View;ILio/rong/message/PublicServiceMultiRichContentMessage;Lio/rong/imkit/model/UIMessage;)V

    return-void
.end method

.method public bindView(Landroid/view/View;ILio/rong/message/PublicServiceMultiRichContentMessage;Lio/rong/imkit/model/UIMessage;)V
    .locals 2

    .line 36
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/rong/imkit/widget/provider/PublicServiceMultiRichContentMessageProvider$ViewHolder;

    .line 37
    invoke-virtual {p3}, Lio/rong/message/PublicServiceMultiRichContentMessage;->getMessages()Ljava/util/ArrayList;

    move-result-object p3

    .line 39
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result p4

    if-lez p4, :cond_0

    .line 40
    iget-object p4, p2, Lio/rong/imkit/widget/provider/PublicServiceMultiRichContentMessageProvider$ViewHolder;->tv:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/message/RichContentItem;

    invoke-virtual {v1}, Lio/rong/message/RichContentItem;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p4, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 41
    iget-object p4, p2, Lio/rong/imkit/widget/provider/PublicServiceMultiRichContentMessageProvider$ViewHolder;->iv:Lio/rong/imkit/widget/AsyncImageView;

    invoke-virtual {p3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/message/RichContentItem;

    invoke-virtual {v1}, Lio/rong/message/RichContentItem;->getImageUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p4, v1, v0}, Lio/rong/imkit/widget/AsyncImageView;->setResource(Ljava/lang/String;I)V

    .line 45
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p4

    .line 47
    new-instance v0, Lio/rong/imkit/widget/provider/PublicServiceMultiRichContentMessageProvider$PublicAccountMsgAdapter;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p3}, Lio/rong/imkit/widget/provider/PublicServiceMultiRichContentMessageProvider$PublicAccountMsgAdapter;-><init>(Landroid/content/Context;Ljava/util/ArrayList;)V

    .line 48
    iget-object v1, p2, Lio/rong/imkit/widget/provider/PublicServiceMultiRichContentMessageProvider$ViewHolder;->lv:Landroid/widget/ListView;

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 50
    iget-object v0, p2, Lio/rong/imkit/widget/provider/PublicServiceMultiRichContentMessageProvider$ViewHolder;->lv:Landroid/widget/ListView;

    new-instance v1, Lio/rong/imkit/widget/provider/PublicServiceMultiRichContentMessageProvider$1;

    invoke-direct {v1, p0, p3, p1}, Lio/rong/imkit/widget/provider/PublicServiceMultiRichContentMessageProvider$1;-><init>(Lio/rong/imkit/widget/provider/PublicServiceMultiRichContentMessageProvider;Ljava/util/ArrayList;Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 65
    iget-object p3, p2, Lio/rong/imkit/widget/provider/PublicServiceMultiRichContentMessageProvider$ViewHolder;->lv:Landroid/widget/ListView;

    invoke-direct {p0, p3}, Lio/rong/imkit/widget/provider/PublicServiceMultiRichContentMessageProvider;->getListViewHeight(Landroid/widget/ListView;)I

    move-result p3

    iget p2, p2, Lio/rong/imkit/widget/provider/PublicServiceMultiRichContentMessageProvider$ViewHolder;->height:I

    add-int/2addr p3, p2

    .line 66
    iput p3, p4, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 67
    invoke-static {}, Lio/rong/imkit/utilities/RongUtils;->getScreenWidth()I

    move-result p2

    const/high16 p3, 0x42000000    # 32.0f

    invoke-static {p3}, Lio/rong/imkit/utilities/RongUtils;->dip2px(F)I

    move-result p3

    sub-int/2addr p2, p3

    iput p2, p4, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 69
    invoke-virtual {p1, p4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 70
    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method public bridge synthetic getContentSummary(Landroid/content/Context;Lio/rong/imlib/model/MessageContent;)Landroid/text/Spannable;
    .locals 0

    .line 31
    check-cast p2, Lio/rong/message/PublicServiceMultiRichContentMessage;

    invoke-virtual {p0, p1, p2}, Lio/rong/imkit/widget/provider/PublicServiceMultiRichContentMessageProvider;->getContentSummary(Landroid/content/Context;Lio/rong/message/PublicServiceMultiRichContentMessage;)Landroid/text/Spannable;

    move-result-object p1

    return-object p1
.end method

.method public getContentSummary(Landroid/content/Context;Lio/rong/message/PublicServiceMultiRichContentMessage;)Landroid/text/Spannable;
    .locals 1

    .line 91
    invoke-virtual {p2}, Lio/rong/message/PublicServiceMultiRichContentMessage;->getMessages()Ljava/util/ArrayList;

    move-result-object p1

    .line 92
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_0

    .line 93
    new-instance p1, Landroid/text/SpannableString;

    invoke-virtual {p2}, Lio/rong/message/PublicServiceMultiRichContentMessage;->getMessages()Ljava/util/ArrayList;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/rong/message/RichContentItem;

    invoke-virtual {p2}, Lio/rong/message/RichContentItem;->getTitle()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public bridge synthetic getContentSummary(Lio/rong/imlib/model/MessageContent;)Landroid/text/Spannable;
    .locals 0

    .line 31
    check-cast p1, Lio/rong/message/PublicServiceMultiRichContentMessage;

    invoke-virtual {p0, p1}, Lio/rong/imkit/widget/provider/PublicServiceMultiRichContentMessageProvider;->getContentSummary(Lio/rong/message/PublicServiceMultiRichContentMessage;)Landroid/text/Spannable;

    move-result-object p1

    return-object p1
.end method

.method public getContentSummary(Lio/rong/message/PublicServiceMultiRichContentMessage;)Landroid/text/Spannable;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public newView(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    .line 128
    new-instance p2, Lio/rong/imkit/widget/provider/PublicServiceMultiRichContentMessageProvider$ViewHolder;

    invoke-direct {p2}, Lio/rong/imkit/widget/provider/PublicServiceMultiRichContentMessageProvider$ViewHolder;-><init>()V

    .line 130
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lio/rong/imkit/R$layout;->rc_item_public_service_multi_rich_content_message:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 131
    sget v0, Lio/rong/imkit/R$id;->rc_list:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p2, Lio/rong/imkit/widget/provider/PublicServiceMultiRichContentMessageProvider$ViewHolder;->lv:Landroid/widget/ListView;

    .line 132
    sget v0, Lio/rong/imkit/R$id;->rc_img:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lio/rong/imkit/widget/AsyncImageView;

    iput-object v0, p2, Lio/rong/imkit/widget/provider/PublicServiceMultiRichContentMessageProvider$ViewHolder;->iv:Lio/rong/imkit/widget/AsyncImageView;

    .line 133
    sget v0, Lio/rong/imkit/R$id;->rc_txt:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lio/rong/imkit/widget/provider/PublicServiceMultiRichContentMessageProvider$ViewHolder;->tv:Landroid/widget/TextView;

    const/4 v0, 0x0

    .line 134
    invoke-virtual {p1, v0, v0}, Landroid/view/View;->measure(II)V

    .line 135
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    iput v0, p2, Lio/rong/imkit/widget/provider/PublicServiceMultiRichContentMessageProvider$ViewHolder;->height:I

    .line 136
    invoke-virtual {p1, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    return-object p1
.end method

.method public bridge synthetic onItemClick(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    .line 31
    check-cast p3, Lio/rong/message/PublicServiceMultiRichContentMessage;

    invoke-virtual {p0, p1, p2, p3, p4}, Lio/rong/imkit/widget/provider/PublicServiceMultiRichContentMessageProvider;->onItemClick(Landroid/view/View;ILio/rong/message/PublicServiceMultiRichContentMessage;Lio/rong/imkit/model/UIMessage;)V

    return-void
.end method

.method public onItemClick(Landroid/view/View;ILio/rong/message/PublicServiceMultiRichContentMessage;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    .line 101
    invoke-virtual {p3}, Lio/rong/message/PublicServiceMultiRichContentMessage;->getMessages()Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-nez p2, :cond_0

    return-void

    .line 109
    :cond_0
    invoke-virtual {p3}, Lio/rong/message/PublicServiceMultiRichContentMessage;->getMessages()Ljava/util/ArrayList;

    move-result-object p2

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/rong/message/RichContentItem;

    invoke-virtual {p2}, Lio/rong/message/RichContentItem;->getUrl()Ljava/lang/String;

    move-result-object p2

    .line 111
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 112
    new-instance p3, Landroid/content/Intent;

    const-string p4, "io.rong.imkit.intent.action.webview"

    invoke-direct {p3, p4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 113
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const-string p4, "url"

    .line 114
    invoke-virtual {p3, p4, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 115
    invoke-virtual {p1, p3}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
