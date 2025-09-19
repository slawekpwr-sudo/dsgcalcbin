.class Lcom/yanhua/femv2/device/business/FlowFemBusiness$1;
.super Ljava/lang/Object;
.source "FlowFemBusiness.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowFemBusiness;->commandHandler_7109(Ljava/nio/ByteBuffer;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

.field final synthetic val$path:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowFemBusiness;Ljava/lang/String;)V
    .locals 0

    .line 357
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$1;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iput-object p2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$1;->val$path:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 366
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$1;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    const v2, 0x7f1100cb

    invoke-direct {v0, v1, v2}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;-><init>(Landroid/content/Context;I)V

    .line 367
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$1;->val$path:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->setCurrentDir(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;

    .line 368
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$1;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->setListener(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$FSDListener;)V

    .line 369
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$1;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    invoke-static {v1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->access$000(Lcom/yanhua/femv2/device/business/FlowFemBusiness;)Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->setFileName(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;

    const/4 v1, 0x0

    .line 370
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->setCanceledOnTouchOutside(Z)V

    .line 371
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->setCancelable(Z)V

    .line 372
    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->show()V

    return-void
.end method
