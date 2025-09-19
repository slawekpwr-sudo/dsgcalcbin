.class Lcom/yanhua/femv2/device/business/FlowHexBuiness$4$1;
.super Ljava/lang/Object;
.source "FlowHexBuiness.java"

# interfaces
.implements Lcom/yanhua/femv2/net/http/IFileResponseStub;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;)V
    .locals 0

    .line 1000
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4$1;->this$1:Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public error(Ljava/lang/String;)V
    .locals 2

    .line 1010
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1011
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4$1;->this$1:Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;->this$0:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4$1;->this$1:Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;->this$0:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mContext:Landroid/content/Context;

    const v1, 0x7f100144

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->access$200(Lcom/yanhua/femv2/device/business/FlowHexBuiness;Ljava/lang/String;)V

    goto :goto_0

    .line 1013
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4$1;->this$1:Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;->this$0:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->access$200(Lcom/yanhua/femv2/device/business/FlowHexBuiness;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public file(Ljava/io/File;)V
    .locals 8

    .line 1024
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1025
    invoke-static {p1}, Lcom/yanhua/femv2/utils/FileUtils;->readTxtFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 1027
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "html"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1028
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4$1;->this$1:Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;->this$0:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4$1;->this$1:Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;->this$0:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mContext:Landroid/content/Context;

    const v1, 0x7f100143

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->access$200(Lcom/yanhua/femv2/device/business/FlowHexBuiness;Ljava/lang/String;)V

    return-void

    .line 1032
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/ToolsMD5;->md5(Ljava/lang/String;)[B

    move-result-object v0

    .line 1033
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4$1;->this$1:Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;->this$0:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v2

    long-to-int v3, v2

    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    iput-object v2, v1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    .line 1034
    invoke-static {p1}, Lcom/yanhua/femv2/utils/FileUtils;->getFileByte(Ljava/io/File;)[B

    move-result-object p1

    .line 1035
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4$1;->this$1:Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;->this$0:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iput-object v0, v1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->md5:[B

    .line 1036
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4$1;->this$1:Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;->this$0:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 1037
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4$1;->this$1:Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;->this$0:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 1038
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4$1;->this$1:Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;->this$0:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    array-length v2, p1

    int-to-long v2, v2

    iput-wide v2, v1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFileSize:J

    .line 1039
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4$1;->this$1:Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;->this$0:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4$1;->this$1:Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;

    iget-object v2, v2, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;->val$bFileName:[B

    iput-object v2, v1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileName:[B

    const/4 v1, 0x2

    new-array v2, v1, [B

    .line 1040
    fill-array-data v2, :array_0

    const/16 v3, 0x3a

    const/16 v4, 0x3f

    .line 1042
    invoke-static {v4}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    new-array v5, v1, [B

    .line 1043
    fill-array-data v5, :array_1

    new-array v6, v1, [B

    .line 1044
    fill-array-data v6, :array_2

    .line 1046
    invoke-virtual {v4, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    iget-object v7, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4$1;->this$1:Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;

    iget-object v7, v7, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;->this$0:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    iget-byte v7, v7, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->businessId:B

    invoke-virtual {v2, v7}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v2

    iget-object v7, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4$1;->this$1:Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;

    iget-object v7, v7, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;->this$0:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    iget-byte v7, v7, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->processId:B

    invoke-virtual {v2, v7}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v2

    int-to-short v3, v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4$1;->this$1:Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;

    iget-object v2, v2, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;->val$bFileName:[B

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    array-length p1, p1

    invoke-virtual {v1, p1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 1047
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object p1

    const/16 v0, -0x40

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->send(B[B)V

    return-void

    :array_0
    .array-data 1
        0x31t
        0x9t
    .end array-data

    nop

    :array_1
    .array-data 1
        0x0t
        0x0t
    .end array-data

    nop

    :array_2
    .array-data 1
        0x0t
        0x0t
    .end array-data
.end method

.method public progress(JJ)V
    .locals 0

    return-void
.end method

.method public success(Ljava/lang/String;)V
    .locals 1

    .line 1004
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4$1;->this$1:Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;->this$0:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    sget-object v0, Lcom/yanhua/femv2/device/business/FlowStep;->POST_DOWNLOAD_FILE_RSP:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->setStep(Lcom/yanhua/femv2/device/business/FlowStep;)V

    return-void
.end method
