.class Lcom/yanhua/femv2/ui/ChipPinView$1;
.super Ljava/lang/Object;
.source "ChipPinView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/ChipPinView;->startDrawingThread()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/ChipPinView;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/ChipPinView;)V
    .locals 0

    .line 633
    iput-object p1, p0, Lcom/yanhua/femv2/ui/ChipPinView$1;->this$0:Lcom/yanhua/femv2/ui/ChipPinView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 636
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ChipPinView$1;->this$0:Lcom/yanhua/femv2/ui/ChipPinView;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/ChipPinView;->access$100(Lcom/yanhua/femv2/ui/ChipPinView;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 637
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ChipPinView$1;->this$0:Lcom/yanhua/femv2/ui/ChipPinView;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/ChipPinView;->access$200(Lcom/yanhua/femv2/ui/ChipPinView;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 638
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ChipPinView$1;->this$0:Lcom/yanhua/femv2/ui/ChipPinView;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/ChipPinView;->access$300(Lcom/yanhua/femv2/ui/ChipPinView;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 639
    :try_start_0
    iget-object v2, p0, Lcom/yanhua/femv2/ui/ChipPinView$1;->this$0:Lcom/yanhua/femv2/ui/ChipPinView;

    invoke-static {v2, v1}, Lcom/yanhua/femv2/ui/ChipPinView;->access$402(Lcom/yanhua/femv2/ui/ChipPinView;Z)Z

    .line 640
    :goto_1
    iget-object v2, p0, Lcom/yanhua/femv2/ui/ChipPinView$1;->this$0:Lcom/yanhua/femv2/ui/ChipPinView;

    invoke-static {v2}, Lcom/yanhua/femv2/ui/ChipPinView;->access$400(Lcom/yanhua/femv2/ui/ChipPinView;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v2, :cond_0

    .line 642
    :try_start_1
    iget-object v2, p0, Lcom/yanhua/femv2/ui/ChipPinView$1;->this$0:Lcom/yanhua/femv2/ui/ChipPinView;

    invoke-static {v2}, Lcom/yanhua/femv2/ui/ChipPinView;->access$300(Lcom/yanhua/femv2/ui/ChipPinView;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 644
    :try_start_2
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_1

    .line 647
    :cond_0
    monitor-exit v0

    goto :goto_2

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1

    .line 649
    :cond_1
    :goto_2
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ChipPinView$1;->this$0:Lcom/yanhua/femv2/ui/ChipPinView;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/ChipPinView;->access$500(Lcom/yanhua/femv2/ui/ChipPinView;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 650
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ChipPinView$1;->this$0:Lcom/yanhua/femv2/ui/ChipPinView;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/ChipPinView;->access$600(Lcom/yanhua/femv2/ui/ChipPinView;)V

    const-wide/16 v2, 0x3e8

    .line 652
    :try_start_3
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_3

    :catch_1
    move-exception v0

    .line 654
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 656
    :goto_3
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ChipPinView$1;->this$0:Lcom/yanhua/femv2/ui/ChipPinView;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/ChipPinView;->access$600(Lcom/yanhua/femv2/ui/ChipPinView;)V

    .line 658
    :try_start_4
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_4

    :catch_2
    move-exception v0

    .line 660
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 662
    :goto_4
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ChipPinView$1;->this$0:Lcom/yanhua/femv2/ui/ChipPinView;

    invoke-static {v0, v1}, Lcom/yanhua/femv2/ui/ChipPinView;->access$502(Lcom/yanhua/femv2/ui/ChipPinView;Z)Z

    .line 664
    :cond_2
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ChipPinView$1;->this$0:Lcom/yanhua/femv2/ui/ChipPinView;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/ChipPinView;->access$700(Lcom/yanhua/femv2/ui/ChipPinView;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_3

    .line 665
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ChipPinView$1;->this$0:Lcom/yanhua/femv2/ui/ChipPinView;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/ChipPinView;->access$800(Lcom/yanhua/femv2/ui/ChipPinView;)V

    const-wide/16 v0, 0xbb8

    .line 667
    :try_start_5
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_5} :catch_3

    goto :goto_0

    :catch_3
    move-exception v0

    .line 669
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    .line 672
    :cond_3
    iget-object v0, p0, Lcom/yanhua/femv2/ui/ChipPinView$1;->this$0:Lcom/yanhua/femv2/ui/ChipPinView;

    invoke-static {v0, v1}, Lcom/yanhua/femv2/ui/ChipPinView;->access$202(Lcom/yanhua/femv2/ui/ChipPinView;Z)Z

    goto/16 :goto_0

    .line 675
    :cond_4
    invoke-static {}, Lcom/yanhua/femv2/ui/ChipPinView;->access$900()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "startDrawingThread, is stop:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/ui/ChipPinView$1;->this$0:Lcom/yanhua/femv2/ui/ChipPinView;

    invoke-static {v2}, Lcom/yanhua/femv2/ui/ChipPinView;->access$100(Lcom/yanhua/femv2/ui/ChipPinView;)Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
