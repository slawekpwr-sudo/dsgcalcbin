.class Lcom/yanhua/femv2/device/business/FlowFemBusiness$12;
.super Ljava/lang/Object;
.source "FlowFemBusiness.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowFemBusiness;->showTipDialog(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

.field final synthetic val$fileName:Ljava/lang/String;

.field final synthetic val$filePath:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowFemBusiness;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1575
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$12;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iput-object p2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$12;->val$fileName:Ljava/lang/String;

    iput-object p3, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$12;->val$filePath:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1578
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$12;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    invoke-static {p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->access$500(Lcom/yanhua/femv2/device/business/FlowFemBusiness;)V

    .line 1579
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$12;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$12;->val$fileName:Ljava/lang/String;

    iput-object v0, p1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileName:Ljava/lang/String;

    .line 1580
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$12;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$12;->val$filePath:Ljava/lang/String;

    iput-object v0, p1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFilePath:Ljava/lang/String;

    .line 1581
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$12;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFilePath:Ljava/lang/String;

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 1582
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$12;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v1, v0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFilePath:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFilePath:Ljava/lang/String;

    .line 1583
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$12;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->prepare()Z

    .line 1584
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$12;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-byte v0, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->businessId:B

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$12;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-byte v1, v1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->processId:B

    invoke-virtual {p1, v0, v1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->rspFor7109(BB)V

    .line 1585
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$12;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    invoke-static {p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->access$300(Lcom/yanhua/femv2/device/business/FlowFemBusiness;)V

    return-void
.end method
