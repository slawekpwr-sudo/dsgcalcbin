.class final Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshGridView$InternalGridViewSDK9;
.super Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshGridView$InternalGridView;
.source "PullToRefreshGridView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshGridView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "InternalGridViewSDK9"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshGridView;


# direct methods
.method public constructor <init>(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshGridView;Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 87
    iput-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshGridView$InternalGridViewSDK9;->this$0:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshGridView;

    .line 88
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshGridView$InternalGridView;-><init>(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshGridView;Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method


# virtual methods
.method protected overScrollBy(IIIIIIIIZ)Z
    .locals 6

    .line 95
    invoke-super/range {p0 .. p9}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshGridView$InternalGridView;->overScrollBy(IIIIIIIIZ)Z

    move-result p5

    .line 99
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshGridView$InternalGridViewSDK9;->this$0:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshGridView;

    move v1, p1

    move v2, p3

    move v3, p2

    move v4, p4

    move v5, p9

    invoke-static/range {v0 .. v5}, Lcom/yanhua/femv2/ui/pulltorefresh/OverscrollHelper;->overScrollBy(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;IIIIZ)V

    return p5
.end method
