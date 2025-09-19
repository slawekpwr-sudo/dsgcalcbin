.class Lcom/yanhua/femv2/acdp2tcp/Controller$7;
.super Ljava/lang/Object;
.source "Controller.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/acdp2tcp/Controller;->changeCHVersion(Lcom/yanhua/femv2/device/mode/DeviceInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/acdp2tcp/Controller;

.field final synthetic val$deviceInfo:Lcom/yanhua/femv2/device/mode/DeviceInfo;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/acdp2tcp/Controller;Lcom/yanhua/femv2/device/mode/DeviceInfo;)V
    .locals 0

    .line 598
    iput-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/Controller$7;->this$0:Lcom/yanhua/femv2/acdp2tcp/Controller;

    iput-object p2, p0, Lcom/yanhua/femv2/acdp2tcp/Controller$7;->val$deviceInfo:Lcom/yanhua/femv2/device/mode/DeviceInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 602
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v1

    iget-object v1, v1, Lcom/yanhua/femv2/common/AppContext;->currentActivity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;-><init>(Landroid/content/Context;)V

    .line 603
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v1

    iget-object v1, v1, Lcom/yanhua/femv2/common/AppContext;->currentActivity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    const v2, 0x7f10054f

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    .line 604
    new-instance v1, Lcom/yanhua/femv2/acdp2tcp/Controller$7$1;

    invoke-direct {v1, p0, v0}, Lcom/yanhua/femv2/acdp2tcp/Controller$7$1;-><init>(Lcom/yanhua/femv2/acdp2tcp/Controller$7;Lcom/yanhua/femv2/ui/dlg/YesNoDlg;)V

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setCallback(Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;)V

    .line 620
    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->show()V

    return-void
.end method
