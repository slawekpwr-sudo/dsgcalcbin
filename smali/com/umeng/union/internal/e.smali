.class public Lcom/umeng/union/internal/e;
.super Ljava/lang/Object;
.source "UMAdType.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Lcom/umeng/union/api/UMUnionApi$AdType;)I
    .locals 1

    .line 1
    sget-object v0, Lcom/umeng/union/api/UMUnionApi$AdType;->UNDEFINE:Lcom/umeng/union/api/UMUnionApi$AdType;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x2

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public static a(Lcom/umeng/union/internal/p;)Lcom/umeng/union/api/UMUnionApi$AdType;
    .locals 3

    .line 2
    invoke-virtual {p0}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "type"

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    .line 3
    invoke-virtual {p0}, Lcom/umeng/union/internal/p;->p()I

    move-result p0

    packed-switch v0, :pswitch_data_0

    const/4 p0, 0x0

    return-object p0

    .line 23
    :pswitch_0
    sget-object p0, Lcom/umeng/union/api/UMUnionApi$AdType;->SPLASH:Lcom/umeng/union/api/UMUnionApi$AdType;

    return-object p0

    .line 24
    :pswitch_1
    sget-object p0, Lcom/umeng/union/api/UMUnionApi$AdType;->FEED:Lcom/umeng/union/api/UMUnionApi$AdType;

    return-object p0

    .line 25
    :pswitch_2
    sget-object p0, Lcom/umeng/union/api/UMUnionApi$AdType;->FLOATING_ICON:Lcom/umeng/union/api/UMUnionApi$AdType;

    return-object p0

    .line 26
    :pswitch_3
    sget-object v0, Lcom/umeng/union/api/UMUnionApi$AdType;->NATIVE_BANNER:Lcom/umeng/union/api/UMUnionApi$AdType;

    invoke-static {v0}, Lcom/umeng/union/internal/e;->b(Lcom/umeng/union/api/UMUnionApi$AdType;)I

    move-result v1

    if-ne p0, v1, :cond_0

    return-object v0

    .line 29
    :cond_0
    sget-object v0, Lcom/umeng/union/api/UMUnionApi$AdType;->NATIVE_LARGE_BANNER:Lcom/umeng/union/api/UMUnionApi$AdType;

    invoke-static {v0}, Lcom/umeng/union/internal/e;->b(Lcom/umeng/union/api/UMUnionApi$AdType;)I

    move-result v1

    if-ne p0, v1, :cond_1

    return-object v0

    .line 33
    :cond_1
    :pswitch_4
    sget-object p0, Lcom/umeng/union/api/UMUnionApi$AdType;->INTERSTITIAL:Lcom/umeng/union/api/UMUnionApi$AdType;

    return-object p0

    .line 34
    :pswitch_5
    sget-object p0, Lcom/umeng/union/api/UMUnionApi$AdType;->BANNER:Lcom/umeng/union/api/UMUnionApi$AdType;

    return-object p0

    .line 35
    :pswitch_6
    sget-object p0, Lcom/umeng/union/api/UMUnionApi$AdType;->NOTIFICATION:Lcom/umeng/union/api/UMUnionApi$AdType;

    return-object p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_3
        :pswitch_4
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static b(Lcom/umeng/union/api/UMUnionApi$AdType;)I
    .locals 2

    const/4 v0, -0x1

    if-nez p0, :cond_0

    return v0

    .line 1
    :cond_0
    sget-object v1, Lcom/umeng/union/internal/e$a;->a:[I

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    aget p0, v1, p0

    const/4 v1, 0x3

    if-eq p0, v1, :cond_2

    const/4 v1, 0x4

    if-eq p0, v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x5

    goto :goto_0

    :cond_2
    const/4 v0, 0x6

    :goto_0
    return v0
.end method

.method public static c(Lcom/umeng/union/api/UMUnionApi$AdType;)I
    .locals 2

    const/4 v0, -0x1

    if-nez p0, :cond_0

    return v0

    .line 1
    :cond_0
    sget-object v1, Lcom/umeng/union/internal/e$a;->a:[I

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    aget p0, v1, p0

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const/4 v0, 0x0

    goto :goto_0

    :pswitch_1
    const/4 v0, 0x7

    goto :goto_0

    :pswitch_2
    const/4 v0, 0x6

    goto :goto_0

    :pswitch_3
    const/4 v0, 0x5

    goto :goto_0

    :pswitch_4
    const/4 v0, 0x4

    goto :goto_0

    :pswitch_5
    const/4 v0, 0x3

    goto :goto_0

    :pswitch_6
    const/4 v0, 0x2

    goto :goto_0

    :pswitch_7
    const/4 v0, 0x1

    :goto_0
    return v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static d(Lcom/umeng/union/api/UMUnionApi$AdType;)Z
    .locals 1

    .line 1
    sget-object v0, Lcom/umeng/union/api/UMUnionApi$AdType;->NATIVE_BANNER:Lcom/umeng/union/api/UMUnionApi$AdType;

    if-eq p0, v0, :cond_1

    sget-object v0, Lcom/umeng/union/api/UMUnionApi$AdType;->NATIVE_LARGE_BANNER:Lcom/umeng/union/api/UMUnionApi$AdType;

    if-eq p0, v0, :cond_1

    sget-object v0, Lcom/umeng/union/api/UMUnionApi$AdType;->FEED:Lcom/umeng/union/api/UMUnionApi$AdType;

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method
