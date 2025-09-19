.class Lcom/yanhua/femv2/device/business/FlowFemBusiness$17$1;
.super Ljava/lang/Object;
.source "FlowFemBusiness.java"

# interfaces
.implements Lcom/yanhua/femv2/net/http/IFileResponseStub;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;)V
    .locals 0

    .line 1727
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$17$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public error(Ljava/lang/String;)V
    .locals 2

    .line 1739
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->TAG:Ljava/lang/String;

    const-string v1, "\u4e0b\u8f7dFEMBin\u6587\u4ef6\u5931\u8d25"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1740
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$17$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->dismissProcessState()V

    .line 1743
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1744
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$17$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$17$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    const v1, 0x7f100144

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->access$600(Lcom/yanhua/femv2/device/business/FlowFemBusiness;Ljava/lang/String;)V

    goto :goto_0

    .line 1747
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$17$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$17$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    const v1, 0x7f100519

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->access$600(Lcom/yanhua/femv2/device/business/FlowFemBusiness;Ljava/lang/String;)V

    .line 1749
    :goto_0
    new-instance p1, Ljava/io/File;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$17$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFilePath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$17$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    invoke-static {v1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->access$000(Lcom/yanhua/femv2/device/business/FlowFemBusiness;)Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1750
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1751
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    :cond_1
    return-void
.end method

.method public file(Ljava/io/File;)V
    .locals 3

    .line 1762
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->TAG:Ljava/lang/String;

    const-string v1, "\u6210\u529f\u4e0b\u8f7d\u6587\u4ef6\u53d1\u7ed9\u8bbe\u5907"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1763
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$17$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->dismissProcessState()V

    .line 1764
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$17$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    invoke-static {v0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->access$700(Lcom/yanhua/femv2/device/business/FlowFemBusiness;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "small"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1766
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$17$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->access$800(Lcom/yanhua/femv2/device/business/FlowFemBusiness;Ljava/io/File;)V

    goto :goto_0

    .line 1770
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$17$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v1

    long-to-int v2, v1

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    iput-object v1, v0, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    .line 1771
    invoke-static {p1}, Lcom/yanhua/femv2/utils/FileUtils;->getFileByte(Ljava/io/File;)[B

    move-result-object v0

    .line 1772
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$17$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/yanhua/femv2/utils/ToolsMD5;->md5(Ljava/lang/String;)[B

    move-result-object p1

    iput-object p1, v1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->md5:[B

    .line 1773
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$17$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 1774
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$17$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 1775
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$17$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    array-length v0, v0

    int-to-long v0, v0

    iput-wide v0, p1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFileSize:J

    .line 1776
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$17$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->rspFor7109_0A_E001()V

    :goto_0
    return-void
.end method

.method public progress(JJ)V
    .locals 0

    return-void
.end method

.method public success(Ljava/lang/String;)V
    .locals 1

    .line 1731
    sget-object p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->TAG:Ljava/lang/String;

    const-string v0, "\u6210\u529f\u4e0b\u8f7dFEMBin\u6587\u4ef6"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1732
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$17$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->dismissProcessState()V

    .line 1734
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$17$1;->this$1:Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;->this$0:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    sget-object v0, Lcom/yanhua/femv2/device/business/FlowStep;->POST_DOWNLOAD_FILE_RSP:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->setStep(Lcom/yanhua/femv2/device/business/FlowStep;)V

    return-void
.end method
