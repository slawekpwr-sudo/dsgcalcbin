.class Lio/rong/imkit/fragment/PublicServiceSearchFragment$PublicServiceListAdapter;
.super Lio/rong/imkit/widget/adapter/BaseAdapter;
.source "PublicServiceSearchFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/fragment/PublicServiceSearchFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PublicServiceListAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/fragment/PublicServiceSearchFragment$PublicServiceListAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/rong/imkit/widget/adapter/BaseAdapter<",
        "Lio/rong/imlib/model/PublicServiceProfile;",
        ">;"
    }
.end annotation


# instance fields
.field mInflater:Landroid/view/LayoutInflater;

.field final synthetic this$0:Lio/rong/imkit/fragment/PublicServiceSearchFragment;


# direct methods
.method public constructor <init>(Lio/rong/imkit/fragment/PublicServiceSearchFragment;Landroid/content/Context;)V
    .locals 0

    .line 110
    iput-object p1, p0, Lio/rong/imkit/fragment/PublicServiceSearchFragment$PublicServiceListAdapter;->this$0:Lio/rong/imkit/fragment/PublicServiceSearchFragment;

    invoke-direct {p0}, Lio/rong/imkit/widget/adapter/BaseAdapter;-><init>()V

    .line 111
    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imkit/fragment/PublicServiceSearchFragment$PublicServiceListAdapter;->mInflater:Landroid/view/LayoutInflater;

    return-void
.end method


# virtual methods
.method protected bindView(Landroid/view/View;ILio/rong/imlib/model/PublicServiceProfile;)V
    .locals 1

    .line 128
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imkit/fragment/PublicServiceSearchFragment$PublicServiceListAdapter$ViewHolder;

    if-eqz p3, :cond_0

    .line 130
    iget-object p2, p1, Lio/rong/imkit/fragment/PublicServiceSearchFragment$PublicServiceListAdapter$ViewHolder;->portrait:Lio/rong/imkit/widget/AsyncImageView;

    invoke-virtual {p3}, Lio/rong/imlib/model/PublicServiceProfile;->getPortraitUri()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p2, v0}, Lio/rong/imkit/widget/AsyncImageView;->setResource(Landroid/net/Uri;)V

    .line 131
    iget-object p2, p1, Lio/rong/imkit/fragment/PublicServiceSearchFragment$PublicServiceListAdapter$ViewHolder;->title:Landroid/widget/TextView;

    invoke-virtual {p3}, Lio/rong/imlib/model/PublicServiceProfile;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 132
    iget-object p1, p1, Lio/rong/imkit/fragment/PublicServiceSearchFragment$PublicServiceListAdapter$ViewHolder;->description:Landroid/widget/TextView;

    invoke-virtual {p3}, Lio/rong/imlib/model/PublicServiceProfile;->getIntroduction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method protected bridge synthetic bindView(Landroid/view/View;ILjava/lang/Object;)V
    .locals 0

    .line 108
    check-cast p3, Lio/rong/imlib/model/PublicServiceProfile;

    invoke-virtual {p0, p1, p2, p3}, Lio/rong/imkit/fragment/PublicServiceSearchFragment$PublicServiceListAdapter;->bindView(Landroid/view/View;ILio/rong/imlib/model/PublicServiceProfile;)V

    return-void
.end method

.method public getCount()I
    .locals 1

    .line 138
    invoke-super {p0}, Lio/rong/imkit/widget/adapter/BaseAdapter;->getCount()I

    move-result v0

    return v0
.end method

.method public getItem(I)Lio/rong/imlib/model/PublicServiceProfile;
    .locals 0

    .line 143
    invoke-super {p0, p1}, Lio/rong/imkit/widget/adapter/BaseAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imlib/model/PublicServiceProfile;

    return-object p1
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 0

    .line 108
    invoke-virtual {p0, p1}, Lio/rong/imkit/fragment/PublicServiceSearchFragment$PublicServiceListAdapter;->getItem(I)Lio/rong/imlib/model/PublicServiceProfile;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method protected newView(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;
    .locals 0

    .line 116
    iget-object p1, p0, Lio/rong/imkit/fragment/PublicServiceSearchFragment$PublicServiceListAdapter;->mInflater:Landroid/view/LayoutInflater;

    sget p2, Lio/rong/imkit/R$layout;->rc_item_public_service_search:I

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 117
    new-instance p2, Lio/rong/imkit/fragment/PublicServiceSearchFragment$PublicServiceListAdapter$ViewHolder;

    invoke-direct {p2, p0}, Lio/rong/imkit/fragment/PublicServiceSearchFragment$PublicServiceListAdapter$ViewHolder;-><init>(Lio/rong/imkit/fragment/PublicServiceSearchFragment$PublicServiceListAdapter;)V

    .line 118
    sget p3, Lio/rong/imkit/R$id;->rc_portrait:I

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Lio/rong/imkit/widget/AsyncImageView;

    iput-object p3, p2, Lio/rong/imkit/fragment/PublicServiceSearchFragment$PublicServiceListAdapter$ViewHolder;->portrait:Lio/rong/imkit/widget/AsyncImageView;

    .line 119
    sget p3, Lio/rong/imkit/R$id;->rc_title:I

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, p2, Lio/rong/imkit/fragment/PublicServiceSearchFragment$PublicServiceListAdapter$ViewHolder;->title:Landroid/widget/TextView;

    .line 120
    sget p3, Lio/rong/imkit/R$id;->rc_description:I

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iput-object p3, p2, Lio/rong/imkit/fragment/PublicServiceSearchFragment$PublicServiceListAdapter$ViewHolder;->description:Landroid/widget/TextView;

    .line 122
    invoke-virtual {p1, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    return-object p1
.end method
