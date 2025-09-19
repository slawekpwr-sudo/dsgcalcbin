.class Lcom/yanhua/femv2/activity/UpdateActivity$1;
.super Ljava/lang/Object;
.source "UpdateActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/UpdateActivity;->showProcessDlg()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/UpdateActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/UpdateActivity;)V
    .locals 0

    .line 433
    iput-object p1, p0, Lcom/yanhua/femv2/activity/UpdateActivity$1;->this$0:Lcom/yanhua/femv2/activity/UpdateActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 437
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UpdateActivity$1;->this$0:Lcom/yanhua/femv2/activity/UpdateActivity;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/UpdateActivity$1;->this$0:Lcom/yanhua/femv2/activity/UpdateActivity;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/UpdateActivity;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/UpdateActivity;->dismissDlg(Landroid/app/Dialog;)V

    .line 438
    new-instance v0, Lcom/yanhua/femv2/ui/indicator/CircleIndicator;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/UpdateActivity$1;->this$0:Lcom/yanhua/femv2/activity/UpdateActivity;

    invoke-direct {v0, v1}, Lcom/yanhua/femv2/ui/indicator/CircleIndicator;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 439
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/indicator/CircleIndicator;->setCancelable(Z)V

    .line 440
    iget-object v1, p0, Lcom/yanhua/femv2/activity/UpdateActivity$1;->this$0:Lcom/yanhua/femv2/activity/UpdateActivity;

    iput-object v0, v1, Lcom/yanhua/femv2/activity/UpdateActivity;->mDialog:Landroid/app/Dialog;

    .line 441
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UpdateActivity$1;->this$0:Lcom/yanhua/femv2/activity/UpdateActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/UpdateActivity;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 443
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method
