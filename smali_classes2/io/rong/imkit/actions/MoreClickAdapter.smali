.class public Lio/rong/imkit/actions/MoreClickAdapter;
.super Ljava/lang/Object;
.source "MoreClickAdapter.java"

# interfaces
.implements Lio/rong/imkit/actions/IMoreClickAdapter;


# instance fields
.field private moreActionLayout:Lio/rong/imkit/actions/MoreActionLayout;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bindView(Landroid/view/ViewGroup;Landroid/support/v4/app/Fragment;Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "Landroid/support/v4/app/Fragment;",
            "Ljava/util/List<",
            "Lio/rong/imkit/actions/IClickActions;",
            ">;)V"
        }
    .end annotation

    .line 23
    iget-object v0, p0, Lio/rong/imkit/actions/MoreClickAdapter;->moreActionLayout:Lio/rong/imkit/actions/MoreActionLayout;

    if-nez v0, :cond_0

    .line 24
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 25
    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    sget v2, Lio/rong/imkit/R$layout;->rc_ext_actions_container:I

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/actions/MoreActionLayout;

    iput-object v1, p0, Lio/rong/imkit/actions/MoreClickAdapter;->moreActionLayout:Lio/rong/imkit/actions/MoreActionLayout;

    .line 26
    iget-object v1, p0, Lio/rong/imkit/actions/MoreClickAdapter;->moreActionLayout:Lio/rong/imkit/actions/MoreActionLayout;

    invoke-virtual {v1, p2}, Lio/rong/imkit/actions/MoreActionLayout;->setFragment(Landroid/support/v4/app/Fragment;)V

    .line 27
    iget-object p2, p0, Lio/rong/imkit/actions/MoreClickAdapter;->moreActionLayout:Lio/rong/imkit/actions/MoreActionLayout;

    invoke-virtual {p2, p3}, Lio/rong/imkit/actions/MoreActionLayout;->addActions(Ljava/util/List;)V

    .line 28
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lio/rong/imkit/R$dimen;->rc_ext_more_layout_height:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p2

    .line 29
    new-instance p3, Landroid/view/ViewGroup$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p3, v0, p2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 30
    iget-object p2, p0, Lio/rong/imkit/actions/MoreClickAdapter;->moreActionLayout:Lio/rong/imkit/actions/MoreActionLayout;

    invoke-virtual {p2, p3}, Lio/rong/imkit/actions/MoreActionLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 31
    iget-object p2, p0, Lio/rong/imkit/actions/MoreClickAdapter;->moreActionLayout:Lio/rong/imkit/actions/MoreActionLayout;

    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 33
    :cond_0
    iget-object p1, p0, Lio/rong/imkit/actions/MoreClickAdapter;->moreActionLayout:Lio/rong/imkit/actions/MoreActionLayout;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lio/rong/imkit/actions/MoreActionLayout;->setVisibility(I)V

    return-void
.end method

.method public hideMoreActionLayout()V
    .locals 2

    .line 38
    iget-object v0, p0, Lio/rong/imkit/actions/MoreClickAdapter;->moreActionLayout:Lio/rong/imkit/actions/MoreActionLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lio/rong/imkit/actions/MoreActionLayout;->setVisibility(I)V

    return-void
.end method

.method public isMoreActionShown()Z
    .locals 1

    .line 48
    iget-object v0, p0, Lio/rong/imkit/actions/MoreClickAdapter;->moreActionLayout:Lio/rong/imkit/actions/MoreActionLayout;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/rong/imkit/actions/MoreActionLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public setMoreActionEnable(Z)V
    .locals 1

    .line 43
    iget-object v0, p0, Lio/rong/imkit/actions/MoreClickAdapter;->moreActionLayout:Lio/rong/imkit/actions/MoreActionLayout;

    invoke-virtual {v0, p1}, Lio/rong/imkit/actions/MoreActionLayout;->refreshView(Z)V

    return-void
.end method
