.class public Lcom/yanhua/femv2/adapter/SearchUserAdapter;
.super Landroid/widget/BaseAdapter;
.source "SearchUserAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/adapter/SearchUserAdapter$HolderView;
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private inflater:Landroid/view/LayoutInflater;

.field private userList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/BasicInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 24
    invoke-direct {p0, v0, p1}, Lcom/yanhua/femv2/adapter/SearchUserAdapter;-><init>(Ljava/util/List;Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/List;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/BasicInfo;",
            ">;",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    .line 27
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 28
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/SearchUserAdapter;->userList:Ljava/util/List;

    .line 29
    iput-object p2, p0, Lcom/yanhua/femv2/adapter/SearchUserAdapter;->context:Landroid/content/Context;

    .line 30
    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/adapter/SearchUserAdapter;->inflater:Landroid/view/LayoutInflater;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/SearchUserAdapter;->userList:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/SearchUserAdapter;->userList:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getUserList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/BasicInfo;",
            ">;"
        }
    .end annotation

    .line 34
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/SearchUserAdapter;->userList:Ljava/util/List;

    return-object v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4

    if-nez p2, :cond_0

    .line 61
    new-instance p2, Lcom/yanhua/femv2/adapter/SearchUserAdapter$HolderView;

    invoke-direct {p2, p0}, Lcom/yanhua/femv2/adapter/SearchUserAdapter$HolderView;-><init>(Lcom/yanhua/femv2/adapter/SearchUserAdapter;)V

    .line 62
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/SearchUserAdapter;->inflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0c00c9

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p3, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p3

    const v0, 0x7f090283

    .line 63
    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lcom/yanhua/femv2/adapter/SearchUserAdapter$HolderView;->nickNameView:Landroid/widget/TextView;

    const v0, 0x7f090068

    .line 64
    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p2, Lcom/yanhua/femv2/adapter/SearchUserAdapter$HolderView;->avatarView:Landroid/widget/ImageView;

    .line 65
    invoke-virtual {p3, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 67
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/yanhua/femv2/adapter/SearchUserAdapter$HolderView;

    move-object v3, p3

    move-object p3, p2

    move-object p2, v3

    .line 69
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/SearchUserAdapter;->userList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/model/tech/BasicInfo;

    .line 70
    iget-object v0, p2, Lcom/yanhua/femv2/adapter/SearchUserAdapter$HolderView;->nickNameView:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/BasicInfo;->getNickName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 71
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v0

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/BasicInfo;->getAvatar()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/yanhua/rong_yun_server/RongYunServer;->getAvatarUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 72
    iget-object v0, p0, Lcom/yanhua/femv2/adapter/SearchUserAdapter;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/squareup/picasso/Picasso;->with(Landroid/content/Context;)Lcom/squareup/picasso/Picasso;

    move-result-object v0

    .line 73
    invoke-virtual {v0, p1}, Lcom/squareup/picasso/Picasso;->load(Ljava/lang/String;)Lcom/squareup/picasso/RequestCreator;

    move-result-object p1

    const v0, 0x7f0e005f

    .line 74
    invoke-virtual {p1, v0}, Lcom/squareup/picasso/RequestCreator;->placeholder(I)Lcom/squareup/picasso/RequestCreator;

    move-result-object p1

    .line 75
    invoke-virtual {p1, v0}, Lcom/squareup/picasso/RequestCreator;->error(I)Lcom/squareup/picasso/RequestCreator;

    move-result-object p1

    iget-object p2, p2, Lcom/yanhua/femv2/adapter/SearchUserAdapter$HolderView;->avatarView:Landroid/widget/ImageView;

    .line 76
    invoke-virtual {p1, p2}, Lcom/squareup/picasso/RequestCreator;->into(Landroid/widget/ImageView;)V

    return-object p3
.end method

.method public setUserList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/BasicInfo;",
            ">;)V"
        }
    .end annotation

    .line 38
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/SearchUserAdapter;->userList:Ljava/util/List;

    .line 39
    invoke-virtual {p0}, Lcom/yanhua/femv2/adapter/SearchUserAdapter;->notifyDataSetChanged()V

    return-void
.end method
