.class public Lcom/yanhua/femv2/adapter/FriendRelationAdapter;
.super Lcom/yanhua/femv2/adapter/BaseArrayAdapter;
.source "FriendRelationAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/adapter/FriendRelationAdapter$UserEventCallback;,
        Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field private cInitial:Ljava/lang/String;

.field private callback:Lcom/yanhua/femv2/adapter/FriendRelationAdapter$UserEventCallback;

.field private context:Landroid/content/Context;

.field private mDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

.field viewHolder:Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 27
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/adapter/BaseArrayAdapter;-><init>(Landroid/content/Context;)V

    const-string v0, ""

    .line 22
    iput-object v0, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->cInitial:Ljava/lang/String;

    const/4 v0, 0x0

    .line 24
    iput-object v0, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;

    .line 28
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->context:Landroid/content/Context;

    .line 29
    instance-of v0, p1, Lcom/yanhua/femv2/adapter/FriendRelationAdapter$UserEventCallback;

    if-eqz v0, :cond_0

    .line 30
    check-cast p1, Lcom/yanhua/femv2/adapter/FriendRelationAdapter$UserEventCallback;

    iput-object p1, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->callback:Lcom/yanhua/femv2/adapter/FriendRelationAdapter$UserEventCallback;

    :cond_0
    return-void
.end method

.method private closeProgressDiaglog()V
    .locals 1

    .line 194
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->mDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 195
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->mDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->dismiss()V

    :cond_0
    return-void
.end method

.method private showProgressDiaglog()V
    .locals 2

    .line 182
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->mDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    if-nez v0, :cond_0

    .line 183
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->createDialog(Landroid/content/Context;)Lcom/yanhua/femv2/ui/CustomProgressDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->mDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    .line 185
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->mDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->dismissAndShowImg(Z)Lcom/yanhua/femv2/ui/CustomProgressDialog;

    .line 186
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->mDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->setCancelable(Z)V

    .line 187
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->mDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->setMessage(Ljava/lang/String;)Lcom/yanhua/femv2/ui/CustomProgressDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->show()V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getData()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 40
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->mObjects:Ljava/util/List;

    return-object v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    if-nez p2, :cond_0

    .line 65
    new-instance p2, Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;

    const/4 p3, 0x0

    invoke-direct {p2, p3}, Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;-><init>(Lcom/yanhua/femv2/adapter/FriendRelationAdapter$1;)V

    iput-object p2, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;

    .line 66
    iget-object p2, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v0, 0x7f0c00b6

    invoke-virtual {p2, v0, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 67
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;

    const v0, 0x7f0901c0

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;->icon_img:Landroid/widget/ImageView;

    .line 68
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;

    const v0, 0x7f090286

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;->nickName:Landroid/widget/TextView;

    .line 69
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;

    const v0, 0x7f090500

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;->userName:Landroid/widget/TextView;

    .line 70
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;

    const v0, 0x7f0900f8

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;->decrible:Landroid/widget/TextView;

    .line 71
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;

    const v0, 0x7f09004a

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;->add_friend_bt:Landroid/widget/TextView;

    .line 72
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;

    const v0, 0x7f0903ce

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;->refuse_friend_bt:Landroid/widget/TextView;

    .line 73
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;

    iget-object p3, p3, Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;->add_friend_bt:Landroid/widget/TextView;

    invoke-virtual {p3, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 74
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;

    iget-object p3, p3, Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;->refuse_friend_bt:Landroid/widget/TextView;

    invoke-virtual {p3, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 75
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;

    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 77
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;

    iput-object p3, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;

    .line 79
    :goto_0
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;

    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 80
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;

    iget-object p3, p3, Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;->add_friend_bt:Landroid/widget/TextView;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 81
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;

    iget-object p3, p3, Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;->refuse_friend_bt:Landroid/widget/TextView;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 82
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/model/tech/TechInfo;

    .line 83
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getNickName()Ljava/lang/String;

    move-result-object p3

    .line 86
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getRelation()I

    move-result v0

    .line 87
    iget-object v1, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;

    iget-object v1, v1, Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;->nickName:Landroid/widget/TextView;

    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 89
    iget-object p3, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->context:Landroid/content/Context;

    invoke-static {p3}, Lcom/squareup/picasso/Picasso;->with(Landroid/content/Context;)Lcom/squareup/picasso/Picasso;

    move-result-object p3

    .line 90
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v1

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getAvatar()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/yanhua/rong_yun_server/RongYunServer;->getAvatarUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Lcom/squareup/picasso/Picasso;->load(Ljava/lang/String;)Lcom/squareup/picasso/RequestCreator;

    move-result-object p1

    const p3, 0x7f0e005f

    .line 91
    invoke-virtual {p1, p3}, Lcom/squareup/picasso/RequestCreator;->placeholder(I)Lcom/squareup/picasso/RequestCreator;

    move-result-object p1

    .line 92
    invoke-virtual {p1, p3}, Lcom/squareup/picasso/RequestCreator;->error(I)Lcom/squareup/picasso/RequestCreator;

    move-result-object p1

    iget-object p3, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;

    iget-object p3, p3, Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;->icon_img:Landroid/widget/ImageView;

    .line 93
    invoke-virtual {p1, p3}, Lcom/squareup/picasso/RequestCreator;->into(Landroid/widget/ImageView;)V

    const/4 p1, 0x1

    const/16 p3, 0x8

    if-eq v0, p1, :cond_4

    const/4 p1, 0x2

    if-eq v0, p1, :cond_3

    const/4 p1, 0x3

    if-eq v0, p1, :cond_2

    const/4 p1, 0x4

    if-eq v0, p1, :cond_1

    goto :goto_1

    .line 111
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;

    iget-object p1, p1, Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;->decrible:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1

    .line 106
    :cond_2
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;

    iget-object p1, p1, Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;->decrible:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->context:Landroid/content/Context;

    const v1, 0x7f1003c1

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 107
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;

    iget-object p1, p1, Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;->add_friend_bt:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 108
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;

    iget-object p1, p1, Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;->refuse_friend_bt:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1

    .line 101
    :cond_3
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;

    iget-object p1, p1, Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;->decrible:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->context:Landroid/content/Context;

    const v1, 0x7f100046

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 102
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;

    iget-object p1, p1, Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;->add_friend_bt:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 103
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;

    iget-object p1, p1, Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;->refuse_friend_bt:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1

    .line 96
    :cond_4
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;

    iget-object p1, p1, Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;->decrible:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->context:Landroid/content/Context;

    const v1, 0x7f1005ba

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 97
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;

    iget-object p1, p1, Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;->add_friend_bt:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 98
    iget-object p1, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->viewHolder:Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;

    iget-object p1, p1, Lcom/yanhua/femv2/adapter/FriendRelationAdapter$ViewHolder;->refuse_friend_bt:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_1
    return-object p2
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 124
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f09004a

    if-eq v0, v1, :cond_1

    const v1, 0x7f0903ce

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 146
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->callback:Lcom/yanhua/femv2/adapter/FriendRelationAdapter$UserEventCallback;

    if-eqz v0, :cond_2

    .line 147
    iget-object v1, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->mObjects:Ljava/util/List;

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-interface {v0, p1}, Lcom/yanhua/femv2/adapter/FriendRelationAdapter$UserEventCallback;->onRejectFriend(Lcom/yanhua/femv2/model/tech/TechInfo;)V

    goto :goto_0

    .line 126
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->callback:Lcom/yanhua/femv2/adapter/FriendRelationAdapter$UserEventCallback;

    if-eqz v0, :cond_2

    .line 127
    iget-object v1, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->mObjects:Ljava/util/List;

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-interface {v0, p1}, Lcom/yanhua/femv2/adapter/FriendRelationAdapter$UserEventCallback;->onAcceptFriend(Lcom/yanhua/femv2/model/tech/TechInfo;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public setData(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/TechInfo;",
            ">;)V"
        }
    .end annotation

    .line 35
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 36
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/FriendRelationAdapter;->mObjects:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method
