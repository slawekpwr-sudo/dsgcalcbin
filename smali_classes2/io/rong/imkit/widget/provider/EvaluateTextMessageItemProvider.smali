.class public Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider;
.super Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;
.source "EvaluateTextMessageItemProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider<",
        "Lio/rong/message/TextMessage;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic bindView(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    .line 31
    check-cast p3, Lio/rong/message/TextMessage;

    invoke-virtual {p0, p1, p2, p3, p4}, Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider;->bindView(Landroid/view/View;ILio/rong/message/TextMessage;Lio/rong/imkit/model/UIMessage;)V

    return-void
.end method

.method public bindView(Landroid/view/View;ILio/rong/message/TextMessage;Lio/rong/imkit/model/UIMessage;)V
    .locals 9

    .line 85
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider$ViewHolder;

    .line 86
    invoke-virtual {p4}, Lio/rong/imkit/model/UIMessage;->getMessageDirection()Lio/rong/imlib/model/Message$MessageDirection;

    move-result-object v1

    sget-object v2, Lio/rong/imlib/model/Message$MessageDirection;->SEND:Lio/rong/imlib/model/Message$MessageDirection;

    if-ne v1, v2, :cond_0

    .line 87
    sget v1, Lio/rong/imkit/R$drawable;->rc_ic_bubble_right:I

    invoke-virtual {p1, v1}, Landroid/view/View;->setBackgroundResource(I)V

    goto :goto_0

    .line 89
    :cond_0
    sget v1, Lio/rong/imkit/R$drawable;->rc_ic_bubble_left:I

    invoke-virtual {p1, v1}, Landroid/view/View;->setBackgroundResource(I)V

    .line 91
    :goto_0
    invoke-virtual {p4}, Lio/rong/imkit/model/UIMessage;->getEvaluated()Z

    move-result v1

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    .line 92
    iget-object v1, v0, Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider$ViewHolder;->iv_yes:Landroid/widget/ImageView;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 93
    iget-object v1, v0, Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider$ViewHolder;->iv_no:Landroid/widget/ImageView;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 94
    iget-object v1, v0, Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider$ViewHolder;->iv_complete:Landroid/widget/ImageView;

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 95
    iget-object v1, v0, Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider$ViewHolder;->tv_prompt:Landroid/widget/TextView;

    const-string v2, "\u611f\u8c22\u60a8\u7684\u8bc4\u4ef7"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 97
    :cond_1
    iget-object v1, v0, Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider$ViewHolder;->iv_yes:Landroid/widget/ImageView;

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 98
    iget-object v1, v0, Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider$ViewHolder;->iv_no:Landroid/widget/ImageView;

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 99
    iget-object v1, v0, Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider$ViewHolder;->iv_complete:Landroid/widget/ImageView;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 100
    iget-object v1, v0, Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider$ViewHolder;->tv_prompt:Landroid/widget/TextView;

    const-string v2, "\u60a8\u5bf9\u6211\u7684\u56de\u7b54"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 102
    :goto_1
    iget-object v1, v0, Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider$ViewHolder;->iv_yes:Landroid/widget/ImageView;

    new-instance v2, Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider$1;

    invoke-direct {v2, p0, p4, v0}, Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider$1;-><init>(Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider;Lio/rong/imkit/model/UIMessage;Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider$ViewHolder;)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 125
    iget-object v1, v0, Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider$ViewHolder;->iv_no:Landroid/widget/ImageView;

    new-instance v2, Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider$2;

    invoke-direct {v2, p0, p4, v0}, Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider$2;-><init>(Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider;Lio/rong/imkit/model/UIMessage;Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider$ViewHolder;)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 146
    iget-object v1, v0, Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider$ViewHolder;->message:Lio/rong/imkit/widget/AutoLinkTextView;

    .line 147
    invoke-virtual {p4}, Lio/rong/imkit/model/UIMessage;->getTextMessageContent()Landroid/text/SpannableStringBuilder;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 148
    invoke-virtual {p4}, Lio/rong/imkit/model/UIMessage;->getTextMessageContent()Landroid/text/SpannableStringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v2

    .line 149
    invoke-virtual {p1}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object v3

    if-eqz v3, :cond_2

    const/16 v3, 0x1f4

    if-le v2, v3, :cond_2

    .line 150
    invoke-virtual {p1}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider$3;

    invoke-direct {v3, p0, v1, p4}, Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider$3;-><init>(Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider;Landroid/widget/TextView;Lio/rong/imkit/model/UIMessage;)V

    const-wide/16 v4, 0x32

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_2

    .line 157
    :cond_2
    invoke-virtual {p4}, Lio/rong/imkit/model/UIMessage;->getTextMessageContent()Landroid/text/SpannableStringBuilder;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 161
    :cond_3
    :goto_2
    iget-object v1, v0, Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider$ViewHolder;->message:Lio/rong/imkit/widget/AutoLinkTextView;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lio/rong/imkit/widget/AutoLinkTextView;->setClickable(Z)V

    .line 162
    iget-object v1, v0, Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider$ViewHolder;->message:Lio/rong/imkit/widget/AutoLinkTextView;

    new-instance v2, Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider$4;

    invoke-direct {v2, p0}, Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider$4;-><init>(Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider;)V

    invoke-virtual {v1, v2}, Lio/rong/imkit/widget/AutoLinkTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 167
    iget-object v1, v0, Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider$ViewHolder;->message:Lio/rong/imkit/widget/AutoLinkTextView;

    new-instance v8, Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider$5;

    move-object v2, v8

    move-object v3, p0

    move-object v4, p1

    move v5, p2

    move-object v6, p3

    move-object v7, p4

    invoke-direct/range {v2 .. v7}, Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider$5;-><init>(Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider;Landroid/view/View;ILio/rong/message/TextMessage;Lio/rong/imkit/model/UIMessage;)V

    invoke-virtual {v1, v8}, Lio/rong/imkit/widget/AutoLinkTextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 175
    iget-object p2, v0, Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider$ViewHolder;->message:Lio/rong/imkit/widget/AutoLinkTextView;

    new-instance p3, Lio/rong/imkit/widget/LinkTextViewMovementMethod;

    new-instance v0, Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider$6;

    invoke-direct {v0, p0, p1, p4}, Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider$6;-><init>(Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider;Landroid/view/View;Lio/rong/imkit/model/UIMessage;)V

    invoke-direct {p3, v0}, Lio/rong/imkit/widget/LinkTextViewMovementMethod;-><init>(Lio/rong/imkit/widget/ILinkClickListener;)V

    invoke-virtual {p2, p3}, Lio/rong/imkit/widget/AutoLinkTextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    return-void
.end method

.method public bridge synthetic getContentSummary(Landroid/content/Context;Lio/rong/imlib/model/MessageContent;)Landroid/text/Spannable;
    .locals 0

    .line 31
    check-cast p2, Lio/rong/message/TextMessage;

    invoke-virtual {p0, p1, p2}, Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider;->getContentSummary(Landroid/content/Context;Lio/rong/message/TextMessage;)Landroid/text/Spannable;

    move-result-object p1

    return-object p1
.end method

.method public getContentSummary(Landroid/content/Context;Lio/rong/message/TextMessage;)Landroid/text/Spannable;
    .locals 1

    const/4 p1, 0x0

    if-nez p2, :cond_0

    return-object p1

    .line 68
    :cond_0
    invoke-virtual {p2}, Lio/rong/message/TextMessage;->getContent()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 70
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    const/16 v0, 0x64

    if-le p1, v0, :cond_1

    const/4 p1, 0x0

    .line 71
    invoke-virtual {p2, p1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    .line 73
    :cond_1
    new-instance p1, Landroid/text/SpannableString;

    invoke-static {p2}, Lio/rong/imkit/emoticon/AndroidEmoji;->ensure(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    :cond_2
    return-object p1
.end method

.method public bridge synthetic getContentSummary(Lio/rong/imlib/model/MessageContent;)Landroid/text/Spannable;
    .locals 0

    .line 31
    check-cast p1, Lio/rong/message/TextMessage;

    invoke-virtual {p0, p1}, Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider;->getContentSummary(Lio/rong/message/TextMessage;)Landroid/text/Spannable;

    move-result-object p1

    return-object p1
.end method

.method public getContentSummary(Lio/rong/message/TextMessage;)Landroid/text/Spannable;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public newView(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    .line 45
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget p2, Lio/rong/imkit/R$layout;->rc_item_text_message_evaluate:I

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 47
    new-instance p2, Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider$ViewHolder;

    invoke-direct {p2, v0}, Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider$ViewHolder;-><init>(Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider$1;)V

    .line 48
    sget v0, Lio/rong/imkit/R$id;->evaluate_text:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lio/rong/imkit/widget/AutoLinkTextView;

    iput-object v0, p2, Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider$ViewHolder;->message:Lio/rong/imkit/widget/AutoLinkTextView;

    .line 49
    sget v0, Lio/rong/imkit/R$id;->tv_prompt:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider$ViewHolder;->tv_prompt:Landroid/widget/TextView;

    .line 50
    sget v0, Lio/rong/imkit/R$id;->iv_yes:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p2, Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider$ViewHolder;->iv_yes:Landroid/widget/ImageView;

    .line 51
    sget v0, Lio/rong/imkit/R$id;->iv_no:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p2, Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider$ViewHolder;->iv_no:Landroid/widget/ImageView;

    .line 52
    sget v0, Lio/rong/imkit/R$id;->iv_complete:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p2, Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider$ViewHolder;->iv_complete:Landroid/widget/ImageView;

    .line 53
    sget v0, Lio/rong/imkit/R$id;->layout_praise:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p2, Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider$ViewHolder;->layout_praise:Landroid/widget/RelativeLayout;

    .line 54
    invoke-virtual {p1, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    return-object p1
.end method

.method public bridge synthetic onItemClick(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    .line 31
    check-cast p3, Lio/rong/message/TextMessage;

    invoke-virtual {p0, p1, p2, p3, p4}, Lio/rong/imkit/widget/provider/EvaluateTextMessageItemProvider;->onItemClick(Landroid/view/View;ILio/rong/message/TextMessage;Lio/rong/imkit/model/UIMessage;)V

    return-void
.end method

.method public onItemClick(Landroid/view/View;ILio/rong/message/TextMessage;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    return-void
.end method
