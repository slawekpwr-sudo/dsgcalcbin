.class public abstract Lio/rong/imkit/fragment/DispatchResultFragment;
.super Lio/rong/imkit/fragment/UriFragment;
.source "DispatchResultFragment.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Lio/rong/imkit/fragment/UriFragment;-><init>()V

    return-void
.end method

.method private getFragmentOffset(ILandroid/support/v4/app/Fragment;Landroid/support/v4/app/Fragment;)I
    .locals 2

    const/4 v0, 0x0

    if-eqz p3, :cond_2

    .line 51
    invoke-virtual {p3}, Landroid/support/v4/app/Fragment;->getChildFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 52
    invoke-virtual {p3}, Landroid/support/v4/app/Fragment;->getChildFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/support/v4/app/FragmentManager;->getFragments()Ljava/util/List;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 55
    :cond_0
    invoke-virtual {p3}, Landroid/support/v4/app/Fragment;->getChildFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object p3

    invoke-virtual {p3}, Landroid/support/v4/app/FragmentManager;->getFragments()Ljava/util/List;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/support/v4/app/Fragment;

    add-int/lit8 p1, p1, 0x1

    if-ne p2, p3, :cond_1

    return p1

    .line 60
    :cond_1
    invoke-direct {p0, p1, p2, p3}, Lio/rong/imkit/fragment/DispatchResultFragment;->getFragmentOffset(ILandroid/support/v4/app/Fragment;Landroid/support/v4/app/Fragment;)I

    move-result p1

    return p1

    :cond_2
    :goto_0
    return v0
.end method

.method private getOffsetFragment(ILandroid/support/v4/app/Fragment;)Landroid/support/v4/app/Fragment;
    .locals 2

    if-nez p1, :cond_0

    return-object p2

    .line 72
    :cond_0
    invoke-virtual {p0}, Lio/rong/imkit/fragment/DispatchResultFragment;->getChildFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object p2

    invoke-virtual {p2}, Landroid/support/v4/app/FragmentManager;->getFragments()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/support/v4/app/Fragment;

    add-int/lit8 p1, p1, -0x1

    if-nez p1, :cond_2

    return-object v0

    .line 76
    :cond_2
    invoke-virtual {v0}, Landroid/support/v4/app/Fragment;->getChildFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/support/v4/app/FragmentManager;->getFragments()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Landroid/support/v4/app/Fragment;->getChildFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/support/v4/app/FragmentManager;->getFragments()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_1

    .line 77
    invoke-direct {p0, p1, v0}, Lio/rong/imkit/fragment/DispatchResultFragment;->getOffsetFragment(ILandroid/support/v4/app/Fragment;)Landroid/support/v4/app/Fragment;

    move-result-object p1

    return-object p1

    :cond_3
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    shr-int/lit8 v0, p1, 0xc

    if-eqz v0, :cond_1

    add-int/lit8 v0, v0, -0x1

    .line 17
    invoke-direct {p0, v0, p0}, Lio/rong/imkit/fragment/DispatchResultFragment;->getOffsetFragment(ILandroid/support/v4/app/Fragment;)Landroid/support/v4/app/Fragment;

    move-result-object v0

    if-eqz v0, :cond_0

    and-int/lit16 p1, p1, 0xfff

    .line 20
    invoke-virtual {v0, p1, p2, p3}, Landroid/support/v4/app/Fragment;->onActivityResult(IILandroid/content/Intent;)V

    :cond_0
    return-void

    .line 26
    :cond_1
    invoke-super {p0, p1, p2, p3}, Lio/rong/imkit/fragment/UriFragment;->onActivityResult(IILandroid/content/Intent;)V

    return-void
.end method

.method public startActivityForResult(Landroid/support/v4/app/Fragment;Landroid/content/Intent;I)V
    .locals 1

    const/4 v0, 0x0

    .line 31
    invoke-direct {p0, v0, p1, p0}, Lio/rong/imkit/fragment/DispatchResultFragment;->getFragmentOffset(ILandroid/support/v4/app/Fragment;Landroid/support/v4/app/Fragment;)I

    move-result p1

    const/16 v0, 0xf

    if-gt p1, v0, :cond_2

    const/4 v0, -0x1

    if-ne p3, v0, :cond_0

    .line 38
    invoke-virtual {p0, p2, v0}, Lio/rong/imkit/fragment/DispatchResultFragment;->startActivityForResult(Landroid/content/Intent;I)V

    return-void

    :cond_0
    and-int/lit16 v0, p3, -0x1000

    if-nez v0, :cond_1

    add-int/lit8 p1, p1, 0x1

    shl-int/lit8 p1, p1, 0xc

    and-int/lit16 p3, p3, 0xfff

    add-int/2addr p1, p3

    .line 46
    invoke-virtual {p0, p2, p1}, Lio/rong/imkit/fragment/DispatchResultFragment;->startActivityForResult(Landroid/content/Intent;I)V

    return-void

    .line 43
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Can only use lower 12 bits for requestCode"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 34
    :cond_2
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "DispatchFragment only support 16 fragments\u3002"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
