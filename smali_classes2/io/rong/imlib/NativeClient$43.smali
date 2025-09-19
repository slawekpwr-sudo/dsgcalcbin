.class Lio/rong/imlib/NativeClient$43;
.super Ljava/util/TimerTask;
.source "NativeClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/NativeClient;->startReplenishHeartbeat()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/NativeClient;


# direct methods
.method constructor <init>(Lio/rong/imlib/NativeClient;)V
    .locals 0

    .line 2897
    iput-object p1, p0, Lio/rong/imlib/NativeClient$43;->this$0:Lio/rong/imlib/NativeClient;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 2900
    iget-object v0, p0, Lio/rong/imlib/NativeClient$43;->this$0:Lio/rong/imlib/NativeClient;

    invoke-static {v0}, Lio/rong/imlib/NativeClient;->access$500(Lio/rong/imlib/NativeClient;)Lio/rong/imlib/NativeObject;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imlib/NativeObject;->ping()V

    .line 2901
    iget-object v0, p0, Lio/rong/imlib/NativeClient$43;->this$0:Lio/rong/imlib/NativeClient;

    invoke-static {v0}, Lio/rong/imlib/NativeClient;->access$1400(Lio/rong/imlib/NativeClient;)J

    move-result-wide v1

    const-wide v3, 0x7fffffffffffffffL

    cmp-long v5, v1, v3

    if-nez v5, :cond_0

    const-wide/16 v1, 0x0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lio/rong/imlib/NativeClient$43;->this$0:Lio/rong/imlib/NativeClient;

    invoke-static {v1}, Lio/rong/imlib/NativeClient;->access$1404(Lio/rong/imlib/NativeClient;)J

    move-result-wide v1

    :goto_0
    invoke-static {v0, v1, v2}, Lio/rong/imlib/NativeClient;->access$1402(Lio/rong/imlib/NativeClient;J)J

    return-void
.end method
