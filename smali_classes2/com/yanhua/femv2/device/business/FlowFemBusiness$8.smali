.class Lcom/yanhua/femv2/device/business/FlowFemBusiness$8;
.super Ljava/lang/Object;
.source "FlowFemBusiness.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowFemBusiness;->showFileSaveDialog(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

.field final synthetic val$cDirpathTv:Landroid/widget/TextView;

.field final synthetic val$fileNameEt:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowFemBusiness;Landroid/widget/EditText;Landroid/widget/TextView;)V
    .locals 0

    .line 1463
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$8;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iput-object p2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$8;->val$fileNameEt:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$8;->val$cDirpathTv:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 1466
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$8;->val$fileNameEt:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, ".bin"

    .line 1467
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 1468
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1470
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$8;->val$cDirpathTv:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1471
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1472
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1474
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$8;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object v3, v2, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    const v4, 0x7f1001f4

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v1, p1, v0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->access$200(Lcom/yanhua/femv2/device/business/FlowFemBusiness;Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 1477
    :cond_1
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$8;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object v2, v2, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iput-object p1, v2, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileName:Ljava/lang/String;

    .line 1478
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$8;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iput-object v0, p1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFilePath:Ljava/lang/String;

    .line 1479
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$8;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFilePath:Ljava/lang/String;

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 1480
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$8;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v2, v0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFilePath:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFilePath:Ljava/lang/String;

    .line 1481
    :cond_2
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$8;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->prepare()Z

    .line 1482
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$8;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-byte v0, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->businessId:B

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$8;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-byte v2, v2, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->processId:B

    invoke-virtual {p1, v0, v2}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->rspFor7109(BB)V

    .line 1483
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$8;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    invoke-static {p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->access$300(Lcom/yanhua/femv2/device/business/FlowFemBusiness;)V

    .line 1485
    :try_start_0
    invoke-virtual {v1}, Ljava/io/File;->createNewFile()Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1487
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    return-void
.end method
