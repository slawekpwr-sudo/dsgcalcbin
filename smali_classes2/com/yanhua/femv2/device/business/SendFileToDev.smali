.class public final Lcom/yanhua/femv2/device/business/SendFileToDev;
.super Lcom/yanhua/femv2/device/business/DevAccess;
.source "SendFileToDev.java"


# static fields
.field private static final REQ_BYTE_BUFF_LEN:I = 0x8a

.field private static final START_OF_FILE_BYTES:I = 0x80


# instance fields
.field private mRemainDataCount:I


# direct methods
.method public constructor <init>(BSSS[BLcom/yanhua/femv2/device/business/DevAccess$DevAccessListener;)V
    .locals 0

    .line 27
    invoke-direct/range {p0 .. p6}, Lcom/yanhua/femv2/device/business/DevAccess;-><init>(BSSS[BLcom/yanhua/femv2/device/business/DevAccess$DevAccessListener;)V

    const/4 p1, 0x0

    .line 23
    iput p1, p0, Lcom/yanhua/femv2/device/business/SendFileToDev;->mRemainDataCount:I

    if-eqz p5, :cond_0

    .line 29
    array-length p1, p5

    iput p1, p0, Lcom/yanhua/femv2/device/business/SendFileToDev;->mRemainDataCount:I

    :cond_0
    return-void
.end method

.method private reqSendData()V
    .locals 4

    .line 33
    iget v0, p0, Lcom/yanhua/femv2/device/business/SendFileToDev;->mRemainDataCount:I

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    const/4 v0, -0x1

    .line 34
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/common/AppContext;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f10040e

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/yanhua/femv2/device/business/SendFileToDev;->notifyListener(ILjava/lang/String;)V

    return-void

    .line 37
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/SendFileToDev;->mByteBuffer:Ljava/nio/ByteBuffer;

    const/16 v1, 0x8a

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/SendFileToDev;->mByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    if-ge v0, v1, :cond_1

    goto :goto_0

    .line 40
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/SendFileToDev;->mByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    goto :goto_1

    .line 38
    :cond_2
    :goto_0
    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/device/business/SendFileToDev;->mByteBuffer:Ljava/nio/ByteBuffer;

    .line 41
    :goto_1
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/SendFileToDev;->mByteBuffer:Ljava/nio/ByteBuffer;

    iget-short v1, p0, Lcom/yanhua/femv2/device/business/SendFileToDev;->mBusinessNo:S

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 42
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/SendFileToDev;->mByteBuffer:Ljava/nio/ByteBuffer;

    iget-short v1, p0, Lcom/yanhua/femv2/device/business/SendFileToDev;->mAppNo:S

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 43
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/SendFileToDev;->mByteBuffer:Ljava/nio/ByteBuffer;

    iget-short v1, p0, Lcom/yanhua/femv2/device/business/SendFileToDev;->mAppVersion:S

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 44
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/SendFileToDev;->mByteBuffer:Ljava/nio/ByteBuffer;

    iget v1, p0, Lcom/yanhua/femv2/device/business/SendFileToDev;->mRemainDataCount:I

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 45
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/SendFileToDev;->mByteBuffer:Ljava/nio/ByteBuffer;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/SendFileToDev;->mData:[B

    const/4 v2, 0x0

    const/16 v3, 0x80

    invoke-virtual {v0, v1, v2, v3}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 46
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/SendFileToDev;->mByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 47
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/SendFileToDev;->mByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/device/business/SendFileToDev;->sendData([B)V

    return-void
.end method


# virtual methods
.method public idle()V
    .locals 0

    return-void
.end method

.method public resendcountnull(Lcom/yanhua/femv2/acdp2tcp/SendDataObject;)V
    .locals 0

    return-void
.end method

.method public tcpConnected()V
    .locals 2

    .line 54
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/business/SendFileToDev;->registerNetListener()V

    .line 55
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/common/AppContext;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f1000d6

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {p0, v1, v0}, Lcom/yanhua/femv2/device/business/SendFileToDev;->notifyListener(ILjava/lang/String;)V

    return-void
.end method

.method public tcpDisconnected()V
    .locals 2

    .line 60
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/business/SendFileToDev;->closeTcpClient()V

    .line 61
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/common/AppContext;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f1000d5

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {p0, v1, v0}, Lcom/yanhua/femv2/device/business/SendFileToDev;->notifyListener(ILjava/lang/String;)V

    return-void
.end method

.method public tcpError(ILjava/lang/String;)V
    .locals 1

    .line 95
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object p2

    invoke-virtual {p2}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->start()V

    .line 96
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/business/SendFileToDev;->closeTcpClient()V

    const/4 p2, -0x1

    const/4 v0, 0x2

    if-ne v0, p1, :cond_0

    .line 98
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/common/AppContext;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f1000d5

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Lcom/yanhua/femv2/device/business/SendFileToDev;->notifyListener(ILjava/lang/String;)V

    goto :goto_0

    .line 100
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/common/AppContext;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f100243

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Lcom/yanhua/femv2/device/business/SendFileToDev;->notifyListener(ILjava/lang/String;)V

    :goto_0
    return-void
.end method

.method public tcpReceive([BI)V
    .locals 2

    if-nez p1, :cond_0

    const/4 p1, -0x1

    .line 68
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p2

    invoke-virtual {p2}, Lcom/yanhua/femv2/common/AppContext;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f1003be

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/device/business/SendFileToDev;->notifyListener(ILjava/lang/String;)V

    return-void

    .line 71
    :cond_0
    iget p2, p0, Lcom/yanhua/femv2/device/business/SendFileToDev;->mExeStep:I

    const/4 v0, 0x1

    if-eqz p2, :cond_1

    if-eq p2, v0, :cond_2

    const/4 p1, 0x2

    goto :goto_0

    :cond_1
    const/16 p2, -0x5aa6

    const/4 v1, 0x0

    .line 73
    aget-byte v1, p1, v1

    shl-int/lit8 v1, v1, 0x8

    aget-byte v0, p1, v0

    or-int/2addr v0, v1

    if-ne p2, v0, :cond_2

    iget-byte p2, p0, Lcom/yanhua/femv2/device/business/SendFileToDev;->mFlowNo:B

    const/4 v0, 0x4

    aget-byte p1, p1, v0

    :cond_2
    :goto_0
    return-void
.end method

.method public tcpSendOk()V
    .locals 0

    return-void
.end method

.method public tcpTimeout()V
    .locals 1

    .line 90
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->start()V

    return-void
.end method
