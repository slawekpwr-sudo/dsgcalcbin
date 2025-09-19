.class Lcom/yanhua/femv2/activity/FlowControl$1;
.super Ljava/lang/Object;
.source "FlowControl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/FlowControl;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/FlowControl;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/FlowControl;)V
    .locals 0

    .line 129
    iput-object p1, p0, Lcom/yanhua/femv2/activity/FlowControl$1;->this$0:Lcom/yanhua/femv2/activity/FlowControl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 134
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-ge v0, v1, :cond_0

    return-void

    .line 138
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/activity/FlowControl;->access$000()Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object v0

    const-string v1, "background_run_prompt_time"

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->get(Ljava/lang/String;J)J

    move-result-wide v0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_1

    .line 141
    invoke-static {}, Lcom/yanhua/femv2/activity/FlowControl;->access$000()Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object v2

    const-string v3, "software_self_start"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->get(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 142
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    const-wide/32 v0, 0x5265c00

    cmp-long v4, v2, v0

    if-gez v4, :cond_1

    return-void

    :cond_1
    const-wide/16 v0, 0xbb8

    .line 148
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 149
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl$1;->this$0:Lcom/yanhua/femv2/activity/FlowControl;

    new-instance v1, Lcom/yanhua/femv2/activity/FlowControl$1$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/FlowControl$1$1;-><init>(Lcom/yanhua/femv2/activity/FlowControl$1;)V

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/FlowControl;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 192
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_0
    return-void
.end method
