.class public Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshGridView;
.super Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshAdapterViewBase;
.source "PullToRefreshGridView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshGridView$InternalGridViewSDK9;,
        Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshGridView$InternalGridView;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshAdapterViewBase<",
        "Landroid/widget/GridView;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshAdapterViewBase;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 37
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshAdapterViewBase;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;)V
    .locals 0

    .line 41
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshAdapterViewBase;-><init>(Landroid/content/Context;Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$AnimationStyle;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshAdapterViewBase;-><init>(Landroid/content/Context;Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$AnimationStyle;)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic createRefreshableView(Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;
    .locals 0

    .line 30
    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshGridView;->createRefreshableView(Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/widget/GridView;

    move-result-object p1

    return-object p1
.end method

.method protected final createRefreshableView(Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/widget/GridView;
    .locals 2

    .line 56
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x9

    if-lt v0, v1, :cond_0

    .line 57
    new-instance v0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshGridView$InternalGridViewSDK9;

    invoke-direct {v0, p0, p1, p2}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshGridView$InternalGridViewSDK9;-><init>(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshGridView;Landroid/content/Context;Landroid/util/AttributeSet;)V

    goto :goto_0

    .line 59
    :cond_0
    new-instance v0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshGridView$InternalGridView;

    invoke-direct {v0, p0, p1, p2}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshGridView$InternalGridView;-><init>(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshGridView;Landroid/content/Context;Landroid/util/AttributeSet;)V

    :goto_0
    const p1, 0x7f090199

    .line 63
    invoke-virtual {v0, p1}, Landroid/widget/GridView;->setId(I)V

    return-object v0
.end method

.method public final getPullToRefreshScrollDirection()Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;
    .locals 1

    .line 50
    sget-object v0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;->VERTICAL:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;

    return-object v0
.end method
