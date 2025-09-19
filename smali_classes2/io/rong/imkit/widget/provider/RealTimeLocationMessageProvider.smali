.class public Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider;
.super Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;
.source "RealTimeLocationMessageProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider<",
        "Lio/rong/imlib/location/message/RealTimeLocationStartMessage;",
        ">;"
    }
.end annotation

.annotation runtime Lio/rong/imkit/model/ProviderTag;
    messageContent = Lio/rong/imlib/location/message/RealTimeLocationStartMessage;
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;-><init>()V

    return-void
.end method

.method static synthetic access$100(Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider;Landroid/view/View;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    .line 36
    invoke-direct {p0, p1, p2}, Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider;->joinMap(Landroid/view/View;Lio/rong/imkit/model/UIMessage;)V

    return-void
.end method

.method private joinMap(Landroid/view/View;Lio/rong/imkit/model/UIMessage;)V
    .locals 3

    .line 84
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    .line 85
    invoke-virtual {p2}, Lio/rong/imkit/model/UIMessage;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    invoke-virtual {p2}, Lio/rong/imkit/model/UIMessage;->getTargetId()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, v1, p2}, Lio/rong/imlib/RongIMClient;->getRealTimeLocationParticipants(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)Ljava/util/List;

    move-result-object p2

    .line 86
    invoke-static {}, Lio/rong/imkit/plugin/location/LocationManager;->getInstance()Lio/rong/imkit/plugin/location/LocationManager;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/plugin/location/LocationManager;->joinLocationSharing()I

    move-result v0

    if-nez v0, :cond_1

    .line 88
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    if-eqz p2, :cond_0

    .line 90
    check-cast p2, Ljava/util/ArrayList;

    const-string v1, "participants"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 92
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    :cond_1
    const/4 p2, 0x1

    const/4 v1, 0x0

    if-ne v0, p2, :cond_2

    .line 94
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    sget p2, Lio/rong/imkit/R$string;->rc_network_exception:I

    invoke-static {p1, p2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    :cond_2
    const/4 p2, 0x2

    if-ne v0, p2, :cond_3

    .line 96
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    sget p2, Lio/rong/imkit/R$string;->rc_location_sharing_exceed_max:I

    invoke-static {p1, p2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_3
    :goto_0
    return-void
.end method


# virtual methods
.method public bindView(Landroid/view/View;ILio/rong/imlib/location/message/RealTimeLocationStartMessage;Lio/rong/imkit/model/UIMessage;)V
    .locals 3

    .line 126
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider$ViewHolder;

    .line 128
    invoke-virtual {p4}, Lio/rong/imkit/model/UIMessage;->getMessageDirection()Lio/rong/imlib/model/Message$MessageDirection;

    move-result-object p2

    sget-object p3, Lio/rong/imlib/model/Message$MessageDirection;->SEND:Lio/rong/imlib/model/Message$MessageDirection;

    const/16 p4, 0x29

    const/16 v0, 0x1d

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-ne p2, p3, :cond_0

    .line 129
    iget-object p2, p1, Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider$ViewHolder;->message:Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lio/rong/imkit/R$drawable;->rc_icon_rt_message_right:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 130
    invoke-virtual {p2, v1, v1, v0, p4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 131
    iget-object p3, p1, Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider$ViewHolder;->message:Landroid/widget/TextView;

    sget p4, Lio/rong/imkit/R$drawable;->rc_ic_bubble_right:I

    invoke-virtual {p3, p4}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 132
    iget-object p3, p1, Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider$ViewHolder;->message:Landroid/widget/TextView;

    invoke-virtual {p3, v2, v2, p2, v2}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 133
    iget-object p1, p1, Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider$ViewHolder;->message:Landroid/widget/TextView;

    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object p2

    .line 134
    invoke-virtual {p2}, Lio/rong/imkit/RongContext;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lio/rong/imkit/R$string;->rc_real_time_location_sharing:I

    .line 135
    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 133
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 137
    :cond_0
    iget-object p2, p1, Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider$ViewHolder;->message:Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lio/rong/imkit/R$drawable;->rc_icon_rt_message_left:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 138
    invoke-virtual {p2, v1, v1, v0, p4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 139
    iget-object p3, p1, Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider$ViewHolder;->message:Landroid/widget/TextView;

    sget p4, Lio/rong/imkit/R$drawable;->rc_ic_bubble_left:I

    invoke-virtual {p3, p4}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 140
    iget-object p3, p1, Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider$ViewHolder;->message:Landroid/widget/TextView;

    invoke-virtual {p3, p2, v2, v2, v2}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 141
    iget-object p1, p1, Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider$ViewHolder;->message:Landroid/widget/TextView;

    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object p2

    .line 142
    invoke-virtual {p2}, Lio/rong/imkit/RongContext;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lio/rong/imkit/R$string;->rc_real_time_location_sharing:I

    .line 143
    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 141
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method

.method public bridge synthetic bindView(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    .line 35
    check-cast p3, Lio/rong/imlib/location/message/RealTimeLocationStartMessage;

    invoke-virtual {p0, p1, p2, p3, p4}, Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider;->bindView(Landroid/view/View;ILio/rong/imlib/location/message/RealTimeLocationStartMessage;Lio/rong/imkit/model/UIMessage;)V

    return-void
.end method

.method public getContentSummary(Landroid/content/Context;Lio/rong/imlib/location/message/RealTimeLocationStartMessage;)Landroid/text/Spannable;
    .locals 1

    if-eqz p2, :cond_0

    .line 60
    invoke-virtual {p2}, Lio/rong/imlib/location/message/RealTimeLocationStartMessage;->getContent()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 61
    new-instance p2, Landroid/text/SpannableString;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lio/rong/imkit/R$string;->rc_real_time_location_summary:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    return-object p2

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public bridge synthetic getContentSummary(Landroid/content/Context;Lio/rong/imlib/model/MessageContent;)Landroid/text/Spannable;
    .locals 0

    .line 35
    check-cast p2, Lio/rong/imlib/location/message/RealTimeLocationStartMessage;

    invoke-virtual {p0, p1, p2}, Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider;->getContentSummary(Landroid/content/Context;Lio/rong/imlib/location/message/RealTimeLocationStartMessage;)Landroid/text/Spannable;

    move-result-object p1

    return-object p1
.end method

.method public getContentSummary(Lio/rong/imlib/location/message/RealTimeLocationStartMessage;)Landroid/text/Spannable;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public bridge synthetic getContentSummary(Lio/rong/imlib/model/MessageContent;)Landroid/text/Spannable;
    .locals 0

    .line 35
    check-cast p1, Lio/rong/imlib/location/message/RealTimeLocationStartMessage;

    invoke-virtual {p0, p1}, Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider;->getContentSummary(Lio/rong/imlib/location/message/RealTimeLocationStartMessage;)Landroid/text/Spannable;

    move-result-object p1

    return-object p1
.end method

.method public newView(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    .line 45
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget p2, Lio/rong/imkit/R$layout;->rc_share_location_message:I

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 47
    new-instance p2, Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider$ViewHolder;

    invoke-direct {p2, v0}, Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider$ViewHolder;-><init>(Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider$1;)V

    const v0, 0x1020014

    .line 48
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider$ViewHolder;->message:Landroid/widget/TextView;

    .line 49
    invoke-virtual {p1, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    return-object p1
.end method

.method public onItemClick(Landroid/view/View;ILio/rong/imlib/location/message/RealTimeLocationStartMessage;Lio/rong/imkit/model/UIMessage;)V
    .locals 1

    .line 68
    invoke-virtual {p4}, Lio/rong/imkit/model/UIMessage;->getMessageDirection()Lio/rong/imlib/model/Message$MessageDirection;

    move-result-object p2

    sget-object p3, Lio/rong/imlib/model/Message$MessageDirection;->SEND:Lio/rong/imlib/model/Message$MessageDirection;

    if-ne p2, p3, :cond_0

    .line 69
    invoke-direct {p0, p1, p4}, Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider;->joinMap(Landroid/view/View;Lio/rong/imkit/model/UIMessage;)V

    goto :goto_0

    .line 71
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    .line 72
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget v0, Lio/rong/imkit/R$string;->rc_real_time_join_notification:I

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p3

    const-string v0, ""

    .line 71
    invoke-static {p2, v0, p3}, Lio/rong/imkit/utilities/PromptPopupDialog;->newInstance(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lio/rong/imkit/utilities/PromptPopupDialog;

    move-result-object p2

    .line 73
    new-instance p3, Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider$1;

    invoke-direct {p3, p0, p1, p4}, Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider$1;-><init>(Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider;Landroid/view/View;Lio/rong/imkit/model/UIMessage;)V

    invoke-virtual {p2, p3}, Lio/rong/imkit/utilities/PromptPopupDialog;->setPromptButtonClickedListener(Lio/rong/imkit/utilities/PromptPopupDialog$OnPromptButtonClickedListener;)Lio/rong/imkit/utilities/PromptPopupDialog;

    .line 79
    invoke-virtual {p2}, Lio/rong/imkit/utilities/PromptPopupDialog;->show()V

    :goto_0
    return-void
.end method

.method public bridge synthetic onItemClick(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    .line 35
    check-cast p3, Lio/rong/imlib/location/message/RealTimeLocationStartMessage;

    invoke-virtual {p0, p1, p2, p3, p4}, Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider;->onItemClick(Landroid/view/View;ILio/rong/imlib/location/message/RealTimeLocationStartMessage;Lio/rong/imkit/model/UIMessage;)V

    return-void
.end method

.method public onItemLongClick(Landroid/view/View;ILio/rong/imlib/location/message/RealTimeLocationStartMessage;Lio/rong/imkit/model/UIMessage;)V
    .locals 2

    .line 102
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider$ViewHolder;

    const/4 p3, 0x1

    .line 103
    iput-boolean p3, p2, Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider$ViewHolder;->longClick:Z

    .line 104
    instance-of p2, p1, Landroid/widget/TextView;

    if-eqz p2, :cond_0

    .line 105
    move-object p2, p1

    check-cast p2, Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 106
    instance-of v0, p2, Landroid/text/Spannable;

    if-eqz v0, :cond_0

    .line 107
    check-cast p2, Landroid/text/Spannable;

    invoke-static {p2}, Landroid/text/Selection;->removeSelection(Landroid/text/Spannable;)V

    .line 112
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    new-array p3, p3, [Ljava/lang/String;

    const/4 v0, 0x0

    .line 113
    sget v1, Lio/rong/imkit/R$string;->rc_dialog_item_message_delete:I

    invoke-virtual {p2, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    aput-object p2, p3, v0

    .line 115
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, p3}, Lio/rong/imkit/utilities/OptionsPopupDialog;->newInstance(Landroid/content/Context;[Ljava/lang/String;)Lio/rong/imkit/utilities/OptionsPopupDialog;

    move-result-object p1

    new-instance p2, Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider$2;

    invoke-direct {p2, p0, p4}, Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider$2;-><init>(Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider;Lio/rong/imkit/model/UIMessage;)V

    invoke-virtual {p1, p2}, Lio/rong/imkit/utilities/OptionsPopupDialog;->setOptionsPopupDialogListener(Lio/rong/imkit/utilities/OptionsPopupDialog$OnOptionsItemClickedListener;)Lio/rong/imkit/utilities/OptionsPopupDialog;

    move-result-object p1

    .line 121
    invoke-virtual {p1}, Lio/rong/imkit/utilities/OptionsPopupDialog;->show()V

    return-void
.end method

.method public bridge synthetic onItemLongClick(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
    .locals 0

    .line 35
    check-cast p3, Lio/rong/imlib/location/message/RealTimeLocationStartMessage;

    invoke-virtual {p0, p1, p2, p3, p4}, Lio/rong/imkit/widget/provider/RealTimeLocationMessageProvider;->onItemLongClick(Landroid/view/View;ILio/rong/imlib/location/message/RealTimeLocationStartMessage;Lio/rong/imkit/model/UIMessage;)V

    return-void
.end method
