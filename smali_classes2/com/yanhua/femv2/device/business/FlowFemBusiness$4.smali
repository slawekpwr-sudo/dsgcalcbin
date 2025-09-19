.class Lcom/yanhua/femv2/device/business/FlowFemBusiness$4;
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


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowFemBusiness;)V
    .locals 0

    .line 737
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$4;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 740
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$4;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;-><init>(Landroid/content/Context;)V

    .line 741
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$4;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    .line 742
    invoke-static {v2}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->access$000(Lcom/yanhua/femv2/device/business/FlowFemBusiness;)Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 741
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->setCurrentDir(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    .line 743
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$4;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    invoke-static {v1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->access$000(Lcom/yanhua/femv2/device/business/FlowFemBusiness;)Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->setFileName(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    .line 744
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$4;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->setListener(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$FSDListener;)V

    const/4 v1, 0x0

    .line 745
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->setCanceledOnTouchOutside(Z)V

    .line 746
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->setCancelable(Z)V

    .line 747
    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->show()V

    return-void
.end method
