.class public Lcom/yanhua/femv2/device/business/Business$CommunicationCode;
.super Ljava/lang/Object;
.source "Business.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/device/business/Business;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CommunicationCode"
.end annotation


# static fields
.field private static CUSTOM_CODE:I = 0x0

.field public static final E_7F:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

.field public static final E_FAIL_TO_CONNECT9002:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

.field public static final E_FAIL_TO_CONNECT9002_CODE:I = 0x2718

.field public static final E_FAIL_TO_CONNECT9003:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

.field public static final E_FAIL_TO_CONNECT9003_CODE:I = 0x2719

.field public static final E_FILE_DOWNLOADING:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

.field public static final E_FILE_TRANSLATING:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

.field public static final E_FIX_FIXED_DEDUCT_POINT_REQ:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

.field public static final E_FIX_FIXED_DEDUCT_POINT_REQ_CODE:I = 0x2723

.field public static final E_FIX_QUERY_DEDUCT_POINT_REQ:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

.field public static final E_FIX_QUERY_DEDUCT_POINT_REQ_CODE:I = 0x2722

.field public static final E_GET_DEV_INFO:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

.field public static final E_GET_DEV_INFO_CODE:I = 0x271e

.field public static final E_INVALID_COMMAND:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

.field public static final E_INVALID_PARAMETER:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

.field public static final E_INVALID_PARAMETER_CODE:I = 0x2710

.field public static final E_NOT_ENOUGH_LENGTH:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

.field public static final E_NO_FILE_TRANSLATING:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

.field public static final E_POST_AES_RSP:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

.field public static final E_POST_AES_RSP_CODE:I = 0x271a

.field public static final E_POST_DEDUCT_POINT_CODE:I = 0x271b

.field public static final E_POST_DEDUCT_POINT_RSP:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

.field public static final E_POST_DOWNLOAD_FILE_CODE:I = 0x271d

.field public static final E_POST_DOWNLOAD_FILE_RSP:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

.field public static final E_POST_RSA_RSP:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

.field public static final E_POST_RSA_RSP_CODE:I = 0x2717

.field public static final E_POST_START_FUNCTION:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

.field public static final E_POST_START_FUNCTION_CODE:I = 0x271c

.field public static final E_QUERY_AES_REQ:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

.field public static final E_QUERY_AES_REQ_CODE:I = 0x2721

.field public static final E_QUERY_DEVICE_ID:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

.field public static final E_QUERY_DEVICE_ID_CODE:I = 0x271f

.field public static final E_QUERY_RSA_REQ:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

.field public static final E_QUERY_RSA_REQ_CODE:I = 0x2720


# instance fields
.field private mCode:I

.field private mDescription:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/16 v0, 0x2710

    const-string v1, "Invalid parameter."

    .line 27
    invoke-static {v0, v1}, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->make(ILjava/lang/String;)Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->E_INVALID_PARAMETER:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    const/16 v0, 0x2711

    const-string v1, "communication exception."

    .line 28
    invoke-static {v0, v1}, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->make(ILjava/lang/String;)Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->E_7F:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    const/16 v0, 0x2712

    const-string v1, "package not enough."

    .line 29
    invoke-static {v0, v1}, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->make(ILjava/lang/String;)Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->E_NOT_ENOUGH_LENGTH:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    const/16 v0, 0x2713

    const-string v1, "invalid command from device."

    .line 30
    invoke-static {v0, v1}, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->make(ILjava/lang/String;)Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->E_INVALID_COMMAND:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    const/16 v0, 0x2714

    const-string v1, "file is translating."

    .line 31
    invoke-static {v0, v1}, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->make(ILjava/lang/String;)Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->E_FILE_TRANSLATING:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    const/16 v0, 0x2715

    const-string v1, "file is downloading."

    .line 32
    invoke-static {v0, v1}, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->make(ILjava/lang/String;)Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->E_FILE_DOWNLOADING:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    const/16 v0, 0x2716

    const-string v1, "no file is translating."

    .line 33
    invoke-static {v0, v1}, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->make(ILjava/lang/String;)Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->E_NO_FILE_TRANSLATING:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    .line 34
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    const v1, 0x7f10019c

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/common/AppContext;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x271e

    invoke-static {v1, v0}, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->make(ILjava/lang/String;)Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->E_GET_DEV_INFO:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    .line 35
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    const v1, 0x7f10019d

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/common/AppContext;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x271f

    invoke-static {v1, v0}, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->make(ILjava/lang/String;)Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->E_QUERY_DEVICE_ID:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    .line 36
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    const v1, 0x7f10019f

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/common/AppContext;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x2720

    invoke-static {v1, v0}, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->make(ILjava/lang/String;)Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->E_QUERY_RSA_REQ:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    .line 37
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    const v1, 0x7f10019b

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/common/AppContext;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x2721

    invoke-static {v1, v0}, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->make(ILjava/lang/String;)Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->E_QUERY_AES_REQ:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    .line 38
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    const v1, 0x7f10019e

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/common/AppContext;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x2722

    invoke-static {v1, v0}, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->make(ILjava/lang/String;)Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->E_FIX_QUERY_DEDUCT_POINT_REQ:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    .line 39
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    const v1, 0x7f1003da

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/common/AppContext;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x2723

    invoke-static {v1, v0}, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->make(ILjava/lang/String;)Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->E_FIX_FIXED_DEDUCT_POINT_REQ:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    .line 40
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    const v1, 0x7f100220

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/common/AppContext;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x2717

    invoke-static {v2, v0}, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->make(ILjava/lang/String;)Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->E_POST_RSA_RSP:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    .line 41
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    const v2, 0x7f1005ca

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/common/AppContext;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x2718

    invoke-static {v2, v0}, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->make(ILjava/lang/String;)Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->E_FAIL_TO_CONNECT9002:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    const/16 v0, 0x2719

    const-string v2, " \u91cd\u8fde\u8bbe\u5907\u5931\u8d25"

    .line 42
    invoke-static {v0, v2}, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->make(ILjava/lang/String;)Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->E_FAIL_TO_CONNECT9003:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    .line 43
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/common/AppContext;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x271a

    invoke-static {v1, v0}, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->make(ILjava/lang/String;)Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->E_POST_AES_RSP:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    .line 44
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    const v1, 0x7f100278

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/common/AppContext;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x271b

    invoke-static {v1, v0}, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->make(ILjava/lang/String;)Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->E_POST_DEDUCT_POINT_RSP:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    .line 45
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    const v1, 0x7f1005c7

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/common/AppContext;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x271c

    invoke-static {v1, v0}, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->make(ILjava/lang/String;)Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->E_POST_START_FUNCTION:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    .line 46
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    const v1, 0x7f10016c

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/common/AppContext;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x271d

    invoke-static {v1, v0}, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->make(ILjava/lang/String;)Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->E_POST_DOWNLOAD_FILE_RSP:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    const/high16 v0, -0x1000000

    .line 72
    sput v0, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->CUSTOM_CODE:I

    return-void
.end method

.method private constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    iput p1, p0, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->mCode:I

    .line 54
    iput-object p2, p0, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->mDescription:Ljava/lang/String;

    return-void
.end method

.method private static make(ILjava/lang/String;)Lcom/yanhua/femv2/device/business/Business$CommunicationCode;
    .locals 1

    .line 58
    new-instance v0, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    invoke-direct {v0, p0, p1}, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;-><init>(ILjava/lang/String;)V

    return-object v0
.end method

.method public static make(Ljava/lang/String;)Lcom/yanhua/femv2/device/business/Business$CommunicationCode;
    .locals 3

    .line 49
    new-instance v0, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    sget v1, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->CUSTOM_CODE:I

    add-int/lit8 v2, v1, 0x1

    sput v2, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->CUSTOM_CODE:I

    invoke-direct {v0, v1, p0}, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;-><init>(ILjava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public getCode()I
    .locals 1

    .line 62
    iget v0, p0, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->mCode:I

    return v0
.end method

.method public getDescription()Ljava/lang/String;
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->mDescription:Ljava/lang/String;

    return-object v0
.end method
