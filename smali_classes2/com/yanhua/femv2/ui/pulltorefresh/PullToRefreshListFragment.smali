.class public Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshListFragment;
.super Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBaseListFragment;
.source "PullToRefreshListFragment.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBaseListFragment<",
        "Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshListView;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBaseListFragment;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic onCreatePullToRefreshListView(Landroid/view/LayoutInflater;Landroid/os/Bundle;)Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;
    .locals 0

    .line 34
    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshListFragment;->onCreatePullToRefreshListView(Landroid/view/LayoutInflater;Landroid/os/Bundle;)Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshListView;

    move-result-object p1

    return-object p1
.end method

.method protected onCreatePullToRefreshListView(Landroid/view/LayoutInflater;Landroid/os/Bundle;)Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshListView;
    .locals 0

    .line 37
    new-instance p1, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshListView;

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshListView;-><init>(Landroid/content/Context;)V

    return-object p1
.end method
