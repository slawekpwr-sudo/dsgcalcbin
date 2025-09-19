.class public Lcom/youdao/sdk/app/other/v;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field protected static a:Lcom/youdao/sdk/app/other/v;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 40
    new-instance v0, Lcom/youdao/sdk/app/other/v;

    invoke-direct {v0}, Lcom/youdao/sdk/app/other/v;-><init>()V

    sput-object v0, Lcom/youdao/sdk/app/other/v;->a:Lcom/youdao/sdk/app/other/v;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()Ljava/util/TimeZone;
    .locals 1

    .line 48
    sget-object v0, Lcom/youdao/sdk/app/other/v;->a:Lcom/youdao/sdk/app/other/v;

    invoke-virtual {v0}, Lcom/youdao/sdk/app/other/v;->d()Ljava/util/TimeZone;

    move-result-object v0

    return-object v0
.end method

.method public static b()Ljava/util/Date;
    .locals 1

    .line 52
    sget-object v0, Lcom/youdao/sdk/app/other/v;->a:Lcom/youdao/sdk/app/other/v;

    invoke-virtual {v0}, Lcom/youdao/sdk/app/other/v;->e()Ljava/util/Date;

    move-result-object v0

    return-object v0
.end method

.method public static c()Ljava/lang/String;
    .locals 2

    .line 58
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "Z"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 59
    invoke-static {}, Lcom/youdao/sdk/app/other/v;->a()Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 60
    invoke-static {}, Lcom/youdao/sdk/app/other/v;->b()Ljava/util/Date;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public d()Ljava/util/TimeZone;
    .locals 1

    .line 64
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v0

    return-object v0
.end method

.method public e()Ljava/util/Date;
    .locals 1

    .line 68
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    return-object v0
.end method
