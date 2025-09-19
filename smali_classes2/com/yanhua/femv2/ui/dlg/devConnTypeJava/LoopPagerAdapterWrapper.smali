.class public Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper;
.super Landroid/support/v4/view/PagerAdapter;
.source "LoopPagerAdapterWrapper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper$ToDestroy;
    }
.end annotation


# static fields
.field private static final DEFAULT_BOUNDARY_CASHING:Z = true

.field private static final DEFAULT_BOUNDARY_LOOPING:Z = false


# instance fields
.field private mAdapter:Landroid/support/v4/view/PagerAdapter;

.field private mBoundaryCaching:Z

.field private mBoundaryLooping:Z

.field private mToDestroy:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper$ToDestroy;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/support/v4/view/PagerAdapter;)V
    .locals 1

    .line 50
    invoke-direct {p0}, Landroid/support/v4/view/PagerAdapter;-><init>()V

    .line 34
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper;->mToDestroy:Landroid/util/SparseArray;

    const/4 v0, 0x1

    .line 39
    iput-boolean v0, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper;->mBoundaryCaching:Z

    const/4 v0, 0x0

    .line 40
    iput-boolean v0, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper;->mBoundaryLooping:Z

    .line 51
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper;->mAdapter:Landroid/support/v4/view/PagerAdapter;

    return-void
.end method

.method private getRealFirstPosition()I
    .locals 1

    .line 84
    iget-boolean v0, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper;->mBoundaryLooping:Z

    return v0
.end method

.method private getRealLastPosition()I
    .locals 2

    .line 88
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper;->getRealFirstPosition()I

    move-result v0

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper;->getRealCount()I

    move-result v1

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, -0x1

    return v0
.end method


# virtual methods
.method public destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 4

    .line 123
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper;->getRealFirstPosition()I

    move-result v0

    .line 124
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper;->getRealLastPosition()I

    move-result v1

    .line 125
    iget-object v2, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper;->mAdapter:Landroid/support/v4/view/PagerAdapter;

    instance-of v3, v2, Landroid/support/v4/app/FragmentPagerAdapter;

    if-nez v3, :cond_1

    instance-of v2, v2, Landroid/support/v4/app/FragmentStatePagerAdapter;

    if-eqz v2, :cond_0

    goto :goto_0

    .line 127
    :cond_0
    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper;->toRealPosition(I)I

    move-result v2

    goto :goto_1

    :cond_1
    :goto_0
    move v2, p2

    .line 129
    :goto_1
    iget-boolean v3, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper;->mBoundaryCaching:Z

    if-eqz v3, :cond_3

    if-eq p2, v0, :cond_2

    if-ne p2, v1, :cond_3

    .line 130
    :cond_2
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper;->mToDestroy:Landroid/util/SparseArray;

    new-instance v1, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper$ToDestroy;

    invoke-direct {v1, p1, v2, p3}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper$ToDestroy;-><init>(Landroid/view/ViewGroup;ILjava/lang/Object;)V

    invoke-virtual {v0, p2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_2

    .line 132
    :cond_3
    iget-object p2, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper;->mAdapter:Landroid/support/v4/view/PagerAdapter;

    invoke-virtual {p2, p1, v2, p3}, Landroid/support/v4/view/PagerAdapter;->destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V

    :goto_2
    return-void
.end method

.method public finishUpdate(Landroid/view/ViewGroup;)V
    .locals 1

    .line 142
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper;->mAdapter:Landroid/support/v4/view/PagerAdapter;

    invoke-virtual {v0, p1}, Landroid/support/v4/view/PagerAdapter;->finishUpdate(Landroid/view/ViewGroup;)V

    return-void
.end method

.method public getCount()I
    .locals 2

    .line 93
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper;->getRealCount()I

    move-result v0

    .line 94
    iget-boolean v1, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper;->mBoundaryLooping:Z

    if-eqz v1, :cond_0

    add-int/lit8 v0, v0, 0x2

    :cond_0
    return v0
.end method

.method public getRealAdapter()Landroid/support/v4/view/PagerAdapter;
    .locals 1

    .line 102
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper;->mAdapter:Landroid/support/v4/view/PagerAdapter;

    return-object v0
.end method

.method public getRealCount()I
    .locals 1

    .line 98
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper;->mAdapter:Landroid/support/v4/view/PagerAdapter;

    invoke-virtual {v0}, Landroid/support/v4/view/PagerAdapter;->getCount()I

    move-result v0

    return v0
.end method

.method public instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .locals 2

    .line 107
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper;->mAdapter:Landroid/support/v4/view/PagerAdapter;

    instance-of v1, v0, Landroid/support/v4/app/FragmentPagerAdapter;

    if-nez v1, :cond_1

    instance-of v0, v0, Landroid/support/v4/app/FragmentStatePagerAdapter;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 109
    :cond_0
    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper;->toRealPosition(I)I

    move-result v0

    goto :goto_1

    :cond_1
    :goto_0
    move v0, p2

    .line 111
    :goto_1
    iget-boolean v1, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper;->mBoundaryCaching:Z

    if-eqz v1, :cond_2

    .line 112
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper;->mToDestroy:Landroid/util/SparseArray;

    invoke-virtual {v1, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper$ToDestroy;

    if-eqz v1, :cond_2

    .line 114
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper;->mToDestroy:Landroid/util/SparseArray;

    invoke-virtual {p1, p2}, Landroid/util/SparseArray;->remove(I)V

    .line 115
    iget-object p1, v1, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper$ToDestroy;->object:Ljava/lang/Object;

    return-object p1

    .line 118
    :cond_2
    iget-object p2, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper;->mAdapter:Landroid/support/v4/view/PagerAdapter;

    invoke-virtual {p2, p1, v0}, Landroid/support/v4/view/PagerAdapter;->instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public isViewFromObject(Landroid/view/View;Ljava/lang/Object;)Z
    .locals 1

    .line 147
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper;->mAdapter:Landroid/support/v4/view/PagerAdapter;

    invoke-virtual {v0, p1, p2}, Landroid/support/v4/view/PagerAdapter;->isViewFromObject(Landroid/view/View;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public notifyDataSetChanged()V
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper;->mToDestroy:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 62
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper;->mAdapter:Landroid/support/v4/view/PagerAdapter;

    invoke-virtual {v0}, Landroid/support/v4/view/PagerAdapter;->notifyDataSetChanged()V

    .line 63
    invoke-super {p0}, Landroid/support/v4/view/PagerAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public resetData(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/hex/HelpItemInfo;",
            ">;)V"
        }
    .end annotation

    .line 55
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper;->mAdapter:Landroid/support/v4/view/PagerAdapter;

    check-cast v0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/HexHelpPagerAdapter;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/HexHelpPagerAdapter;->setList(Ljava/util/List;)V

    .line 56
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper;->notifyDataSetChanged()V

    return-void
.end method

.method public restoreState(Landroid/os/Parcelable;Ljava/lang/ClassLoader;)V
    .locals 1

    .line 152
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper;->mAdapter:Landroid/support/v4/view/PagerAdapter;

    invoke-virtual {v0, p1, p2}, Landroid/support/v4/view/PagerAdapter;->restoreState(Landroid/os/Parcelable;Ljava/lang/ClassLoader;)V

    return-void
.end method

.method public saveState()Landroid/os/Parcelable;
    .locals 1

    .line 157
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper;->mAdapter:Landroid/support/v4/view/PagerAdapter;

    invoke-virtual {v0}, Landroid/support/v4/view/PagerAdapter;->saveState()Landroid/os/Parcelable;

    move-result-object v0

    return-object v0
.end method

.method setBoundaryCaching(Z)V
    .locals 0

    .line 43
    iput-boolean p1, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper;->mBoundaryCaching:Z

    return-void
.end method

.method setBoundaryLooping(Z)V
    .locals 0

    return-void
.end method

.method public setPrimaryItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 1

    .line 167
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper;->mAdapter:Landroid/support/v4/view/PagerAdapter;

    invoke-virtual {v0, p1, p2, p3}, Landroid/support/v4/view/PagerAdapter;->setPrimaryItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V

    return-void
.end method

.method public startUpdate(Landroid/view/ViewGroup;)V
    .locals 1

    .line 162
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper;->mAdapter:Landroid/support/v4/view/PagerAdapter;

    invoke-virtual {v0, p1}, Landroid/support/v4/view/PagerAdapter;->startUpdate(Landroid/view/ViewGroup;)V

    return-void
.end method

.method public toInnerPosition(I)I
    .locals 2

    add-int/lit8 v0, p1, 0x1

    .line 80
    iget-boolean v1, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper;->mBoundaryLooping:Z

    if-eqz v1, :cond_0

    move p1, v0

    :cond_0
    return p1
.end method

.method toRealPosition(I)I
    .locals 2

    .line 68
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper;->getRealCount()I

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 70
    :cond_0
    iget-boolean v1, p0, Lcom/yanhua/femv2/ui/dlg/devConnTypeJava/LoopPagerAdapterWrapper;->mBoundaryLooping:Z

    if-eqz v1, :cond_1

    add-int/lit8 p1, p1, -0x1

    .line 71
    rem-int/2addr p1, v0

    if-gez p1, :cond_1

    add-int/2addr p1, v0

    :cond_1
    return p1
.end method
