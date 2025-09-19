.class final Lcom/youdao/sdk/chdict/other/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/youdao/sdk/chdict/other/i$a;


# direct methods
.method constructor <init>()V
    .locals 0

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 133
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object p1

    .line 134
    array-length v0, p1

    new-array v0, v0, [C

    const/4 v1, 0x0

    .line 135
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_0

    .line 136
    aget-char v2, p1, v1

    add-int/lit8 v2, v2, -0x1

    int-to-char v2, v2

    aput-char v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 138
    :cond_0
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/String;-><init>([C)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method
