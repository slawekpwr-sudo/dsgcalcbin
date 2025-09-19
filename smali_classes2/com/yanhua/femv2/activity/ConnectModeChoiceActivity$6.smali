.class Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$6;
.super Ljava/lang/Object;
.source "ConnectModeChoiceActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)V
    .locals 0

    .line 299
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$6;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 302
    sget-object v0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->TAG:Ljava/lang/String;

    const-string v1, "stopScanRunnable"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 303
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$6;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->access$300(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;Z)V

    return-void
.end method
