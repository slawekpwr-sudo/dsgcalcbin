.class public Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$InternalScrollView;
.super Landroid/widget/ScrollView;
.source "PullToZoomScrollViewEx.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "InternalScrollView"
.end annotation


# instance fields
.field private onScrollViewChangedListener:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$OnScrollViewChangedListener;

.field final synthetic this$0:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;


# direct methods
.method public constructor <init>(Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 296
    invoke-direct {p0, p1, p2, v0}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$InternalScrollView;-><init>(Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 299
    iput-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$InternalScrollView;->this$0:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx;

    .line 300
    invoke-direct {p0, p2, p3}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method


# virtual methods
.method protected onScrollChanged(IIII)V
    .locals 1

    .line 309
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/ScrollView;->onScrollChanged(IIII)V

    .line 310
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$InternalScrollView;->onScrollViewChangedListener:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$OnScrollViewChangedListener;

    if-eqz v0, :cond_0

    .line 311
    invoke-interface {v0, p1, p2, p3, p4}, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$OnScrollViewChangedListener;->onInternalScrollChanged(IIII)V

    :cond_0
    return-void
.end method

.method public setOnScrollViewChangedListener(Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$OnScrollViewChangedListener;)V
    .locals 0

    .line 304
    iput-object p1, p0, Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$InternalScrollView;->onScrollViewChangedListener:Lcom/yanhua/femv2/ui/pulltozoomview/PullToZoomScrollViewEx$OnScrollViewChangedListener;

    return-void
.end method
