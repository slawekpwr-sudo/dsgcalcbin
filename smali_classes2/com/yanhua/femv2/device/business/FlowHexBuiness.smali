.class public Lcom/yanhua/femv2/device/business/FlowHexBuiness;
.super Lcom/yanhua/femv2/device/business/FlowFemBusiness;
.source "FlowHexBuiness.java"

# interfaces
.implements Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;


# static fields
.field private static TAG:Ljava/lang/String;


# instance fields
.field private cacheSize:I

.field hexProcessTv:Landroid/widget/TextView;

.field private isDevApplayHexData:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private isEraseHexData:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private isLog:Z

.field private mChipIndex:S

.field private mFillHexBuffer:Lbuffer/IoBuffer;

.field private mFunction9Dialog:Landroid/app/Dialog;

.field private mProcessTipDialog:Landroid/app/Dialog;

.field private mScrHexBuffer:Lbuffer/IoBuffer;

.field private mSerIndex:S


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 58
    const-class v0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/yanhua/femv2/device/business/IFlowStub;Lcom/yanhua/femv2/presenter/HexPresenter;)V
    .locals 0

    .line 75
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;-><init>(Landroid/content/Context;Lcom/yanhua/femv2/device/business/IFlowStub;)V

    const/4 p1, 0x2

    .line 59
    iput-short p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mSerIndex:S

    const/16 p1, 0xb

    .line 60
    iput-short p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mChipIndex:S

    const/16 p1, 0x2000

    .line 61
    iput p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->cacheSize:I

    const/4 p1, 0x1

    .line 70
    iput-boolean p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->isLog:Z

    .line 71
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->isDevApplayHexData:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 72
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->isEraseHexData:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 76
    iput-object p3, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mHexPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/device/business/FlowHexBuiness;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->sendHexC09B()V

    return-void
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/device/business/FlowHexBuiness;)Landroid/app/Dialog;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mProcessTipDialog:Landroid/app/Dialog;

    return-object p0
.end method

.method static synthetic access$102(Lcom/yanhua/femv2/device/business/FlowHexBuiness;Landroid/app/Dialog;)Landroid/app/Dialog;
    .locals 0

    .line 57
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mProcessTipDialog:Landroid/app/Dialog;

    return-object p1
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/device/business/FlowHexBuiness;Ljava/lang/String;)V
    .locals 0

    .line 57
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->showErrorDialog(Ljava/lang/String;)V

    return-void
.end method

.method private closeProcessTipDialog()V
    .locals 2

    .line 979
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/yanhua/femv2/device/business/FlowHexBuiness$3;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/device/business/FlowHexBuiness$3;-><init>(Lcom/yanhua/femv2/device/business/FlowHexBuiness;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private commandHandler_7109(Ljava/nio/ByteBuffer;)V
    .locals 2

    .line 162
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    iput-byte v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->businessId:B

    .line 163
    iget-byte v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->businessId:B

    const/16 v1, -0x7f

    if-eq v0, v1, :cond_2

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/16 v1, 0x60

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 182
    :cond_0
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->commandHandler_710960(Ljava/nio/ByteBuffer;)V

    goto :goto_0

    .line 168
    :cond_1
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->checkPin()V

    goto :goto_0

    .line 173
    :cond_2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->TAG:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "---\u8fde\u63a5\u5f02\u5e38,ECU\u6ca1\u6709\u914d\u7f6e\u8be5\u7cfb\u7edf"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;)V

    .line 174
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mContext:Landroid/content/Context;

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mContext:Landroid/content/Context;

    const v1, 0x7f1000d4

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private commandHandler_710960(Ljava/nio/ByteBuffer;)V
    .locals 3

    .line 190
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    iput-byte v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->processId:B

    .line 191
    iget-byte v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->processId:B

    add-int/lit8 v0, v0, 0x1

    const/16 v1, 0xff

    if-le v0, v1, :cond_0

    const/4 v0, 0x0

    .line 192
    iput-byte v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->processId:B

    goto :goto_0

    .line 194
    :cond_0
    iget-byte v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->processId:B

    add-int/lit8 v0, v0, 0x1

    int-to-byte v0, v0

    iput-byte v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->processId:B

    .line 196
    :goto_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    .line 197
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_1

    .line 270
    :pswitch_0
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->TAG:Ljava/lang/String;

    const-string v2, "commandHandler_710960 0x0C"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 271
    invoke-direct {p0, p1, v1}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->commandHandler_7109600C(Ljava/nio/ByteBuffer;I)V

    goto/16 :goto_1

    .line 265
    :pswitch_1
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->TAG:Ljava/lang/String;

    const-string v1, "commandHandler_710960 0x0B"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 266
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->commandHandler_7109600B(Ljava/nio/ByteBuffer;)V

    goto/16 :goto_1

    .line 259
    :pswitch_2
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->TAG:Ljava/lang/String;

    const-string v1, "commandHandler_710960 0x0A"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 260
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->commandHandler_7109600A(Ljava/nio/ByteBuffer;)V

    goto/16 :goto_1

    .line 251
    :pswitch_3
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->TAG:Ljava/lang/String;

    const-string v1, "commandHandler_710960 0x09"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 252
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->startPassiveRecvTimer()V

    .line 254
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->commandHandler_71096009(Ljava/nio/ByteBuffer;)V

    goto :goto_1

    .line 247
    :pswitch_4
    sget-object p1, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->TAG:Ljava/lang/String;

    const-string v0, "commandHandler_710960 0x08"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 242
    :pswitch_5
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->TAG:Ljava/lang/String;

    const-string v2, "commandHandler_710960 0x07"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 243
    invoke-direct {p0, p1, v1}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->commandHandler_71096007(Ljava/nio/ByteBuffer;I)V

    goto :goto_1

    .line 237
    :pswitch_6
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->TAG:Ljava/lang/String;

    const-string v2, "commandHandler_710960 0x06"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 238
    invoke-direct {p0, p1, v1}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->commandHandler_71096006(Ljava/nio/ByteBuffer;I)V

    goto :goto_1

    .line 231
    :pswitch_7
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->TAG:Ljava/lang/String;

    const-string v1, "commandHandler_710960 0x05"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 232
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->commandHandler_71096005(Ljava/nio/ByteBuffer;)V

    goto :goto_1

    .line 225
    :pswitch_8
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->TAG:Ljava/lang/String;

    const-string v2, "commandHandler_710960 0x04"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 226
    invoke-direct {p0, p1, v1}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->commandHandler_71096004(Ljava/nio/ByteBuffer;I)V

    goto :goto_1

    .line 219
    :pswitch_9
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->TAG:Ljava/lang/String;

    const-string v1, "commandHandler_710960 0x03"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 220
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->commandHandler_71096003(Ljava/nio/ByteBuffer;)V

    goto :goto_1

    .line 213
    :pswitch_a
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->TAG:Ljava/lang/String;

    const-string v1, "commandHandler_710960 0x02"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 214
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->commandHandler_71096002(Ljava/nio/ByteBuffer;)V

    goto :goto_1

    .line 207
    :pswitch_b
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->TAG:Ljava/lang/String;

    const-string v1, "commandHandler_710960 0x01"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 208
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->commandHandler_71096001(Ljava/nio/ByteBuffer;)V

    goto :goto_1

    .line 202
    :pswitch_c
    sget-object p1, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->TAG:Ljava/lang/String;

    const-string v0, "commandHandler_710960 0x00"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private commandHandler_71096001(Ljava/nio/ByteBuffer;)V
    .locals 9

    .line 278
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->closeProcessTipDialog()V

    const/4 v0, 0x4

    new-array v1, v0, [B

    .line 280
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 281
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    if-lez v2, :cond_1

    const/4 v3, 0x0

    .line 283
    invoke-static {v1, v3}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([BZ)Ljava/lang/String;

    move-result-object v1

    .line 284
    new-array v4, v2, [Ljava/lang/String;

    .line 285
    new-instance v5, Landroid/util/SparseArray;

    invoke-direct {v5, v2}, Landroid/util/SparseArray;-><init>(I)V

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v2, :cond_0

    new-array v7, v0, [B

    .line 288
    invoke-virtual {p1, v7}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 289
    invoke-static {v7, v3}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([BZ)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v4, v6

    .line 290
    iget-object v7, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mHexPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-virtual {v7}, Lcom/yanhua/femv2/presenter/HexPresenter;->getTipModeMap()Ljava/util/Map;

    move-result-object v7

    aget-object v8, v4, v6

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/yanhua/femv2/device/mode/TipMode;

    invoke-virtual {v7}, Lcom/yanhua/femv2/device/mode/TipMode;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 293
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mHexPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/presenter/HexPresenter;->getTipModeMap()Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/device/mode/TipMode;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/TipMode;->getName()Ljava/lang/String;

    move-result-object p1

    .line 294
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    const v1, -0xffffffe

    invoke-interface {v0, v1, p1, v5}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method private commandHandler_71096002(Ljava/nio/ByteBuffer;)V
    .locals 0

    .line 299
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->closeProcessTipDialog()V

    return-void
.end method

.method private commandHandler_71096003(Ljava/nio/ByteBuffer;)V
    .locals 7

    .line 303
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->closeProcessTipDialog()V

    .line 304
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    .line 305
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x4

    if-ne v0, v2, :cond_1

    if-lez v1, :cond_3

    .line 309
    new-array v0, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v1, :cond_3

    new-array v5, v3, [B

    .line 312
    invoke-virtual {p1, v5}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 313
    invoke-static {v5, v2}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([BZ)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v5

    .line 314
    iget-object v6, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mHexPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-virtual {v6}, Lcom/yanhua/femv2/presenter/HexPresenter;->getTipModeMap()Ljava/util/Map;

    move-result-object v6

    invoke-interface {v6, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/yanhua/femv2/device/mode/TipMode;

    if-eqz v5, :cond_0

    .line 316
    invoke-virtual {v5}, Lcom/yanhua/femv2/device/mode/TipMode;->getName()Ljava/lang/String;

    move-result-object v5

    .line 317
    aput-object v5, v0, v4

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    new-array v0, v3, [B

    new-array v1, v3, [B

    .line 324
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 325
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    goto :goto_1

    :cond_2
    const/4 v1, 0x3

    if-ne v0, v1, :cond_3

    new-array v0, v3, [B

    .line 328
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    :cond_3
    :goto_1
    return-void
.end method

.method private commandHandler_71096004(Ljava/nio/ByteBuffer;I)V
    .locals 8

    .line 333
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->closeProcessTipDialog()V

    .line 334
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    .line 335
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    const/4 v2, 0x4

    const/4 v3, 0x1

    if-ne v0, v3, :cond_2

    if-lez v1, :cond_4

    .line 340
    new-array v0, v1, [Ljava/lang/String;

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v1, :cond_1

    new-array v6, v2, [B

    .line 343
    invoke-virtual {p1, v6}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 344
    invoke-static {v6, v4}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([BZ)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v6

    .line 345
    iget-object v7, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mHexPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-virtual {v7}, Lcom/yanhua/femv2/presenter/HexPresenter;->getTipModeMap()Ljava/util/Map;

    move-result-object v7

    invoke-interface {v7, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/yanhua/femv2/device/mode/TipMode;

    if-eqz v6, :cond_0

    .line 347
    invoke-virtual {v6}, Lcom/yanhua/femv2/device/mode/TipMode;->getName()Ljava/lang/String;

    move-result-object v6

    .line 348
    aput-object v6, v0, v5

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_1
    sub-int/2addr p2, v3

    sub-int/2addr p2, v3

    mul-int/lit8 v1, v1, 0x4

    sub-int/2addr p2, v1

    if-lez p2, :cond_4

    .line 355
    new-array p2, p2, [B

    .line 356
    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 357
    invoke-static {p2, v4}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([BZ)Ljava/lang/String;

    move-result-object p1

    const-string p2, "00"

    .line 358
    invoke-virtual {p1, p2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 359
    :goto_1
    array-length p2, p1

    if-ge v4, p2, :cond_4

    .line 360
    aget-object p2, p1, v4

    invoke-static {p2}, Lcom/yanhua/femv2/utils/HexParse;->convertHexToString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    aput-object p2, p1, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_2
    const/4 v1, 0x2

    if-ne v0, v1, :cond_3

    new-array v0, v2, [B

    new-array v1, v2, [B

    .line 367
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 368
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    sub-int/2addr p2, v3

    sub-int/2addr p2, v3

    add-int/lit8 p2, p2, -0x8

    if-lez p2, :cond_4

    .line 371
    new-array p2, p2, [B

    .line 372
    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    goto :goto_2

    :cond_3
    const/4 v1, 0x3

    if-ne v0, v1, :cond_4

    new-array v0, v2, [B

    .line 376
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    sub-int/2addr p2, v3

    sub-int/2addr p2, v3

    sub-int/2addr p2, v2

    if-lez p2, :cond_4

    .line 379
    new-array p2, p2, [B

    .line 380
    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    :cond_4
    :goto_2
    return-void
.end method

.method private commandHandler_71096005(Ljava/nio/ByteBuffer;)V
    .locals 10

    .line 386
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->closeProcessTipDialog()V

    .line 388
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    const-string v1, "upload"

    const/16 v2, 0x10

    const-string v3, "US-ASCII"

    const/16 v4, 0x20

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x2

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    .line 481
    :pswitch_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->isDevApplyData:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 482
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    sub-int/2addr v0, v4

    add-int/lit8 v0, v0, -0x4

    sub-int/2addr v0, v2

    sub-int/2addr v0, v7

    sub-int/2addr v0, v7

    .line 483
    new-array v0, v0, [B

    .line 484
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 485
    new-instance v1, Ljava/lang/String;

    invoke-static {v3}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 486
    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    const-string v2, "\\"

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    new-array v1, v4, [B

    .line 488
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 489
    new-instance p1, Ljava/lang/String;

    invoke-static {v3}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v2

    invoke-direct {p1, v1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 490
    new-instance v2, Ljava/io/File;

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/String;

    const-string v4, "temp"

    invoke-static {v4}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v5

    aput-object v0, v3, v6

    aput-object p1, v3, v7

    invoke-static {v3}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 492
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 493
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/16 v8, 0x1400

    cmp-long v6, v3, v8

    if-gez v6, :cond_0

    .line 494
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 496
    invoke-direct {p0, v0, p1, v1, v2}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->downloadFemBin(Ljava/lang/String;Ljava/lang/String;[BLjava/io/File;)V

    return-void

    .line 499
    :cond_0
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/yanhua/femv2/utils/ToolsMD5;->md5(Ljava/lang/String;)[B

    move-result-object p1

    .line 500
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    long-to-int v4, v3

    invoke-static {v4}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    iput-object v3, v0, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    .line 501
    invoke-static {v2}, Lcom/yanhua/femv2/utils/FileUtils;->getFileByte(Ljava/io/File;)[B

    move-result-object v0

    .line 502
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iput-object p1, v2, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->md5:[B

    .line 503
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v2, v2, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 504
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v2, v2, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v5}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 505
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    array-length v3, v0

    int-to-long v3, v3

    iput-wide v3, v2, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFileSize:J

    .line 506
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iput-object v1, v2, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileName:[B

    new-array v2, v7, [B

    .line 507
    fill-array-data v2, :array_0

    const/16 v3, 0x3a

    const/16 v4, 0x3f

    .line 509
    invoke-static {v4}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    new-array v5, v7, [B

    .line 510
    fill-array-data v5, :array_1

    new-array v6, v7, [B

    .line 511
    fill-array-data v6, :array_2

    .line 513
    invoke-virtual {v4, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    iget-byte v8, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->businessId:B

    invoke-virtual {v2, v8}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v2

    iget-byte v8, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->processId:B

    invoke-virtual {v2, v8}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v2

    int-to-short v3, v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    array-length v0, v0

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 514
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object p1

    const/16 v0, -0x40

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->send(B[B)V

    goto/16 :goto_0

    .line 517
    :cond_1
    invoke-direct {p0, v0, p1, v1, v2}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->downloadFemBin(Ljava/lang/String;Ljava/lang/String;[BLjava/io/File;)V

    goto/16 :goto_0

    .line 457
    :pswitch_1
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    if-nez v0, :cond_2

    .line 458
    new-instance v0, Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-direct {v0}, Lcom/yanhua/femv2/device/business/DeviceFileReader;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    :cond_2
    new-array v0, v4, [B

    .line 461
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 462
    new-instance v4, Ljava/lang/String;

    invoke-static {v3}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v3

    invoke-direct {v4, v0, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 463
    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iput-object v0, v3, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileName:Ljava/lang/String;

    new-array v0, v7, [Ljava/lang/String;

    .line 464
    invoke-static {v1}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v5

    invoke-static {}, Lcom/yanhua/femv2/utils/VeDate;->getToday()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v6

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 465
    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->makeDirs(Ljava/lang/String;)Z

    .line 466
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iput-object v0, v1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFilePath:Ljava/lang/String;

    .line 467
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, v0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileSize:I

    .line 468
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    new-array v1, v2, [B

    iput-object v1, v0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->md5:[B

    .line 469
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->md5:[B

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 470
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    iput-short v1, v0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mEncryptType:S

    .line 471
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p1

    iput-short p1, v0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileType:S

    .line 473
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->prepare()Z

    .line 474
    iget-byte p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->businessId:B

    iget-byte v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->processId:B

    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->rspFor7109(BB)V

    goto/16 :goto_0

    :pswitch_2
    new-array v0, v4, [B

    .line 437
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 438
    new-instance v4, Ljava/lang/String;

    invoke-static {v3}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v3

    invoke-direct {v4, v0, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 439
    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v4

    iput v4, v3, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileSize:I

    .line 440
    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    new-array v2, v2, [B

    iput-object v2, v3, Lcom/yanhua/femv2/device/business/DeviceFileReader;->md5:[B

    .line 441
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v2, v2, Lcom/yanhua/femv2/device/business/DeviceFileReader;->md5:[B

    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 442
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v3

    iput-short v3, v2, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mEncryptType:S

    .line 443
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p1

    iput-short p1, v2, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileType:S

    .line 444
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iput-object v0, p1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileName:Ljava/lang/String;

    .line 445
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-static {v1}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFilePath:Ljava/lang/String;

    .line 446
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/yanhua/femv2/device/business/FlowHexBuiness$2;

    invoke-direct {v1, p0, v0}, Lcom/yanhua/femv2/device/business/FlowHexBuiness$2;-><init>(Lcom/yanhua/femv2/device/business/FlowHexBuiness;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto/16 :goto_0

    .line 427
    :pswitch_3
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->isDevApplyData:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    goto/16 :goto_0

    .line 405
    :pswitch_4
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    .line 406
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    .line 407
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    .line 408
    new-array v3, v2, [B

    .line 409
    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    add-int p1, v1, v2

    mul-int/lit8 v4, p1, 0x64

    .line 410
    div-int/2addr v4, v0

    .line 411
    iget-object v7, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    iget-object v8, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mContext:Landroid/content/Context;

    const v9, 0x7f1001ce

    new-array v6, v6, [Ljava/lang/Object;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v6, v5

    invoke-virtual {v8, v9, v6}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x0

    const/16 v8, 0x3ea

    invoke-interface {v7, v8, v4, v6}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    .line 412
    iget-object v4, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {v4, v1, v3, v5, v2}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->write(I[BII)Z

    if-ge p1, v0, :cond_3

    .line 415
    iget-byte p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->businessId:B

    iget-byte v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->processId:B

    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->rspFor7109(BB)V

    goto :goto_0

    .line 418
    :cond_3
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mContext:Landroid/content/Context;

    const v1, 0x7f10017e

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v8, v0, v6}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    .line 419
    iget-byte p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->businessId:B

    iget-byte v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->processId:B

    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->rspFor7109(BB)V

    goto :goto_0

    .line 393
    :pswitch_5
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->isDevApplyData:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 394
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->start()V

    .line 395
    iget-byte p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->businessId:B

    iget-byte v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->processId:B

    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->sendData2Dev(BB)V

    goto :goto_0

    :pswitch_6
    const/16 p1, 0x3ef

    .line 523
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mContext:Landroid/content/Context;

    const v1, 0x7f100161

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {p0, p1, v0, v1}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_0
    :pswitch_7
    return-void

    nop

    :pswitch_data_0
    .packed-switch -0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_7
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch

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

.method private commandHandler_71096006(Ljava/nio/ByteBuffer;I)V
    .locals 7

    .line 529
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->closeProcessTipDialog()V

    .line 530
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_0

    mul-int/lit8 v2, v0, 0x4

    .line 532
    invoke-static {v2}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_0

    .line 534
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v4

    invoke-virtual {v2, v4}, Lbuffer/IoBuffer;->putInt(I)Lbuffer/IoBuffer;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 539
    :cond_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    .line 540
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v3

    const/4 v4, 0x4

    const/4 v5, 0x1

    if-ne v2, v5, :cond_2

    if-lez v3, :cond_1

    mul-int/lit8 v2, v0, 0x4

    .line 543
    invoke-static {v2}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v2

    :goto_1
    if-ge v1, v3, :cond_1

    .line 545
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v6

    invoke-virtual {v2, v6}, Lbuffer/IoBuffer;->putInt(I)Lbuffer/IoBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    sub-int/2addr p2, v5

    mul-int/lit8 v0, v0, 0x4

    sub-int/2addr p2, v0

    sub-int/2addr p2, v5

    sub-int/2addr p2, v5

    sub-int/2addr p2, v0

    if-lez p2, :cond_4

    .line 550
    new-array p2, p2, [B

    .line 551
    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    goto :goto_2

    :cond_2
    const/4 v1, 0x2

    if-ne v2, v1, :cond_3

    new-array v1, v4, [B

    new-array v2, v4, [B

    .line 557
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 558
    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    sub-int/2addr p2, v5

    mul-int/lit8 v0, v0, 0x4

    sub-int/2addr p2, v0

    sub-int/2addr p2, v5

    sub-int/2addr p2, v5

    add-int/lit8 p2, p2, -0x8

    if-lez p2, :cond_4

    .line 561
    new-array p2, p2, [B

    .line 562
    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    goto :goto_2

    :cond_3
    const/4 v1, 0x3

    if-ne v2, v1, :cond_4

    new-array v1, v4, [B

    .line 566
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    sub-int/2addr p2, v5

    mul-int/lit8 v0, v0, 0x4

    sub-int/2addr p2, v0

    sub-int/2addr p2, v5

    sub-int/2addr p2, v5

    sub-int/2addr p2, v4

    if-lez p2, :cond_4

    .line 569
    new-array p2, p2, [B

    .line 570
    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    :cond_4
    :goto_2
    return-void
.end method

.method private commandHandler_71096007(Ljava/nio/ByteBuffer;I)V
    .locals 10

    .line 576
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->closeProcessTipDialog()V

    const/4 v0, 0x4

    new-array v1, v0, [B

    .line 578
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 579
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    const/4 v3, 0x0

    if-lez v2, :cond_0

    .line 581
    invoke-static {v1, v3}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([BZ)Ljava/lang/String;

    .line 582
    new-array v1, v2, [Ljava/lang/String;

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_0

    new-array v5, v0, [B

    .line 585
    invoke-virtual {p1, v5}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 586
    invoke-static {v5, v3}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([BZ)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v1, v4

    .line 587
    iget-object v5, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mHexPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-virtual {v5}, Lcom/yanhua/femv2/presenter/HexPresenter;->getTipModeMap()Ljava/util/Map;

    move-result-object v5

    .line 588
    aget-object v6, v1, v4

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/yanhua/femv2/device/mode/TipMode;

    invoke-virtual {v5}, Lcom/yanhua/femv2/device/mode/TipMode;->getName()Ljava/lang/String;

    move-result-object v5

    .line 589
    sget-object v6, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v6, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 593
    :cond_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    .line 594
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    .line 595
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v5

    const/4 v6, 0x1

    if-ne v1, v6, :cond_2

    if-lez v4, :cond_1

    mul-int/lit8 v1, v4, 0x4

    .line 599
    invoke-static {v1}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v1

    .line 600
    invoke-static {v4}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v5

    :goto_1
    if-ge v3, v4, :cond_1

    .line 602
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v7

    invoke-virtual {v1, v7}, Lbuffer/IoBuffer;->putInt(I)Lbuffer/IoBuffer;

    .line 603
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v7

    invoke-virtual {v5, v7}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    sub-int/2addr p2, v0

    sub-int/2addr p2, v6

    mul-int/lit8 v2, v2, 0x4

    sub-int/2addr p2, v2

    sub-int/2addr p2, v6

    sub-int/2addr p2, v6

    sub-int/2addr p2, v6

    mul-int/lit8 v4, v4, 0x5

    sub-int/2addr p2, v4

    if-lez p2, :cond_7

    .line 609
    new-array p2, p2, [B

    .line 610
    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    goto/16 :goto_4

    :cond_2
    const/4 v7, 0x2

    if-ne v1, v7, :cond_3

    sub-int/2addr p2, v0

    sub-int/2addr p2, v6

    mul-int/lit8 v2, v2, 0x4

    sub-int/2addr p2, v2

    sub-int/2addr p2, v6

    sub-int/2addr p2, v6

    sub-int/2addr p2, v6

    add-int/lit8 p2, p2, -0x8

    if-lez p2, :cond_7

    .line 619
    new-array p2, p2, [B

    .line 620
    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    goto :goto_4

    :cond_3
    const/4 v7, 0x3

    if-ne v1, v7, :cond_4

    new-array v1, v0, [B

    .line 626
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    sub-int/2addr p2, v0

    sub-int/2addr p2, v6

    mul-int/lit8 v2, v2, 0x4

    sub-int/2addr p2, v2

    sub-int/2addr p2, v6

    sub-int/2addr p2, v6

    sub-int/2addr p2, v6

    sub-int/2addr p2, v0

    if-lez p2, :cond_7

    .line 630
    new-array p2, p2, [B

    .line 631
    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    goto :goto_4

    :cond_4
    if-ne v1, v0, :cond_7

    if-lez v4, :cond_5

    mul-int/lit8 v1, v4, 0x4

    .line 636
    invoke-static {v1}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v1

    .line 637
    invoke-static {v4}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v7

    const/4 v8, 0x0

    :goto_2
    if-ge v8, v4, :cond_5

    .line 639
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v9

    invoke-virtual {v1, v9}, Lbuffer/IoBuffer;->putInt(I)Lbuffer/IoBuffer;

    .line 640
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v9

    invoke-virtual {v7, v9}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_5
    if-lez v5, :cond_6

    mul-int/lit8 v1, v5, 0x4

    .line 645
    invoke-static {v1}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v1

    :goto_3
    if-ge v3, v5, :cond_6

    .line 647
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v7

    invoke-virtual {v1, v7}, Lbuffer/IoBuffer;->putInt(I)Lbuffer/IoBuffer;

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_6
    sub-int/2addr p2, v0

    sub-int/2addr p2, v6

    mul-int/lit8 v2, v2, 0x4

    sub-int/2addr p2, v2

    sub-int/2addr p2, v6

    sub-int/2addr p2, v6

    sub-int/2addr p2, v6

    mul-int/lit8 v4, v4, 0x5

    sub-int/2addr p2, v4

    mul-int/lit8 v5, v5, 0x4

    sub-int/2addr p2, v5

    if-lez p2, :cond_7

    .line 653
    new-array p2, p2, [B

    .line 654
    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    :cond_7
    :goto_4
    return-void
.end method

.method private commandHandler_71096009(Ljava/nio/ByteBuffer;)V
    .locals 5

    .line 660
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->closeProcessTipDialog()V

    .line 662
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    const/16 v1, 0xff

    and-int/2addr v0, v1

    const/4 v2, 0x4

    const/4 v3, 0x0

    if-nez v0, :cond_1

    new-array v0, v2, [B

    .line 666
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    const/4 p1, 0x0

    .line 667
    invoke-static {v0, p1}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([BZ)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object p1

    .line 668
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mContext:Landroid/content/Context;

    const v1, 0x7f100283

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 669
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mHexPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-virtual {v1}, Lcom/yanhua/femv2/presenter/HexPresenter;->getTipModeMap()Ljava/util/Map;

    move-result-object v1

    .line 670
    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/device/mode/TipMode;

    if-eqz p1, :cond_0

    .line 672
    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/TipMode;->getName()Ljava/lang/String;

    move-result-object v0

    .line 673
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    const/high16 v1, -0x10000000

    invoke-interface {p1, v1, v0, v3}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    const/4 v4, 0x1

    if-ne v0, v4, :cond_2

    new-array v0, v2, [B

    .line 677
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 678
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result p1

    .line 679
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    const v1, -0xfffffff

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1, v3}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    const/4 p1, 0x2

    if-ne v0, p1, :cond_3

    goto :goto_0

    :cond_3
    if-ne v0, v1, :cond_4

    .line 684
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    const v0, -0xffffffc

    invoke-interface {p1, v0, v3, v3}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    :cond_4
    :goto_0
    return-void
.end method

.method private commandHandler_7109600A(Ljava/nio/ByteBuffer;)V
    .locals 3

    const/4 v0, 0x4

    new-array v0, v0, [B

    .line 690
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    const/4 p1, 0x0

    .line 691
    invoke-static {v0, p1}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([BZ)Ljava/lang/String;

    move-result-object p1

    .line 692
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mHexPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-virtual {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->getTipModeMap()Ljava/util/Map;

    move-result-object v0

    .line 693
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/device/mode/TipMode;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/TipMode;->getName()Ljava/lang/String;

    move-result-object p1

    .line 694
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    const/16 v1, 0x3e9

    const/4 v2, 0x0

    invoke-interface {v0, v1, p1, v2}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method private commandHandler_7109600B(Ljava/nio/ByteBuffer;)V
    .locals 7

    .line 698
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_1

    .line 791
    :pswitch_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const/4 v1, 0x1

    :goto_0
    const/16 v4, 0x9

    if-ge v1, v4, :cond_1

    .line 793
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    if-ne v4, v2, :cond_0

    .line 795
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    invoke-interface {v0, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 799
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mContext:Landroid/content/Context;

    instance-of p1, p1, Lcom/yanhua/femv2/activity/HexEditorActivity;

    if-eqz p1, :cond_6

    .line 800
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    const v1, -0xffffffd

    invoke-interface {p1, v1, v3, v0}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    goto/16 :goto_1

    .line 764
    :pswitch_1
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    .line 765
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    .line 766
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v4, v1, 0x64

    .line 767
    div-int/2addr v4, v0

    .line 768
    iget-object v5, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    const v6, -0xfffffff

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v5, v6, v4, v3}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    .line 769
    new-array v2, v2, [B

    .line 770
    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 771
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mScrHexBuffer:Lbuffer/IoBuffer;

    invoke-virtual {p1, v2}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    if-ge v1, v0, :cond_2

    .line 774
    iget-byte p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->businessId:B

    iget-byte v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->processId:B

    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->rspFor7109(BB)V

    goto/16 :goto_1

    .line 777
    :cond_2
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    const v0, -0xffffffc

    invoke-interface {p1, v0, v3, v3}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    .line 778
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mScrHexBuffer:Lbuffer/IoBuffer;

    invoke-virtual {p1}, Lbuffer/IoBuffer;->array()[B

    move-result-object p1

    invoke-static {p1}, Lcom/yanhua/femv2/utils/HexParse;->parseFile([B)Ljava/util/List;

    move-result-object p1

    .line 779
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    const v1, -0xffffff9

    invoke-interface {v0, v1, v3, p1}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    .line 780
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mContext:Landroid/content/Context;

    instance-of p1, p1, Lcom/yanhua/femv2/activity/HexEditorActivity;

    if-eqz p1, :cond_6

    .line 783
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->start()V

    goto/16 :goto_1

    .line 750
    :pswitch_2
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p1

    if-lez p1, :cond_6

    .line 752
    invoke-static {p1}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mScrHexBuffer:Lbuffer/IoBuffer;

    .line 753
    iget-byte p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->businessId:B

    iget-byte v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->processId:B

    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->rspFor7109(BB)V

    goto/16 :goto_1

    .line 739
    :pswitch_3
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    const/high16 v0, -0x10000000

    iget-object v4, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mContext:Landroid/content/Context;

    const v5, 0x7f100416

    .line 740
    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 739
    invoke-interface {p1, v0, v4, v3}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    .line 741
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mFillHexBuffer:Lbuffer/IoBuffer;

    if-eqz p1, :cond_6

    .line 742
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->isDevApplayHexData:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 743
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mFillHexBuffer:Lbuffer/IoBuffer;

    invoke-virtual {p1, v1}, Lbuffer/IoBuffer;->position(I)Lbuffer/IoBuffer;

    .line 744
    iget-byte p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->businessId:B

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->sendHexData2Dev(B)V

    goto :goto_1

    .line 702
    :pswitch_4
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->isDevApplayHexData:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 703
    iget-byte p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->businessId:B

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->sendHexData2Dev(B)V

    goto :goto_1

    .line 704
    :cond_3
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->isEraseHexData:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 705
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->isEraseHexData:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 706
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->readHexData()V

    goto :goto_1

    .line 709
    :cond_4
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mHexPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mHexPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/presenter/HexPresenter;->getInBussiness()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 710
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mHexPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/presenter/HexPresenter;->getFlowStub()Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;

    move-result-object p1

    sget-object v0, Lcom/yanhua/femv2/device/business/FlowStep;->FINISH:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->changeFlow(Lcom/yanhua/femv2/device/business/FlowStep;)V

    .line 711
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mHexPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/presenter/HexPresenter;->shutDown()V

    .line 712
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result p1

    if-ne p1, v2, :cond_5

    .line 713
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->start()V

    .line 714
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->resetDevState()V

    .line 717
    :cond_5
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mContext:Landroid/content/Context;

    instance-of p1, p1, Lcom/yanhua/femv2/activity/HexEditorActivity;

    :cond_6
    :goto_1
    :pswitch_5
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_5
        :pswitch_5
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private commandHandler_7109600C(Ljava/nio/ByteBuffer;I)V
    .locals 9

    const/4 v0, 0x4

    new-array v1, v0, [B

    .line 813
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    const/4 v2, 0x0

    .line 814
    invoke-static {v1, v2}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([BZ)Ljava/lang/String;

    move-result-object v1

    .line 815
    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mHexPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-virtual {v3}, Lcom/yanhua/femv2/presenter/HexPresenter;->getTipModeMap()Ljava/util/Map;

    move-result-object v3

    .line 816
    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/device/mode/TipMode;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/TipMode;->getName()Ljava/lang/String;

    .line 817
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    if-lez v1, :cond_0

    .line 821
    new-array v4, v1, [Ljava/lang/String;

    .line 822
    new-array v5, v1, [Ljava/lang/String;

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v1, :cond_0

    new-array v7, v0, [B

    .line 825
    invoke-virtual {p1, v7}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 826
    invoke-static {v7, v2}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([BZ)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v4, v6

    .line 827
    aget-object v7, v4, v6

    invoke-interface {v3, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/yanhua/femv2/device/mode/TipMode;

    invoke-virtual {v7}, Lcom/yanhua/femv2/device/mode/TipMode;->getName()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v5, v6

    .line 828
    aget-object v7, v5, v6

    const-string v8, "Supid"

    invoke-static {v8, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 833
    :cond_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    .line 834
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v5

    const/4 v6, 0x1

    if-ne v4, v6, :cond_1

    sub-int/2addr p2, v0

    sub-int/2addr p2, v6

    mul-int/lit8 v1, v1, 0x4

    sub-int/2addr p2, v1

    sub-int/2addr p2, v6

    sub-int/2addr p2, v6

    if-lez p2, :cond_1

    .line 839
    new-array p2, v5, [Ljava/lang/String;

    const/4 v1, 0x0

    .line 841
    :goto_1
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v4

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v5

    if-ge v4, v5, :cond_1

    new-array v4, v0, [B

    .line 843
    invoke-virtual {p1, v4}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 844
    invoke-static {v4, v2}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([BZ)Ljava/lang/String;

    move-result-object v4

    .line 845
    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/yanhua/femv2/device/mode/TipMode;

    invoke-virtual {v4}, Lcom/yanhua/femv2/device/mode/TipMode;->getName()Ljava/lang/String;

    move-result-object v4

    .line 846
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v5

    .line 847
    new-array v5, v5, [B

    .line 848
    invoke-virtual {p1, v5}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 849
    invoke-static {v5, v2}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([BZ)Ljava/lang/String;

    move-result-object v5

    .line 850
    invoke-static {v5}, Lcom/yanhua/femv2/utils/HexParse;->convertHexToString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v7, ""

    .line 851
    invoke-static {v7, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 852
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, p2, v1

    add-int/2addr v1, v6

    goto :goto_1

    :cond_1
    return-void
.end method

.method private downloadFemBin(Ljava/lang/String;Ljava/lang/String;[BLjava/io/File;)V
    .locals 8

    .line 996
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mHandler:Landroid/os/Handler;

    new-instance v7, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;

    move-object v1, v7

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/yanhua/femv2/device/business/FlowHexBuiness$4;-><init>(Lcom/yanhua/femv2/device/business/FlowHexBuiness;Ljava/lang/String;Ljava/lang/String;[BLjava/io/File;)V

    invoke-virtual {v0, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private sendHex110401()V
    .locals 3

    .line 135
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    invoke-static {}, Lcom/yanhua/femv2/device/cmd/Cmd;->getStartBnCheck()[B

    move-result-object v1

    const/16 v2, -0x40

    invoke-virtual {v0, v2, v1}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->send(B[B)V

    return-void
.end method

.method private sendHex310901()V
    .locals 5

    .line 143
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mHexPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-virtual {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->getCarMode()Lcom/yanhua/femv2/xml/xml/XmlCarMode;

    move-result-object v0

    .line 144
    invoke-virtual {v0}, Lcom/yanhua/femv2/xml/xml/XmlCarMode;->getSerIndex()[B

    move-result-object v1

    .line 145
    invoke-static {v1}, Lcom/yanhua/femv2/utils/Utility;->byte2Short([B)S

    move-result v1

    iput-short v1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mSerIndex:S

    .line 146
    invoke-virtual {v0}, Lcom/yanhua/femv2/xml/xml/XmlCarMode;->getChipIndex()[B

    move-result-object v1

    .line 148
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mHexPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-virtual {v2}, Lcom/yanhua/femv2/presenter/HexPresenter;->getHighVoltage()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v4, v2, :cond_0

    .line 149
    aget-byte v2, v1, v3

    add-int/lit16 v2, v2, 0x80

    int-to-byte v2, v2

    aput-byte v2, v1, v3

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    .line 150
    iget-object v4, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mHexPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-virtual {v4}, Lcom/yanhua/femv2/presenter/HexPresenter;->getHighVoltage()I

    move-result v4

    if-ne v2, v4, :cond_1

    .line 151
    aget-byte v2, v1, v3

    add-int/lit8 v2, v2, 0x40

    int-to-byte v2, v2

    aput-byte v2, v1, v3

    .line 156
    :cond_1
    :goto_0
    invoke-static {v1}, Lcom/yanhua/femv2/utils/Utility;->byte2Short([B)S

    move-result v2

    iput-short v2, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mChipIndex:S

    .line 157
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v2

    const/16 v3, -0x40

    .line 158
    invoke-virtual {v0}, Lcom/yanhua/femv2/xml/xml/XmlCarMode;->getMemorySize()[B

    move-result-object v4

    invoke-virtual {v0}, Lcom/yanhua/femv2/xml/xml/XmlCarMode;->getSerIndex()[B

    move-result-object v0

    .line 157
    invoke-static {v4, v0, v1}, Lcom/yanhua/femv2/device/cmd/Cmd;->getConnect2OBD([B[B[B)[B

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->send(B[B)V

    return-void
.end method

.method private sendHexC09B()V
    .locals 3

    .line 125
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    invoke-static {}, Lcom/yanhua/femv2/device/cmd/Cmd;->getDevInfo()[B

    move-result-object v1

    const/16 v2, -0x40

    invoke-virtual {v0, v2, v1}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->send(B[B)V

    return-void
.end method

.method private sendHexData2Dev(B)V
    .locals 7

    .line 933
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mFillHexBuffer:Lbuffer/IoBuffer;

    if-eqz v0, :cond_2

    .line 935
    invoke-virtual {v0}, Lbuffer/IoBuffer;->position()I

    move-result v0

    .line 937
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mFillHexBuffer:Lbuffer/IoBuffer;

    invoke-virtual {v1}, Lbuffer/IoBuffer;->capacity()I

    move-result v1

    const/4 v2, 0x0

    if-ge v0, v1, :cond_1

    .line 941
    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mFillHexBuffer:Lbuffer/IoBuffer;

    invoke-virtual {v3}, Lbuffer/IoBuffer;->remaining()I

    move-result v3

    const/16 v4, 0xbd3

    if-le v3, v4, :cond_0

    new-array v3, v4, [B

    goto :goto_0

    .line 945
    :cond_0
    new-array v3, v3, [B

    .line 947
    :goto_0
    iget-object v4, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mFillHexBuffer:Lbuffer/IoBuffer;

    invoke-virtual {v4, v3}, Lbuffer/IoBuffer;->get([B)Lbuffer/IoBuffer;

    mul-int/lit8 v4, v0, 0x64

    .line 948
    div-int/2addr v4, v1

    .line 949
    iget-object v5, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    const v6, -0xfffffff

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v5, v6, v4, v2}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    .line 950
    array-length v2, v3

    add-int/lit8 v2, v2, 0xd

    add-int/lit8 v4, v2, 0x6

    .line 951
    invoke-static {v4}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v4

    const/4 v5, 0x2

    new-array v5, v5, [B

    .line 952
    fill-array-data v5, :array_0

    invoke-virtual {v4, v5}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 953
    invoke-virtual {v4, p1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 954
    iget-byte p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->processId:B

    invoke-virtual {v4, p1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    int-to-short p1, v2

    .line 955
    invoke-virtual {v4, p1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    const/4 p1, 0x4

    .line 956
    invoke-virtual {v4, p1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 957
    invoke-virtual {v4, v1}, Lbuffer/IoBuffer;->putInt(I)Lbuffer/IoBuffer;

    .line 958
    invoke-virtual {v4, v0}, Lbuffer/IoBuffer;->putInt(I)Lbuffer/IoBuffer;

    .line 959
    array-length p1, v3

    invoke-virtual {v4, p1}, Lbuffer/IoBuffer;->putInt(I)Lbuffer/IoBuffer;

    .line 960
    invoke-virtual {v4, v3}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 961
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object p1

    const/16 v0, -0x40

    invoke-virtual {v4}, Lbuffer/IoBuffer;->array()[B

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->send(B[B)V

    goto :goto_1

    .line 963
    :cond_1
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "mFillHexBuffer \u6587\u4ef6\u4e0b\u53d1\u5b8c\u6210"

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 965
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    const v0, -0xffffffc

    invoke-interface {p1, v0, v2, v2}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    .line 966
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    const/16 v0, 0x3ea

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mContext:Landroid/content/Context;

    const v3, 0x7f100178

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1, v2}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    .line 967
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->isDevApplayHexData:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 969
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mHexPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    if-eqz p1, :cond_3

    .line 970
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mHexPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/presenter/HexPresenter;->check()V

    goto :goto_1

    .line 974
    :cond_2
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "mFillHexBuffer is null"

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_3
    :goto_1
    return-void

    :array_0
    .array-data 1
        0x31t
        0x9t
    .end array-data
.end method

.method private showErrorDialog(Ljava/lang/String;)V
    .locals 2

    .line 1055
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/yanhua/femv2/device/business/FlowHexBuiness$5;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/device/business/FlowHexBuiness$5;-><init>(Lcom/yanhua/femv2/device/business/FlowHexBuiness;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method public checkPin()V
    .locals 5

    .line 919
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    iget-byte v1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->processId:B

    iget-short v2, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mSerIndex:S

    iget-short v3, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mChipIndex:S

    iget v4, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->cacheSize:I

    .line 920
    invoke-static {v1, v2, v3, v4}, Lcom/yanhua/femv2/device/cmd/Cmd;->getCheckPin(ISSI)[B

    move-result-object v1

    const/16 v2, -0x40

    .line 919
    invoke-virtual {v0, v2, v1}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->send(B[B)V

    return-void
.end method

.method public clickTipBtn(I)V
    .locals 6

    const/4 v0, 0x7

    .line 1089
    invoke-static {v0}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v0

    const/4 v1, 0x6

    new-array v1, v1, [B

    const/4 v2, 0x0

    const/16 v3, 0x31

    aput-byte v3, v1, v2

    const/4 v3, 0x1

    const/16 v4, 0x9

    aput-byte v4, v1, v3

    const/4 v4, 0x2

    const/16 v5, 0x60

    aput-byte v5, v1, v4

    .line 1090
    iget-byte v4, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->processId:B

    const/4 v5, 0x3

    aput-byte v4, v1, v5

    const/4 v4, 0x4

    aput-byte v2, v1, v4

    const/4 v2, 0x5

    aput-byte v3, v1, v2

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    int-to-byte p1, p1

    .line 1091
    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 1092
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object p1

    invoke-virtual {v0}, Lbuffer/IoBuffer;->array()[B

    move-result-object v0

    const/16 v1, -0x40

    invoke-virtual {p1, v1, v0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->send(B[B)V

    return-void
.end method

.method public deviceLost()V
    .locals 0

    .line 81
    invoke-super {p0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->deviceLost()V

    return-void
.end method

.method public deviceRestart()V
    .locals 0

    .line 87
    invoke-super {p0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->deviceRestart()V

    return-void
.end method

.method public eraseHexData()V
    .locals 3

    const/16 v0, 0xf

    .line 902
    invoke-static {v0}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [B

    .line 903
    fill-array-data v1, :array_0

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    const/16 v1, 0x60

    .line 904
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 905
    iget-byte v1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->processId:B

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    const/16 v1, 0x9

    .line 906
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    const/4 v1, 0x3

    .line 907
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 908
    iget-short v1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mSerIndex:S

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    .line 909
    iget-short v1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mChipIndex:S

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    .line 910
    iget v1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->cacheSize:I

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->putInt(I)Lbuffer/IoBuffer;

    .line 911
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v1

    invoke-virtual {v0}, Lbuffer/IoBuffer;->array()[B

    move-result-object v0

    const/16 v2, -0x40

    invoke-virtual {v1, v2, v0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->send(B[B)V

    return-void

    nop

    :array_0
    .array-data 1
        0x31t
        0x9t
    .end array-data
.end method

.method public idle()V
    .locals 1

    .line 1157
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->start()V

    return-void
.end method

.method public readHexData()V
    .locals 3

    const/16 v0, 0xf

    .line 863
    invoke-static {v0}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [B

    .line 864
    fill-array-data v1, :array_0

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    const/16 v1, 0x60

    .line 865
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 866
    iget-byte v1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->processId:B

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    const/16 v1, 0x9

    .line 867
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    const/4 v1, 0x1

    .line 868
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 869
    iget-short v1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mSerIndex:S

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    .line 870
    iget-short v1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mChipIndex:S

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    .line 871
    iget v1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->cacheSize:I

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->putInt(I)Lbuffer/IoBuffer;

    .line 872
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v1

    invoke-virtual {v0}, Lbuffer/IoBuffer;->array()[B

    move-result-object v0

    const/16 v2, -0x40

    invoke-virtual {v1, v2, v0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->send(B[B)V

    return-void

    nop

    :array_0
    .array-data 1
        0x31t
        0x9t
    .end array-data
.end method

.method public resendcountnull(Lcom/yanhua/femv2/acdp2tcp/SendDataObject;)V
    .locals 0

    return-void
.end method

.method public start()V
    .locals 2

    .line 92
    invoke-super {p0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->initialization()V

    .line 93
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mIsStartBusiness:Z

    .line 94
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->startBusiness()V

    return-void
.end method

.method protected startBusiness()V
    .locals 4

    .line 110
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/yanhua/femv2/device/business/FlowHexBuiness$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/device/business/FlowHexBuiness$1;-><init>(Lcom/yanhua/femv2/device/business/FlowHexBuiness;)V

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public stop()V
    .locals 2

    .line 99
    invoke-super {p0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->stop()V

    .line 100
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mIsStartBusiness:Z

    .line 101
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mFunction9Dialog:Landroid/app/Dialog;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->closeDialog(Landroid/app/Dialog;)V

    .line 102
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mProcessTipDialog:Landroid/app/Dialog;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->closeDialog(Landroid/app/Dialog;)V

    return-void
.end method

.method public tcpConnected()V
    .locals 0

    return-void
.end method

.method public tcpDisconnected()V
    .locals 0

    return-void
.end method

.method public tcpError(ILjava/lang/String;)V
    .locals 0

    return-void
.end method

.method public tcpReceive([BI)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 1110
    :cond_0
    invoke-static {p1}, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->parse([B)Lcom/yanhua/femv2/device/pkg/DevicePackage;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    .line 1114
    :cond_1
    iget-object p1, p1, Lcom/yanhua/femv2/device/pkg/DevicePackage;->buffer:[B

    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    if-nez p1, :cond_2

    return-void

    .line 1117
    :cond_2
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p2

    const/16 v0, 0x9b

    if-eq p2, v0, :cond_6

    const/16 v0, 0x1201

    if-eq p2, v0, :cond_5

    const/16 v0, 0x5104

    if-eq p2, v0, :cond_4

    const/16 v0, 0x7109

    if-eq p2, v0, :cond_3

    goto :goto_0

    .line 1135
    :cond_3
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->commandHandler_7109(Ljava/nio/ByteBuffer;)V

    goto :goto_0

    .line 1124
    :cond_4
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->sendHex310901()V

    goto :goto_0

    .line 1132
    :cond_5
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->processQuitOBD_1201([B)V

    goto :goto_0

    .line 1120
    :cond_6
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->sendHex110401()V

    :goto_0
    return-void
.end method

.method public tcpSendOk()V
    .locals 0

    return-void
.end method

.method public tcpTimeout()V
    .locals 0

    return-void
.end method

.method public writeHexData([B)V
    .locals 2

    .line 879
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mFillHexBuffer:Lbuffer/IoBuffer;

    if-eqz v0, :cond_0

    .line 880
    invoke-virtual {v0}, Lbuffer/IoBuffer;->clear()Lbuffer/IoBuffer;

    const/4 v0, 0x0

    .line 881
    iput-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mFillHexBuffer:Lbuffer/IoBuffer;

    .line 883
    :cond_0
    array-length v0, p1

    invoke-static {v0}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mFillHexBuffer:Lbuffer/IoBuffer;

    .line 884
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mFillHexBuffer:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 885
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mFillHexBuffer:Lbuffer/IoBuffer;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lbuffer/IoBuffer;->position(I)Lbuffer/IoBuffer;

    const/16 p1, 0xf

    .line 886
    invoke-static {p1}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object p1

    const/4 v0, 0x2

    new-array v1, v0, [B

    .line 887
    fill-array-data v1, :array_0

    invoke-virtual {p1, v1}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    const/16 v1, 0x60

    .line 888
    invoke-virtual {p1, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 889
    iget-byte v1, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->processId:B

    invoke-virtual {p1, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    const/16 v1, 0x9

    .line 890
    invoke-virtual {p1, v1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    .line 891
    invoke-virtual {p1, v0}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 892
    iget-short v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mSerIndex:S

    invoke-virtual {p1, v0}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    .line 893
    iget-short v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->mChipIndex:S

    invoke-virtual {p1, v0}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    .line 894
    iget v0, p0, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->cacheSize:I

    invoke-virtual {p1, v0}, Lbuffer/IoBuffer;->putInt(I)Lbuffer/IoBuffer;

    .line 895
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    const/16 v1, -0x40

    invoke-virtual {p1}, Lbuffer/IoBuffer;->array()[B

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->send(B[B)V

    return-void

    :array_0
    .array-data 1
        0x31t
        0x9t
    .end array-data
.end method
