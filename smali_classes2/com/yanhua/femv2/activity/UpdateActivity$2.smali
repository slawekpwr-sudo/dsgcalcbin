.class Lcom/yanhua/femv2/activity/UpdateActivity$2;
.super Ljava/lang/Object;
.source "UpdateActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/UpdateActivity;->dismissDlg(Landroid/app/Dialog;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/UpdateActivity;

.field final synthetic val$dlg:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/UpdateActivity;Landroid/app/Dialog;)V
    .locals 0

    .line 513
    iput-object p1, p0, Lcom/yanhua/femv2/activity/UpdateActivity$2;->this$0:Lcom/yanhua/femv2/activity/UpdateActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/UpdateActivity$2;->val$dlg:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 516
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UpdateActivity$2;->val$dlg:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 517
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UpdateActivity$2;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    return-void
.end method
