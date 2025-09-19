.class Lio/rong/imlib/RongIMClient$5;
.super Ljava/lang/Object;
.source "RongIMClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/RongIMClient;->reconnect(Lio/rong/imlib/RongIMClient$ConnectCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/RongIMClient;

.field final synthetic val$callback:Lio/rong/imlib/RongIMClient$ConnectCallback;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongIMClient;Lio/rong/imlib/RongIMClient$ConnectCallback;)V
    .locals 0

    .line 793
    iput-object p1, p0, Lio/rong/imlib/RongIMClient$5;->this$0:Lio/rong/imlib/RongIMClient;

    iput-object p2, p0, Lio/rong/imlib/RongIMClient$5;->val$callback:Lio/rong/imlib/RongIMClient$ConnectCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 796
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$5;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-static {v0}, Lio/rong/imlib/RongIMClient;->access$1300(Lio/rong/imlib/RongIMClient;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lio/rong/imlib/RongIMClient$5$1;

    invoke-direct {v2, p0}, Lio/rong/imlib/RongIMClient$5$1;-><init>(Lio/rong/imlib/RongIMClient$5;)V

    const/4 v3, 0x1

    invoke-static {v0, v1, v3, v2}, Lio/rong/imlib/RongIMClient;->access$300(Lio/rong/imlib/RongIMClient;Ljava/lang/String;ZLio/rong/imlib/RongIMClient$ConnectCallback;)V

    return-void
.end method
