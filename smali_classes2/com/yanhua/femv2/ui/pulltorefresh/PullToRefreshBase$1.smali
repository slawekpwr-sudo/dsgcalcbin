.class Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$1;
.super Ljava/lang/Object;
.source "PullToRefreshBase.java"

# interfaces
.implements Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnSmoothScrollFinishedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->onRefreshing(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;)V
    .locals 0

    .line 735
    iput-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$1;->this$0:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSmoothScrollFinished()V
    .locals 1

    .line 738
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$1;->this$0:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->access$000(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;)V

    return-void
.end method
