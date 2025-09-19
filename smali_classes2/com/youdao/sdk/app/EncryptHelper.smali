.class public Lcom/youdao/sdk/app/EncryptHelper;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static generateDecryptV1(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 33
    :try_start_0
    invoke-static {}, Lcom/youdao/sdk/app/EncryptHelper;->getKey()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0}, Lcom/youdao/sdk/app/other/i;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    const-string v0, "decrypt error"

    .line 36
    invoke-static {v0, p0}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static generateEncrypt(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 43
    :try_start_0
    invoke-static {}, Lcom/youdao/sdk/app/EncryptHelper;->getKey()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0}, Lcom/youdao/sdk/app/other/i;->a(Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object p0

    .line 44
    invoke-static {p0}, Lcom/youdao/sdk/app/EncryptHelper;->getBase64([B)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    const-string v0, "encrypt error"

    .line 46
    invoke-static {v0, p0}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static generateEncryptV1(Ljava/lang/String;)[Ljava/lang/String;
    .locals 5

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x2

    .line 20
    :try_start_0
    invoke-static {}, Lcom/youdao/sdk/app/EncryptHelper;->getKey()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p0}, Lcom/youdao/sdk/app/other/i;->a(Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object v3

    new-array v4, v2, [Ljava/lang/String;

    .line 22
    invoke-static {v3}, Lcom/youdao/sdk/app/EncryptHelper;->getBase64([B)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v4, v1

    const-string v3, "0"

    aput-object v3, v4, v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v4

    :catch_0
    new-array v2, v2, [Ljava/lang/String;

    .line 26
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    invoke-static {p0}, Lcom/youdao/sdk/app/EncryptHelper;->getBase64([B)Ljava/lang/String;

    move-result-object p0

    aput-object p0, v2, v1

    const-string p0, "1"

    aput-object p0, v2, v0

    return-object v2
.end method

.method public static getBase64([B)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x2

    .line 57
    invoke-static {p0, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p0

    .line 58
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, p0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getKey()Ljava/lang/String;
    .locals 1

    .line 52
    new-instance v0, Lcom/youdao/sdk/ydtranslate/TranslateSdk;

    invoke-direct {v0}, Lcom/youdao/sdk/ydtranslate/TranslateSdk;-><init>()V

    .line 53
    invoke-virtual {v0}, Lcom/youdao/sdk/ydtranslate/TranslateSdk;->signKey()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getReverseBase64([B)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x2

    .line 62
    invoke-static {p0, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p0

    .line 63
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, p0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->reverse()Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
