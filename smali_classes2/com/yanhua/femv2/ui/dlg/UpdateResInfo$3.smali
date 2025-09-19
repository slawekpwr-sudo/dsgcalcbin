.class Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$3;
.super Ljava/lang/Object;
.source "UpdateResInfo.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;->dismissDlg(Landroid/app/Dialog;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;

.field final synthetic val$dlg:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;Landroid/app/Dialog;)V
    .locals 0

    .line 222
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$3;->this$0:Lcom/yanhua/femv2/ui/dlg/UpdateResInfo;

    iput-object p2, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$3;->val$dlg:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 225
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$3;->val$dlg:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 226
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResInfo$3;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    return-void
.end method
