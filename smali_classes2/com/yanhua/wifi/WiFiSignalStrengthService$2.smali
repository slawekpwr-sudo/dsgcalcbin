.class Lcom/yanhua/wifi/WiFiSignalStrengthService$2;
.super Ljava/lang/Object;
.source "WiFiSignalStrengthService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/wifi/WiFiSignalStrengthService;->initWorkThread()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/wifi/WiFiSignalStrengthService;


# direct methods
.method constructor <init>(Lcom/yanhua/wifi/WiFiSignalStrengthService;)V
    .locals 0

    .line 97
    iput-object p1, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService$2;->this$0:Lcom/yanhua/wifi/WiFiSignalStrengthService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 100
    :goto_0
    iget-object v0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService$2;->this$0:Lcom/yanhua/wifi/WiFiSignalStrengthService;

    invoke-static {v0}, Lcom/yanhua/wifi/WiFiSignalStrengthService;->access$200(Lcom/yanhua/wifi/WiFiSignalStrengthService;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 101
    iget-object v0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService$2;->this$0:Lcom/yanhua/wifi/WiFiSignalStrengthService;

    invoke-static {v0}, Lcom/yanhua/wifi/WiFiSignalStrengthService;->access$300(Lcom/yanhua/wifi/WiFiSignalStrengthService;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 102
    iget-object v0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService$2;->this$0:Lcom/yanhua/wifi/WiFiSignalStrengthService;

    invoke-static {v0}, Lcom/yanhua/wifi/WiFiSignalStrengthService;->access$400(Lcom/yanhua/wifi/WiFiSignalStrengthService;)V

    goto :goto_1

    .line 104
    :cond_0
    iget-object v0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService$2;->this$0:Lcom/yanhua/wifi/WiFiSignalStrengthService;

    invoke-static {v0}, Lcom/yanhua/wifi/WiFiSignalStrengthService;->access$500(Lcom/yanhua/wifi/WiFiSignalStrengthService;)I

    move-result v0

    .line 105
    iget-object v1, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService$2;->this$0:Lcom/yanhua/wifi/WiFiSignalStrengthService;

    invoke-static {v1, v0}, Lcom/yanhua/wifi/WiFiSignalStrengthService;->access$600(Lcom/yanhua/wifi/WiFiSignalStrengthService;I)I

    move-result v0

    .line 106
    iget-object v1, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService$2;->this$0:Lcom/yanhua/wifi/WiFiSignalStrengthService;

    invoke-static {v1, v0}, Lcom/yanhua/wifi/WiFiSignalStrengthService;->access$700(Lcom/yanhua/wifi/WiFiSignalStrengthService;I)I

    move-result v0

    invoke-static {v1, v0}, Lcom/yanhua/wifi/WiFiSignalStrengthService;->access$002(Lcom/yanhua/wifi/WiFiSignalStrengthService;I)I

    .line 107
    iget-object v0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService$2;->this$0:Lcom/yanhua/wifi/WiFiSignalStrengthService;

    invoke-static {v0}, Lcom/yanhua/wifi/WiFiSignalStrengthService;->access$800(Lcom/yanhua/wifi/WiFiSignalStrengthService;)Ljava/util/Timer;

    move-result-object v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService$2;->this$0:Lcom/yanhua/wifi/WiFiSignalStrengthService;

    invoke-static {v0}, Lcom/yanhua/wifi/WiFiSignalStrengthService;->access$900(Lcom/yanhua/wifi/WiFiSignalStrengthService;)I

    move-result v0

    if-lez v0, :cond_1

    .line 108
    iget-object v0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService$2;->this$0:Lcom/yanhua/wifi/WiFiSignalStrengthService;

    new-instance v1, Ljava/util/Timer;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/Timer;-><init>(Z)V

    invoke-static {v0, v1}, Lcom/yanhua/wifi/WiFiSignalStrengthService;->access$802(Lcom/yanhua/wifi/WiFiSignalStrengthService;Ljava/util/Timer;)Ljava/util/Timer;

    .line 109
    iget-object v0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService$2;->this$0:Lcom/yanhua/wifi/WiFiSignalStrengthService;

    invoke-static {v0}, Lcom/yanhua/wifi/WiFiSignalStrengthService;->access$800(Lcom/yanhua/wifi/WiFiSignalStrengthService;)Ljava/util/Timer;

    move-result-object v1

    iget-object v0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService$2;->this$0:Lcom/yanhua/wifi/WiFiSignalStrengthService;

    invoke-static {v0}, Lcom/yanhua/wifi/WiFiSignalStrengthService;->access$1000(Lcom/yanhua/wifi/WiFiSignalStrengthService;)Ljava/util/TimerTask;

    move-result-object v2

    const-wide/16 v3, 0x0

    iget-object v0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService$2;->this$0:Lcom/yanhua/wifi/WiFiSignalStrengthService;

    invoke-static {v0}, Lcom/yanhua/wifi/WiFiSignalStrengthService;->access$900(Lcom/yanhua/wifi/WiFiSignalStrengthService;)I

    move-result v0

    int-to-long v5, v0

    invoke-virtual/range {v1 .. v6}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    .line 113
    :cond_1
    :goto_1
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService$2;->this$0:Lcom/yanhua/wifi/WiFiSignalStrengthService;

    invoke-static {v0}, Lcom/yanhua/wifi/WiFiSignalStrengthService;->access$1100(Lcom/yanhua/wifi/WiFiSignalStrengthService;)I

    move-result v0

    int-to-long v0, v0

    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 115
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    :cond_2
    return-void
.end method
