.class public final enum Lcom/youdao/sdk/chdict/other/i;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/youdao/sdk/chdict/other/i$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/youdao/sdk/chdict/other/i;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/youdao/sdk/chdict/other/i;

.field public static final enum hh:Lcom/youdao/sdk/chdict/other/i;


# instance fields
.field public compressedSize:J

.field public db:Landroid/database/sqlite/SQLiteDatabase;

.field public dbFile:Ljava/io/File;

.field public decrypteHandler:Lcom/youdao/sdk/chdict/other/i$a;

.field public isAvailable:Z

.field public isOutDate:Z

.field public logMsg:Ljava/lang/String;

.field public name:Ljava/lang/String;

.field public recMsg:Ljava/lang/String;

.field public unCompressedSize:J

.field public url:Ljava/lang/String;

.field public ver:I


# direct methods
.method static constructor <clinit>()V
    .locals 14

    .line 12
    new-instance v13, Lcom/youdao/sdk/chdict/other/i;

    sget-object v11, Lcom/youdao/sdk/chdict/other/i$a;->b:Lcom/youdao/sdk/chdict/other/i$a;

    const-string v1, "hh"

    const/4 v2, 0x0

    const-string v3, "\u73b0\u4ee3\u6c49\u8bed\u5927\u8bcd\u5178"

    const/4 v4, 0x3

    const-string v5, "http://codown.youdao.com/k12dict/offlineDict/hh/3"

    const-string v6, "\u6536\u5f55 113845 \u4e2a\u8bcd\u6761"

    const-wide/32 v7, 0x1095503

    const-wide/32 v9, 0x368f000

    const-string v12, "have_xdhydcd"

    move-object v0, v13

    invoke-direct/range {v0 .. v12}, Lcom/youdao/sdk/chdict/other/i;-><init>(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;JJLcom/youdao/sdk/chdict/other/i$a;Ljava/lang/String;)V

    sput-object v13, Lcom/youdao/sdk/chdict/other/i;->hh:Lcom/youdao/sdk/chdict/other/i;

    const/4 v0, 0x1

    new-array v0, v0, [Lcom/youdao/sdk/chdict/other/i;

    .line 7
    sget-object v1, Lcom/youdao/sdk/chdict/other/i;->hh:Lcom/youdao/sdk/chdict/other/i;

    aput-object v1, v0, v2

    sput-object v0, Lcom/youdao/sdk/chdict/other/i;->$VALUES:[Lcom/youdao/sdk/chdict/other/i;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;JJLcom/youdao/sdk/chdict/other/i$a;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "JJ",
            "Lcom/youdao/sdk/chdict/other/i$a;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 101
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 102
    iput-object p3, p0, Lcom/youdao/sdk/chdict/other/i;->name:Ljava/lang/String;

    .line 103
    iput p4, p0, Lcom/youdao/sdk/chdict/other/i;->ver:I

    .line 104
    iput-object p5, p0, Lcom/youdao/sdk/chdict/other/i;->url:Ljava/lang/String;

    .line 105
    iput-object p6, p0, Lcom/youdao/sdk/chdict/other/i;->recMsg:Ljava/lang/String;

    .line 106
    iput-wide p7, p0, Lcom/youdao/sdk/chdict/other/i;->compressedSize:J

    .line 107
    iput-wide p9, p0, Lcom/youdao/sdk/chdict/other/i;->unCompressedSize:J

    .line 108
    iput-object p11, p0, Lcom/youdao/sdk/chdict/other/i;->decrypteHandler:Lcom/youdao/sdk/chdict/other/i$a;

    .line 109
    iput-object p12, p0, Lcom/youdao/sdk/chdict/other/i;->logMsg:Ljava/lang/String;

    return-void
.end method

.method public static get(Ljava/lang/String;)Lcom/youdao/sdk/chdict/other/i;
    .locals 0

    .line 114
    :try_start_0
    invoke-static {p0}, Lcom/youdao/sdk/chdict/other/i;->valueOf(Ljava/lang/String;)Lcom/youdao/sdk/chdict/other/i;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/youdao/sdk/chdict/other/i;
    .locals 1

    .line 7
    const-class v0, Lcom/youdao/sdk/chdict/other/i;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/youdao/sdk/chdict/other/i;

    return-object p0
.end method

.method public static values()[Lcom/youdao/sdk/chdict/other/i;
    .locals 1

    .line 7
    sget-object v0, Lcom/youdao/sdk/chdict/other/i;->$VALUES:[Lcom/youdao/sdk/chdict/other/i;

    invoke-virtual {v0}, [Lcom/youdao/sdk/chdict/other/i;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/youdao/sdk/chdict/other/i;

    return-object v0
.end method
