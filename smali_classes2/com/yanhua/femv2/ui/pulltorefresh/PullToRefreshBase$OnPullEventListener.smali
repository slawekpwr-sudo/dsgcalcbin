.class public interface abstract Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnPullEventListener;
.super Ljava/lang/Object;
.source "PullToRefreshBase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnPullEventListener"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V:",
        "Landroid/view/View;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract onPullEvent(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase<",
            "TV;>;",
            "Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$State;",
            "Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;",
            ")V"
        }
    .end annotation
.end method
