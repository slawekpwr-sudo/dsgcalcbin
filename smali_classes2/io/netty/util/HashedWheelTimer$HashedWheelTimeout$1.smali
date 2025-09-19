.class Lio/netty/util/HashedWheelTimer$HashedWheelTimeout$1;
.super Ljava/lang/Object;
.source "HashedWheelTimer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/netty/util/HashedWheelTimer$HashedWheelTimeout;->cancel()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/netty/util/HashedWheelTimer$HashedWheelTimeout;


# direct methods
.method constructor <init>(Lio/netty/util/HashedWheelTimer$HashedWheelTimeout;)V
    .locals 0

    .line 540
    iput-object p1, p0, Lio/netty/util/HashedWheelTimer$HashedWheelTimeout$1;->this$0:Lio/netty/util/HashedWheelTimer$HashedWheelTimeout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 543
    iget-object v0, p0, Lio/netty/util/HashedWheelTimer$HashedWheelTimeout$1;->this$0:Lio/netty/util/HashedWheelTimer$HashedWheelTimeout;

    iget-object v0, v0, Lio/netty/util/HashedWheelTimer$HashedWheelTimeout;->bucket:Lio/netty/util/HashedWheelTimer$HashedWheelBucket;

    if-eqz v0, :cond_0

    .line 545
    iget-object v1, p0, Lio/netty/util/HashedWheelTimer$HashedWheelTimeout$1;->this$0:Lio/netty/util/HashedWheelTimer$HashedWheelTimeout;

    invoke-virtual {v0, v1}, Lio/netty/util/HashedWheelTimer$HashedWheelBucket;->remove(Lio/netty/util/HashedWheelTimer$HashedWheelTimeout;)V

    :cond_0
    return-void
.end method
