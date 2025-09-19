.class Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$2;
.super Ljava/lang/Object;
.source "PullToRefreshBase.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->onSizeChanged(IIII)V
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

    .line 855
    iput-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$2;->this$0:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 858
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$2;->this$0:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->requestLayout()V

    return-void
.end method
