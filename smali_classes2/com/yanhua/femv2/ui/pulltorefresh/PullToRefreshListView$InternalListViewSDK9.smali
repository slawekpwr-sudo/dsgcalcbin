.class final Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshListView$InternalListViewSDK9;
.super Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshListView$InternalListView;
.source "PullToRefreshListView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshListView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "InternalListViewSDK9"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshListView;


# direct methods
.method public constructor <init>(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshListView;Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 264
    iput-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshListView$InternalListViewSDK9;->this$0:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshListView;

    .line 265
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshListView$InternalListView;-><init>(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshListView;Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method


# virtual methods
.method protected overScrollBy(IIIIIIIIZ)Z
    .locals 6

    .line 272
    invoke-super/range {p0 .. p9}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshListView$InternalListView;->overScrollBy(IIIIIIIIZ)Z

    move-result p5

    .line 276
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshListView$InternalListViewSDK9;->this$0:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshListView;

    move v1, p1

    move v2, p3

    move v3, p2

    move v4, p4

    move v5, p9

    invoke-static/range {v0 .. v5}, Lcom/yanhua/femv2/ui/pulltorefresh/OverscrollHelper;->overScrollBy(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;IIIIZ)V

    return p5
.end method
