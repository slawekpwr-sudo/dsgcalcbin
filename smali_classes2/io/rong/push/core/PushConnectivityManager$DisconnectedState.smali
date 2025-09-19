.class Lio/rong/push/core/PushConnectivityManager$DisconnectedState;
.super Lio/rong/push/common/stateMachine/State;
.source "PushConnectivityManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/push/core/PushConnectivityManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DisconnectedState"
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/push/core/PushConnectivityManager;


# direct methods
.method private constructor <init>(Lio/rong/push/core/PushConnectivityManager;)V
    .locals 0

    .line 230
    iput-object p1, p0, Lio/rong/push/core/PushConnectivityManager$DisconnectedState;->this$0:Lio/rong/push/core/PushConnectivityManager;

    invoke-direct {p0}, Lio/rong/push/common/stateMachine/State;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lio/rong/push/core/PushConnectivityManager;Lio/rong/push/core/PushConnectivityManager$1;)V
    .locals 0

    .line 230
    invoke-direct {p0, p1}, Lio/rong/push/core/PushConnectivityManager$DisconnectedState;-><init>(Lio/rong/push/core/PushConnectivityManager;)V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 2

    .line 233
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "enter "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PushConnectivityManager"

    invoke-static {v1, v0}, Lio/rong/push/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 3

    .line 238
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": process msg = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PushConnectivityManager"

    invoke-static {v1, v0}, Lio/rong/push/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 240
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v2, 0x4

    if-eq v0, v2, :cond_0

    const/4 v2, 0x5

    if-eq v0, v2, :cond_1

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    .line 242
    :pswitch_0
    iget-object v0, p0, Lio/rong/push/core/PushConnectivityManager$DisconnectedState;->this$0:Lio/rong/push/core/PushConnectivityManager;

    invoke-static {v0, p1}, Lio/rong/push/core/PushConnectivityManager;->access$100(Lio/rong/push/core/PushConnectivityManager;Landroid/os/Message;)V

    goto :goto_0

    .line 251
    :pswitch_1
    iget-object p1, p0, Lio/rong/push/core/PushConnectivityManager$DisconnectedState;->this$0:Lio/rong/push/core/PushConnectivityManager;

    invoke-virtual {p1}, Lio/rong/push/core/PushConnectivityManager;->stopPingTimer()V

    goto :goto_1

    .line 254
    :cond_0
    iget-object p1, p0, Lio/rong/push/core/PushConnectivityManager$DisconnectedState;->this$0:Lio/rong/push/core/PushConnectivityManager;

    invoke-static {p1}, Lio/rong/push/core/PushConnectivityManager;->access$500(Lio/rong/push/core/PushConnectivityManager;)Lio/rong/push/core/PushClient;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/push/core/PushClient;->reset()V

    goto :goto_1

    .line 247
    :cond_1
    :goto_0
    :pswitch_2
    iget-object p1, p0, Lio/rong/push/core/PushConnectivityManager$DisconnectedState;->this$0:Lio/rong/push/core/PushConnectivityManager;

    invoke-static {p1}, Lio/rong/push/core/PushConnectivityManager;->access$200(Lio/rong/push/core/PushConnectivityManager;)V

    .line 248
    iget-object p1, p0, Lio/rong/push/core/PushConnectivityManager$DisconnectedState;->this$0:Lio/rong/push/core/PushConnectivityManager;

    invoke-static {p1}, Lio/rong/push/core/PushConnectivityManager;->access$300(Lio/rong/push/core/PushConnectivityManager;)Lio/rong/push/core/PushConnectivityManager$ConnectingState;

    move-result-object v0

    invoke-static {p1, v0}, Lio/rong/push/core/PushConnectivityManager;->access$400(Lio/rong/push/core/PushConnectivityManager;Lio/rong/push/common/stateMachine/IState;)V

    :goto_1
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x7
        :pswitch_1
        :pswitch_2
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method
