.class Lio/rong/push/core/PushConnectivityManager$PingState;
.super Lio/rong/push/common/stateMachine/State;
.source "PushConnectivityManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/push/core/PushConnectivityManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PingState"
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/push/core/PushConnectivityManager;


# direct methods
.method private constructor <init>(Lio/rong/push/core/PushConnectivityManager;)V
    .locals 0

    .line 367
    iput-object p1, p0, Lio/rong/push/core/PushConnectivityManager$PingState;->this$0:Lio/rong/push/core/PushConnectivityManager;

    invoke-direct {p0}, Lio/rong/push/common/stateMachine/State;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lio/rong/push/core/PushConnectivityManager;Lio/rong/push/core/PushConnectivityManager$1;)V
    .locals 0

    .line 367
    invoke-direct {p0, p1}, Lio/rong/push/core/PushConnectivityManager$PingState;-><init>(Lio/rong/push/core/PushConnectivityManager;)V

    return-void
.end method


# virtual methods
.method public enter()V
    .locals 2

    .line 370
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

    .line 371
    iget-object v0, p0, Lio/rong/push/core/PushConnectivityManager$PingState;->this$0:Lio/rong/push/core/PushConnectivityManager;

    invoke-virtual {v0}, Lio/rong/push/core/PushConnectivityManager;->startPingTimer()V

    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .locals 3

    .line 376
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

    .line 378
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_0

    .line 391
    :pswitch_1
    iget-object p1, p0, Lio/rong/push/core/PushConnectivityManager$PingState;->this$0:Lio/rong/push/core/PushConnectivityManager;

    invoke-virtual {p1}, Lio/rong/push/core/PushConnectivityManager;->stopPingTimer()V

    .line 392
    iget-object p1, p0, Lio/rong/push/core/PushConnectivityManager$PingState;->this$0:Lio/rong/push/core/PushConnectivityManager;

    invoke-static {p1}, Lio/rong/push/core/PushConnectivityManager;->access$500(Lio/rong/push/core/PushConnectivityManager;)Lio/rong/push/core/PushClient;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/push/core/PushClient;->reset()V

    .line 393
    iget-object p1, p0, Lio/rong/push/core/PushConnectivityManager$PingState;->this$0:Lio/rong/push/core/PushConnectivityManager;

    invoke-virtual {p1}, Lio/rong/push/core/PushConnectivityManager;->getHandler()Landroid/os/Handler;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 394
    iget-object p1, p0, Lio/rong/push/core/PushConnectivityManager$PingState;->this$0:Lio/rong/push/core/PushConnectivityManager;

    invoke-static {p1}, Lio/rong/push/core/PushConnectivityManager;->access$1500(Lio/rong/push/core/PushConnectivityManager;)Lio/rong/push/core/PushConnectivityManager$DisconnectedState;

    move-result-object v0

    invoke-static {p1, v0}, Lio/rong/push/core/PushConnectivityManager;->access$2000(Lio/rong/push/core/PushConnectivityManager;Lio/rong/push/common/stateMachine/IState;)V

    goto :goto_0

    .line 386
    :pswitch_2
    iget-object p1, p0, Lio/rong/push/core/PushConnectivityManager$PingState;->this$0:Lio/rong/push/core/PushConnectivityManager;

    invoke-static {p1}, Lio/rong/push/core/PushConnectivityManager;->access$500(Lio/rong/push/core/PushConnectivityManager;)Lio/rong/push/core/PushClient;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/push/core/PushClient;->reset()V

    .line 387
    iget-object p1, p0, Lio/rong/push/core/PushConnectivityManager$PingState;->this$0:Lio/rong/push/core/PushConnectivityManager;

    invoke-static {p1}, Lio/rong/push/core/PushConnectivityManager;->access$1500(Lio/rong/push/core/PushConnectivityManager;)Lio/rong/push/core/PushConnectivityManager$DisconnectedState;

    move-result-object v0

    invoke-static {p1, v0}, Lio/rong/push/core/PushConnectivityManager;->access$1900(Lio/rong/push/core/PushConnectivityManager;Lio/rong/push/common/stateMachine/IState;)V

    .line 388
    iget-object p1, p0, Lio/rong/push/core/PushConnectivityManager$PingState;->this$0:Lio/rong/push/core/PushConnectivityManager;

    invoke-virtual {p1}, Lio/rong/push/core/PushConnectivityManager;->getHandler()Landroid/os/Handler;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto :goto_0

    .line 405
    :pswitch_3
    iget-object v0, p0, Lio/rong/push/core/PushConnectivityManager$PingState;->this$0:Lio/rong/push/core/PushConnectivityManager;

    invoke-static {v0}, Lio/rong/push/core/PushConnectivityManager;->access$500(Lio/rong/push/core/PushConnectivityManager;)Lio/rong/push/core/PushClient;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/push/core/PushClient;->reset()V

    .line 406
    iget-object v0, p0, Lio/rong/push/core/PushConnectivityManager$PingState;->this$0:Lio/rong/push/core/PushConnectivityManager;

    invoke-static {v0}, Lio/rong/push/core/PushConnectivityManager;->access$1500(Lio/rong/push/core/PushConnectivityManager;)Lio/rong/push/core/PushConnectivityManager$DisconnectedState;

    move-result-object v2

    invoke-static {v0, v2}, Lio/rong/push/core/PushConnectivityManager;->access$2300(Lio/rong/push/core/PushConnectivityManager;Lio/rong/push/common/stateMachine/IState;)V

    .line 408
    :pswitch_4
    iget-object v0, p0, Lio/rong/push/core/PushConnectivityManager$PingState;->this$0:Lio/rong/push/core/PushConnectivityManager;

    invoke-static {v0, p1}, Lio/rong/push/core/PushConnectivityManager;->access$2400(Lio/rong/push/core/PushConnectivityManager;Landroid/os/Message;)V

    goto :goto_0

    .line 401
    :pswitch_5
    iget-object p1, p0, Lio/rong/push/core/PushConnectivityManager$PingState;->this$0:Lio/rong/push/core/PushConnectivityManager;

    invoke-static {p1}, Lio/rong/push/core/PushConnectivityManager;->access$500(Lio/rong/push/core/PushConnectivityManager;)Lio/rong/push/core/PushClient;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/push/core/PushClient;->disconnect()V

    .line 402
    iget-object p1, p0, Lio/rong/push/core/PushConnectivityManager$PingState;->this$0:Lio/rong/push/core/PushConnectivityManager;

    invoke-static {p1}, Lio/rong/push/core/PushConnectivityManager;->access$1500(Lio/rong/push/core/PushConnectivityManager;)Lio/rong/push/core/PushConnectivityManager$DisconnectedState;

    move-result-object v0

    invoke-static {p1, v0}, Lio/rong/push/core/PushConnectivityManager;->access$2200(Lio/rong/push/core/PushConnectivityManager;Lio/rong/push/common/stateMachine/IState;)V

    goto :goto_0

    .line 381
    :pswitch_6
    iget-object p1, p0, Lio/rong/push/core/PushConnectivityManager$PingState;->this$0:Lio/rong/push/core/PushConnectivityManager;

    invoke-virtual {p1}, Lio/rong/push/core/PushConnectivityManager;->stopPingTimer()V

    .line 382
    iget-object p1, p0, Lio/rong/push/core/PushConnectivityManager$PingState;->this$0:Lio/rong/push/core/PushConnectivityManager;

    invoke-virtual {p1}, Lio/rong/push/core/PushConnectivityManager;->setNextHeartbeat()V

    .line 383
    iget-object p1, p0, Lio/rong/push/core/PushConnectivityManager$PingState;->this$0:Lio/rong/push/core/PushConnectivityManager;

    invoke-static {p1}, Lio/rong/push/core/PushConnectivityManager;->access$1200(Lio/rong/push/core/PushConnectivityManager;)Lio/rong/push/core/PushConnectivityManager$ConnectedState;

    move-result-object v0

    invoke-static {p1, v0}, Lio/rong/push/core/PushConnectivityManager;->access$1800(Lio/rong/push/core/PushConnectivityManager;Lio/rong/push/common/stateMachine/IState;)V

    goto :goto_0

    .line 397
    :pswitch_7
    iget-object p1, p0, Lio/rong/push/core/PushConnectivityManager$PingState;->this$0:Lio/rong/push/core/PushConnectivityManager;

    invoke-static {p1}, Lio/rong/push/core/PushConnectivityManager;->access$200(Lio/rong/push/core/PushConnectivityManager;)V

    .line 398
    iget-object p1, p0, Lio/rong/push/core/PushConnectivityManager$PingState;->this$0:Lio/rong/push/core/PushConnectivityManager;

    invoke-static {p1}, Lio/rong/push/core/PushConnectivityManager;->access$300(Lio/rong/push/core/PushConnectivityManager;)Lio/rong/push/core/PushConnectivityManager$ConnectingState;

    move-result-object v0

    invoke-static {p1, v0}, Lio/rong/push/core/PushConnectivityManager;->access$2100(Lio/rong/push/core/PushConnectivityManager;Lio/rong/push/common/stateMachine/IState;)V

    :goto_0
    return v1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_6
        :pswitch_0
        :pswitch_4
    .end packed-switch
.end method
