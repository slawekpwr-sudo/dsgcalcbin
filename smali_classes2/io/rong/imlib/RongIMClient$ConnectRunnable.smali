.class Lio/rong/imlib/RongIMClient$ConnectRunnable;
.super Ljava/lang/Object;
.source "RongIMClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imlib/RongIMClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ConnectRunnable"
.end annotation


# instance fields
.field connectCallback:Lio/rong/imlib/RongIMClient$ConnectCallback;

.field final synthetic this$0:Lio/rong/imlib/RongIMClient;

.field token:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongIMClient;Ljava/lang/String;Lio/rong/imlib/RongIMClient$ConnectCallback;)V
    .locals 1

    .line 191
    iput-object p1, p0, Lio/rong/imlib/RongIMClient$ConnectRunnable;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string p1, "RongIMClient"

    const-string v0, "[connect] ConnectRunnable for connect"

    .line 192
    invoke-static {p1, v0}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 193
    iput-object p2, p0, Lio/rong/imlib/RongIMClient$ConnectRunnable;->token:Ljava/lang/String;

    .line 194
    iput-object p3, p0, Lio/rong/imlib/RongIMClient$ConnectRunnable;->connectCallback:Lio/rong/imlib/RongIMClient$ConnectCallback;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const-string v0, "RongIMClient"

    const-string v1, "[connect] ConnectRunnable do connect!"

    .line 199
    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 200
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$ConnectRunnable;->this$0:Lio/rong/imlib/RongIMClient;

    iget-object v1, p0, Lio/rong/imlib/RongIMClient$ConnectRunnable;->token:Ljava/lang/String;

    iget-object v2, p0, Lio/rong/imlib/RongIMClient$ConnectRunnable;->connectCallback:Lio/rong/imlib/RongIMClient$ConnectCallback;

    const/4 v3, 0x0

    invoke-static {v0, v1, v3, v2}, Lio/rong/imlib/RongIMClient;->access$300(Lio/rong/imlib/RongIMClient;Ljava/lang/String;ZLio/rong/imlib/RongIMClient$ConnectCallback;)V

    return-void
.end method
