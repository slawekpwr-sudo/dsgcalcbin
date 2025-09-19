.class Lcom/yanhua/femv2/device/business/FlowBusiness$3;
.super Ljava/lang/Object;
.source "FlowBusiness.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowBusiness;->processMD5_2202([B)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

.field final synthetic val$data:[B


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowBusiness;[B)V
    .locals 0

    .line 714
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$3;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iput-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$3;->val$data:[B

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 717
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$3;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$3;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    .line 718
    invoke-static {v1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$100(Lcom/yanhua/femv2/device/business/FlowBusiness;)Lcom/yanhua/femv2/device/business/DeviceFileReader;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->getFilePath()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$3;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    .line 719
    invoke-static {v2}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$100(Lcom/yanhua/femv2/device/business/FlowBusiness;)Lcom/yanhua/femv2/device/business/DeviceFileReader;

    move-result-object v2

    iget-short v2, v2, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mEncryptType:S

    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$3;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    .line 720
    invoke-static {v3}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$100(Lcom/yanhua/femv2/device/business/FlowBusiness;)Lcom/yanhua/femv2/device/business/DeviceFileReader;

    move-result-object v3

    iget-short v3, v3, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileType:S

    new-instance v4, Lcom/yanhua/femv2/device/business/FlowBusiness$3$1;

    invoke-direct {v4, p0}, Lcom/yanhua/femv2/device/business/FlowBusiness$3$1;-><init>(Lcom/yanhua/femv2/device/business/FlowBusiness$3;)V

    .line 717
    invoke-static {v0, v1, v2, v3, v4}, Lcom/yanhua/femv2/net/http/FileUploader;->upload(Landroid/content/Context;Ljava/lang/String;IILcom/yanhua/femv2/net/http/IFileResponseStub;)Z

    return-void
.end method
