.class public Lcom/youdao/sdk/common/YDUrlGenerator;
.super Lcom/youdao/sdk/app/other/t;
.source "SourceFile"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 11
    invoke-direct {p0, p1}, Lcom/youdao/sdk/app/other/t;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public generateUrlMap()Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 22
    iget-object v0, p0, Lcom/youdao/sdk/common/YDUrlGenerator;->appKey:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/youdao/sdk/common/YDUrlGenerator;->setAppKey(Ljava/lang/String;)V

    .line 24
    iget-object v0, p0, Lcom/youdao/sdk/common/YDUrlGenerator;->mKeywords:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/youdao/sdk/common/YDUrlGenerator;->setKeywords(Ljava/lang/String;)V

    .line 26
    iget-object v0, p0, Lcom/youdao/sdk/common/YDUrlGenerator;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/youdao/sdk/app/other/h;->a(Landroid/content/Context;)Lcom/youdao/sdk/app/other/h;

    move-result-object v0

    .line 27
    invoke-virtual {v0}, Lcom/youdao/sdk/app/other/h;->o()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/youdao/sdk/common/YDUrlGenerator;->setSdkVersion(Ljava/lang/String;)V

    .line 28
    invoke-virtual {v0}, Lcom/youdao/sdk/app/other/h;->p()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/youdao/sdk/common/YDUrlGenerator;->setApiVersion(Ljava/lang/String;)V

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/String;

    .line 30
    invoke-virtual {v0}, Lcom/youdao/sdk/app/other/h;->l()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 31
    invoke-virtual {v0}, Lcom/youdao/sdk/app/other/h;->m()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    .line 32
    invoke-virtual {v0}, Lcom/youdao/sdk/app/other/h;->n()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    aput-object v2, v1, v3

    .line 30
    invoke-virtual {p0, v1}, Lcom/youdao/sdk/common/YDUrlGenerator;->setDeviceInfo([Ljava/lang/String;)V

    .line 34
    invoke-virtual {v0}, Lcom/youdao/sdk/app/other/h;->i()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/youdao/sdk/common/YDUrlGenerator;->setUdid(Ljava/lang/String;)V

    .line 35
    invoke-virtual {v0}, Lcom/youdao/sdk/app/other/h;->j()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/youdao/sdk/common/YDUrlGenerator;->setAUid(Ljava/lang/String;)V

    .line 37
    invoke-static {}, Lcom/youdao/sdk/app/other/v;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/youdao/sdk/common/YDUrlGenerator;->setTimezone(Ljava/lang/String;)V

    .line 39
    invoke-virtual {v0}, Lcom/youdao/sdk/app/other/h;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/youdao/sdk/common/YDUrlGenerator;->setOrientation(Ljava/lang/String;)V

    .line 41
    invoke-virtual {v0}, Lcom/youdao/sdk/app/other/h;->e()F

    move-result v1

    invoke-virtual {p0, v1}, Lcom/youdao/sdk/common/YDUrlGenerator;->setDensity(F)V

    .line 43
    invoke-virtual {v0}, Lcom/youdao/sdk/app/other/h;->f()Ljava/lang/String;

    move-result-object v1

    .line 44
    invoke-virtual {p0, v1}, Lcom/youdao/sdk/common/YDUrlGenerator;->setMccCode(Ljava/lang/String;)V

    .line 45
    invoke-virtual {p0, v1}, Lcom/youdao/sdk/common/YDUrlGenerator;->setMncCode(Ljava/lang/String;)V

    .line 46
    invoke-virtual {v0}, Lcom/youdao/sdk/app/other/h;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/youdao/sdk/common/YDUrlGenerator;->setImei(Ljava/lang/String;)V

    .line 47
    invoke-virtual {v0}, Lcom/youdao/sdk/app/other/h;->g()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/youdao/sdk/common/YDUrlGenerator;->setIsoCountryCode(Ljava/lang/String;)V

    .line 48
    invoke-virtual {v0}, Lcom/youdao/sdk/app/other/h;->h()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/youdao/sdk/common/YDUrlGenerator;->setCarrierName(Ljava/lang/String;)V

    .line 50
    invoke-virtual {v0}, Lcom/youdao/sdk/app/other/h;->b()Lcom/youdao/sdk/app/other/h$a;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/youdao/sdk/common/YDUrlGenerator;->setNetworkType(Lcom/youdao/sdk/app/other/h$a;)V

    .line 52
    invoke-virtual {v0}, Lcom/youdao/sdk/app/other/h;->d()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/youdao/sdk/common/YDUrlGenerator;->setDetailNetworkType(I)V

    .line 54
    invoke-virtual {v0}, Lcom/youdao/sdk/app/other/h;->q()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/youdao/sdk/common/YDUrlGenerator;->setAppVersion(Ljava/lang/String;)V

    .line 56
    invoke-virtual {v0}, Lcom/youdao/sdk/app/other/h;->r()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/youdao/sdk/common/YDUrlGenerator;->setPackage(Ljava/lang/String;)V

    .line 57
    invoke-virtual {p0}, Lcom/youdao/sdk/common/YDUrlGenerator;->setOsType()V

    .line 59
    invoke-virtual {p0}, Lcom/youdao/sdk/common/YDUrlGenerator;->setWifi()V

    .line 61
    invoke-virtual {v0}, Lcom/youdao/sdk/app/other/h;->k()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/youdao/sdk/common/YDUrlGenerator;->setScreen(Ljava/lang/String;)V

    .line 63
    iget-object v0, p0, Lcom/youdao/sdk/common/YDUrlGenerator;->parameters:Ljava/util/Map;

    return-object v0
.end method

.method protected setApiVersion(Ljava/lang/String;)V
    .locals 1

    const-string v0, "version"

    .line 81
    invoke-virtual {p0, v0, p1}, Lcom/youdao/sdk/common/YDUrlGenerator;->addParam(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected setOsType()V
    .locals 2

    const-string v0, "osType"

    const-string v1, "Android"

    .line 67
    invoke-virtual {p0, v0, v1}, Lcom/youdao/sdk/common/YDUrlGenerator;->addParam(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected setScreen(Ljava/lang/String;)V
    .locals 1

    const-string v0, "screen"

    .line 71
    invoke-virtual {p0, v0, p1}, Lcom/youdao/sdk/common/YDUrlGenerator;->addParam(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected setSdkVersion(Ljava/lang/String;)V
    .locals 1

    const-string v0, "sdkversion"

    .line 76
    invoke-virtual {p0, v0, p1}, Lcom/youdao/sdk/common/YDUrlGenerator;->addParam(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic withAppKey(Ljava/lang/String;)Lcom/youdao/sdk/app/other/t;
    .locals 0

    .line 9
    invoke-virtual {p0, p1}, Lcom/youdao/sdk/common/YDUrlGenerator;->withAppKey(Ljava/lang/String;)Lcom/youdao/sdk/common/YDUrlGenerator;

    move-result-object p1

    return-object p1
.end method

.method public withAppKey(Ljava/lang/String;)Lcom/youdao/sdk/common/YDUrlGenerator;
    .locals 0

    .line 16
    iput-object p1, p0, Lcom/youdao/sdk/common/YDUrlGenerator;->appKey:Ljava/lang/String;

    return-object p0
.end method
