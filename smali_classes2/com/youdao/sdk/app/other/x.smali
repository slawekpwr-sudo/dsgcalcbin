.class public final enum Lcom/youdao/sdk/app/other/x;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/youdao/sdk/app/other/x;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/youdao/sdk/app/other/x;

.field public static final enum AD_TIMEOUT:Lcom/youdao/sdk/app/other/x;

.field public static final enum AD_TYPE:Lcom/youdao/sdk/app/other/x;

.field public static final enum CLICKTHROUGH_URL:Lcom/youdao/sdk/app/other/x;

.field public static final enum COST_TYPE:Lcom/youdao/sdk/app/other/x;

.field public static final enum CUSTOM_EVENT_DATA:Lcom/youdao/sdk/app/other/x;

.field public static final enum CUSTOM_EVENT_HTML_DATA:Lcom/youdao/sdk/app/other/x;

.field public static final enum CUSTOM_EVENT_NAME:Lcom/youdao/sdk/app/other/x;

.field public static final enum CUSTOM_SELECTOR:Lcom/youdao/sdk/app/other/x;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final enum DSP_CREATIVE_ID:Lcom/youdao/sdk/app/other/x;

.field public static final enum FAIL_URL:Lcom/youdao/sdk/app/other/x;

.field public static final enum FULL_AD_TYPE:Lcom/youdao/sdk/app/other/x;

.field public static final enum HEIGHT:Lcom/youdao/sdk/app/other/x;

.field public static final enum IMPRESSION_URL:Lcom/youdao/sdk/app/other/x;

.field public static final enum LASTBRANDREQUEST:Lcom/youdao/sdk/app/other/x;

.field public static final enum LOCATION:Lcom/youdao/sdk/app/other/x;

.field public static final enum MAGIC_NO:Lcom/youdao/sdk/app/other/x;

.field public static final enum NATIVE_PARAMS:Lcom/youdao/sdk/app/other/x;

.field public static final enum NETWORK_TYPE:Lcom/youdao/sdk/app/other/x;

.field public static final enum REDIRECT_URL:Lcom/youdao/sdk/app/other/x;

.field public static final enum REFRESH_TIME:Lcom/youdao/sdk/app/other/x;

.field public static final enum SCROLLABLE:Lcom/youdao/sdk/app/other/x;

.field public static final enum USER_AGENT:Lcom/youdao/sdk/app/other/x;

.field public static final enum WARMUP:Lcom/youdao/sdk/app/other/x;

.field public static final enum WIDTH:Lcom/youdao/sdk/app/other/x;

.field public static final enum X_CREATIVE_ID:Lcom/youdao/sdk/app/other/x;


# instance fields
.field private final key:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 16

    .line 36
    new-instance v0, Lcom/youdao/sdk/app/other/x;

    const/4 v1, 0x0

    const-string v2, "AD_TIMEOUT"

    const-string v3, "X-AdTimeout"

    invoke-direct {v0, v2, v1, v3}, Lcom/youdao/sdk/app/other/x;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/other/x;->AD_TIMEOUT:Lcom/youdao/sdk/app/other/x;

    .line 37
    new-instance v0, Lcom/youdao/sdk/app/other/x;

    const/4 v2, 0x1

    const-string v3, "MAGIC_NO"

    invoke-direct {v0, v3, v2, v3}, Lcom/youdao/sdk/app/other/x;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/other/x;->MAGIC_NO:Lcom/youdao/sdk/app/other/x;

    .line 38
    new-instance v0, Lcom/youdao/sdk/app/other/x;

    const/4 v3, 0x2

    const-string v4, "LASTBRANDREQUEST"

    const-string v5, "last-Brand-Request"

    invoke-direct {v0, v4, v3, v5}, Lcom/youdao/sdk/app/other/x;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/other/x;->LASTBRANDREQUEST:Lcom/youdao/sdk/app/other/x;

    .line 39
    new-instance v0, Lcom/youdao/sdk/app/other/x;

    const/4 v4, 0x3

    const-string v5, "AD_TYPE"

    const-string v6, "X-Adtype"

    invoke-direct {v0, v5, v4, v6}, Lcom/youdao/sdk/app/other/x;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/other/x;->AD_TYPE:Lcom/youdao/sdk/app/other/x;

    .line 40
    new-instance v0, Lcom/youdao/sdk/app/other/x;

    const/4 v5, 0x4

    const-string v6, "CLICKTHROUGH_URL"

    const-string v7, "X-Clickthrough"

    invoke-direct {v0, v6, v5, v7}, Lcom/youdao/sdk/app/other/x;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/other/x;->CLICKTHROUGH_URL:Lcom/youdao/sdk/app/other/x;

    .line 41
    new-instance v0, Lcom/youdao/sdk/app/other/x;

    const/4 v6, 0x5

    const-string v7, "COST_TYPE"

    const-string v8, "X-Cost-Type"

    invoke-direct {v0, v7, v6, v8}, Lcom/youdao/sdk/app/other/x;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/other/x;->COST_TYPE:Lcom/youdao/sdk/app/other/x;

    .line 42
    new-instance v0, Lcom/youdao/sdk/app/other/x;

    const/4 v7, 0x6

    const-string v8, "CUSTOM_EVENT_DATA"

    const-string v9, "X-Custom-Event-Class-Data"

    invoke-direct {v0, v8, v7, v9}, Lcom/youdao/sdk/app/other/x;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/other/x;->CUSTOM_EVENT_DATA:Lcom/youdao/sdk/app/other/x;

    .line 43
    new-instance v0, Lcom/youdao/sdk/app/other/x;

    const/4 v8, 0x7

    const-string v9, "CUSTOM_EVENT_NAME"

    const-string v10, "X-Custom-Event-Class-Name"

    invoke-direct {v0, v9, v8, v10}, Lcom/youdao/sdk/app/other/x;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/other/x;->CUSTOM_EVENT_NAME:Lcom/youdao/sdk/app/other/x;

    .line 44
    new-instance v0, Lcom/youdao/sdk/app/other/x;

    const/16 v9, 0x8

    const-string v10, "CUSTOM_EVENT_HTML_DATA"

    const-string v11, "X-Custom-Event-Html-Data"

    invoke-direct {v0, v10, v9, v11}, Lcom/youdao/sdk/app/other/x;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/other/x;->CUSTOM_EVENT_HTML_DATA:Lcom/youdao/sdk/app/other/x;

    .line 45
    new-instance v0, Lcom/youdao/sdk/app/other/x;

    const/16 v10, 0x9

    const-string v11, "DSP_CREATIVE_ID"

    const-string v12, "X-DspCreativeid"

    invoke-direct {v0, v11, v10, v12}, Lcom/youdao/sdk/app/other/x;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/other/x;->DSP_CREATIVE_ID:Lcom/youdao/sdk/app/other/x;

    .line 46
    new-instance v0, Lcom/youdao/sdk/app/other/x;

    const/16 v11, 0xa

    const-string v12, "X_CREATIVE_ID"

    const-string v13, "X-Creativeid"

    invoke-direct {v0, v12, v11, v13}, Lcom/youdao/sdk/app/other/x;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/other/x;->X_CREATIVE_ID:Lcom/youdao/sdk/app/other/x;

    .line 47
    new-instance v0, Lcom/youdao/sdk/app/other/x;

    const/16 v12, 0xb

    const-string v13, "FAIL_URL"

    const-string v14, "X-Failurl"

    invoke-direct {v0, v13, v12, v14}, Lcom/youdao/sdk/app/other/x;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/other/x;->FAIL_URL:Lcom/youdao/sdk/app/other/x;

    .line 48
    new-instance v0, Lcom/youdao/sdk/app/other/x;

    const/16 v13, 0xc

    const-string v14, "FULL_AD_TYPE"

    const-string v15, "X-Fulladtype"

    invoke-direct {v0, v14, v13, v15}, Lcom/youdao/sdk/app/other/x;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/other/x;->FULL_AD_TYPE:Lcom/youdao/sdk/app/other/x;

    .line 49
    new-instance v0, Lcom/youdao/sdk/app/other/x;

    const/16 v14, 0xd

    const-string v15, "HEIGHT"

    const-string v13, "X-Height"

    invoke-direct {v0, v15, v14, v13}, Lcom/youdao/sdk/app/other/x;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/other/x;->HEIGHT:Lcom/youdao/sdk/app/other/x;

    .line 50
    new-instance v0, Lcom/youdao/sdk/app/other/x;

    const-string v13, "IMPRESSION_URL"

    const/16 v15, 0xe

    const-string v14, "X-Imptracker"

    invoke-direct {v0, v13, v15, v14}, Lcom/youdao/sdk/app/other/x;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/other/x;->IMPRESSION_URL:Lcom/youdao/sdk/app/other/x;

    .line 51
    new-instance v0, Lcom/youdao/sdk/app/other/x;

    const-string v13, "REDIRECT_URL"

    const/16 v14, 0xf

    const-string v15, "X-Launchpage"

    invoke-direct {v0, v13, v14, v15}, Lcom/youdao/sdk/app/other/x;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/other/x;->REDIRECT_URL:Lcom/youdao/sdk/app/other/x;

    .line 52
    new-instance v0, Lcom/youdao/sdk/app/other/x;

    const-string v13, "NATIVE_PARAMS"

    const/16 v14, 0x10

    const-string v15, "X-Nativeparams"

    invoke-direct {v0, v13, v14, v15}, Lcom/youdao/sdk/app/other/x;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/other/x;->NATIVE_PARAMS:Lcom/youdao/sdk/app/other/x;

    .line 53
    new-instance v0, Lcom/youdao/sdk/app/other/x;

    const-string v13, "NETWORK_TYPE"

    const/16 v14, 0x11

    const-string v15, "X-Networktype"

    invoke-direct {v0, v13, v14, v15}, Lcom/youdao/sdk/app/other/x;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/other/x;->NETWORK_TYPE:Lcom/youdao/sdk/app/other/x;

    .line 54
    new-instance v0, Lcom/youdao/sdk/app/other/x;

    const-string v13, "REFRESH_TIME"

    const/16 v14, 0x12

    const-string v15, "X-Refreshtime"

    invoke-direct {v0, v13, v14, v15}, Lcom/youdao/sdk/app/other/x;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/other/x;->REFRESH_TIME:Lcom/youdao/sdk/app/other/x;

    .line 55
    new-instance v0, Lcom/youdao/sdk/app/other/x;

    const-string v13, "SCROLLABLE"

    const/16 v14, 0x13

    const-string v15, "X-Scrollable"

    invoke-direct {v0, v13, v14, v15}, Lcom/youdao/sdk/app/other/x;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/other/x;->SCROLLABLE:Lcom/youdao/sdk/app/other/x;

    .line 56
    new-instance v0, Lcom/youdao/sdk/app/other/x;

    const-string v13, "WARMUP"

    const/16 v14, 0x14

    const-string v15, "X-Warmup"

    invoke-direct {v0, v13, v14, v15}, Lcom/youdao/sdk/app/other/x;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/other/x;->WARMUP:Lcom/youdao/sdk/app/other/x;

    .line 57
    new-instance v0, Lcom/youdao/sdk/app/other/x;

    const-string v13, "WIDTH"

    const/16 v14, 0x15

    const-string v15, "X-Width"

    invoke-direct {v0, v13, v14, v15}, Lcom/youdao/sdk/app/other/x;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/other/x;->WIDTH:Lcom/youdao/sdk/app/other/x;

    .line 59
    new-instance v0, Lcom/youdao/sdk/app/other/x;

    const-string v13, "LOCATION"

    const/16 v14, 0x16

    const-string v15, "Location"

    invoke-direct {v0, v13, v14, v15}, Lcom/youdao/sdk/app/other/x;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/other/x;->LOCATION:Lcom/youdao/sdk/app/other/x;

    .line 60
    new-instance v0, Lcom/youdao/sdk/app/other/x;

    const-string v13, "USER_AGENT"

    const/16 v14, 0x17

    const-string v15, "User-Agent"

    invoke-direct {v0, v13, v14, v15}, Lcom/youdao/sdk/app/other/x;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/other/x;->USER_AGENT:Lcom/youdao/sdk/app/other/x;

    .line 62
    new-instance v0, Lcom/youdao/sdk/app/other/x;

    const-string v13, "CUSTOM_SELECTOR"

    const/16 v14, 0x18

    const-string v15, "X-Customselector"

    invoke-direct {v0, v13, v14, v15}, Lcom/youdao/sdk/app/other/x;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/other/x;->CUSTOM_SELECTOR:Lcom/youdao/sdk/app/other/x;

    const/16 v0, 0x19

    new-array v0, v0, [Lcom/youdao/sdk/app/other/x;

    .line 35
    sget-object v13, Lcom/youdao/sdk/app/other/x;->AD_TIMEOUT:Lcom/youdao/sdk/app/other/x;

    aput-object v13, v0, v1

    sget-object v1, Lcom/youdao/sdk/app/other/x;->MAGIC_NO:Lcom/youdao/sdk/app/other/x;

    aput-object v1, v0, v2

    sget-object v1, Lcom/youdao/sdk/app/other/x;->LASTBRANDREQUEST:Lcom/youdao/sdk/app/other/x;

    aput-object v1, v0, v3

    sget-object v1, Lcom/youdao/sdk/app/other/x;->AD_TYPE:Lcom/youdao/sdk/app/other/x;

    aput-object v1, v0, v4

    sget-object v1, Lcom/youdao/sdk/app/other/x;->CLICKTHROUGH_URL:Lcom/youdao/sdk/app/other/x;

    aput-object v1, v0, v5

    sget-object v1, Lcom/youdao/sdk/app/other/x;->COST_TYPE:Lcom/youdao/sdk/app/other/x;

    aput-object v1, v0, v6

    sget-object v1, Lcom/youdao/sdk/app/other/x;->CUSTOM_EVENT_DATA:Lcom/youdao/sdk/app/other/x;

    aput-object v1, v0, v7

    sget-object v1, Lcom/youdao/sdk/app/other/x;->CUSTOM_EVENT_NAME:Lcom/youdao/sdk/app/other/x;

    aput-object v1, v0, v8

    sget-object v1, Lcom/youdao/sdk/app/other/x;->CUSTOM_EVENT_HTML_DATA:Lcom/youdao/sdk/app/other/x;

    aput-object v1, v0, v9

    sget-object v1, Lcom/youdao/sdk/app/other/x;->DSP_CREATIVE_ID:Lcom/youdao/sdk/app/other/x;

    aput-object v1, v0, v10

    sget-object v1, Lcom/youdao/sdk/app/other/x;->X_CREATIVE_ID:Lcom/youdao/sdk/app/other/x;

    aput-object v1, v0, v11

    sget-object v1, Lcom/youdao/sdk/app/other/x;->FAIL_URL:Lcom/youdao/sdk/app/other/x;

    aput-object v1, v0, v12

    sget-object v1, Lcom/youdao/sdk/app/other/x;->FULL_AD_TYPE:Lcom/youdao/sdk/app/other/x;

    const/16 v2, 0xc

    aput-object v1, v0, v2

    sget-object v1, Lcom/youdao/sdk/app/other/x;->HEIGHT:Lcom/youdao/sdk/app/other/x;

    const/16 v2, 0xd

    aput-object v1, v0, v2

    sget-object v1, Lcom/youdao/sdk/app/other/x;->IMPRESSION_URL:Lcom/youdao/sdk/app/other/x;

    const/16 v2, 0xe

    aput-object v1, v0, v2

    sget-object v1, Lcom/youdao/sdk/app/other/x;->REDIRECT_URL:Lcom/youdao/sdk/app/other/x;

    const/16 v2, 0xf

    aput-object v1, v0, v2

    sget-object v1, Lcom/youdao/sdk/app/other/x;->NATIVE_PARAMS:Lcom/youdao/sdk/app/other/x;

    const/16 v2, 0x10

    aput-object v1, v0, v2

    sget-object v1, Lcom/youdao/sdk/app/other/x;->NETWORK_TYPE:Lcom/youdao/sdk/app/other/x;

    const/16 v2, 0x11

    aput-object v1, v0, v2

    sget-object v1, Lcom/youdao/sdk/app/other/x;->REFRESH_TIME:Lcom/youdao/sdk/app/other/x;

    const/16 v2, 0x12

    aput-object v1, v0, v2

    sget-object v1, Lcom/youdao/sdk/app/other/x;->SCROLLABLE:Lcom/youdao/sdk/app/other/x;

    const/16 v2, 0x13

    aput-object v1, v0, v2

    sget-object v1, Lcom/youdao/sdk/app/other/x;->WARMUP:Lcom/youdao/sdk/app/other/x;

    const/16 v2, 0x14

    aput-object v1, v0, v2

    sget-object v1, Lcom/youdao/sdk/app/other/x;->WIDTH:Lcom/youdao/sdk/app/other/x;

    const/16 v2, 0x15

    aput-object v1, v0, v2

    sget-object v1, Lcom/youdao/sdk/app/other/x;->LOCATION:Lcom/youdao/sdk/app/other/x;

    const/16 v2, 0x16

    aput-object v1, v0, v2

    sget-object v1, Lcom/youdao/sdk/app/other/x;->USER_AGENT:Lcom/youdao/sdk/app/other/x;

    const/16 v2, 0x17

    aput-object v1, v0, v2

    sget-object v1, Lcom/youdao/sdk/app/other/x;->CUSTOM_SELECTOR:Lcom/youdao/sdk/app/other/x;

    const/16 v2, 0x18

    aput-object v1, v0, v2

    sput-object v0, Lcom/youdao/sdk/app/other/x;->$VALUES:[Lcom/youdao/sdk/app/other/x;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 65
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 66
    iput-object p3, p0, Lcom/youdao/sdk/app/other/x;->key:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/youdao/sdk/app/other/x;
    .locals 1

    .line 35
    const-class v0, Lcom/youdao/sdk/app/other/x;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/youdao/sdk/app/other/x;

    return-object p0
.end method

.method public static values()[Lcom/youdao/sdk/app/other/x;
    .locals 1

    .line 35
    sget-object v0, Lcom/youdao/sdk/app/other/x;->$VALUES:[Lcom/youdao/sdk/app/other/x;

    invoke-virtual {v0}, [Lcom/youdao/sdk/app/other/x;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/youdao/sdk/app/other/x;

    return-object v0
.end method


# virtual methods
.method public getKey()Ljava/lang/String;
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/youdao/sdk/app/other/x;->key:Ljava/lang/String;

    return-object v0
.end method
