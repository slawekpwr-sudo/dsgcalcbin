.class Lcom/yanhua/femv2/activity/VersionChangeActivity$2$1;
.super Ljava/lang/Object;
.source "VersionChangeActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/VersionChangeActivity$2;->dlgTapBtn(JII[Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/VersionChangeActivity$2;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/VersionChangeActivity$2;)V
    .locals 0

    .line 140
    iput-object p1, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/VersionChangeActivity$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    const-wide/16 v0, 0x3e8

    .line 144
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 145
    iget-object v0, p0, Lcom/yanhua/femv2/activity/VersionChangeActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/VersionChangeActivity$2;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/VersionChangeActivity$2;->this$0:Lcom/yanhua/femv2/activity/VersionChangeActivity;

    new-instance v1, Lcom/yanhua/femv2/activity/VersionChangeActivity$2$1$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/VersionChangeActivity$2$1$1;-><init>(Lcom/yanhua/femv2/activity/VersionChangeActivity$2$1;)V

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/VersionChangeActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 154
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method
