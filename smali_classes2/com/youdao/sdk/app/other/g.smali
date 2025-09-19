.class public abstract Lcom/youdao/sdk/app/other/g;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field protected parameters:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/youdao/sdk/app/other/g;->parameters:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method protected addParam(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    if-eqz p2, :cond_1

    .line 46
    invoke-static {p2}, Lcom/youdao/sdk/app/other/y;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 49
    :cond_0
    iget-object v0, p0, Lcom/youdao/sdk/app/other/g;->parameters:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    :goto_0
    return-void
.end method

.method protected setAUid(Ljava/lang/String;)V
    .locals 1

    const-string v0, "auid"

    .line 91
    invoke-virtual {p0, v0, p1}, Lcom/youdao/sdk/app/other/g;->addParam(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected setApiVersion(Ljava/lang/String;)V
    .locals 1

    const-string v0, "version"

    .line 53
    invoke-virtual {p0, v0, p1}, Lcom/youdao/sdk/app/other/g;->addParam(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected setAppVersion(Ljava/lang/String;)V
    .locals 1

    const-string v0, "av"

    .line 57
    invoke-virtual {p0, v0, p1}, Lcom/youdao/sdk/app/other/g;->addParam(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected varargs setDeviceInfo([Ljava/lang/String;)V
    .locals 4

    .line 67
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p1, :cond_2

    .line 68
    array-length v1, p1

    const/4 v2, 0x1

    if-ge v1, v2, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    .line 72
    :goto_0
    array-length v3, p1

    sub-int/2addr v3, v2

    if-ge v1, v3, :cond_1

    .line 73
    aget-object v3, p1, v1

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ","

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 75
    :cond_1
    array-length v1, p1

    sub-int/2addr v1, v2

    aget-object p1, p1, v1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 77
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "dn"

    invoke-virtual {p0, v0, p1}, Lcom/youdao/sdk/app/other/g;->addParam(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_1
    return-void
.end method

.method protected setDoNotTrack(Z)V
    .locals 1

    if-eqz p1, :cond_0

    const-string p1, "dnt"

    const-string v0, "1"

    .line 82
    invoke-virtual {p0, p1, v0}, Lcom/youdao/sdk/app/other/g;->addParam(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method protected setExternalStoragePermission(Z)V
    .locals 1

    if-eqz p1, :cond_0

    const-string p1, "1"

    goto :goto_0

    :cond_0
    const-string p1, "0"

    :goto_0
    const-string v0, "android_perms_ext_storage"

    .line 62
    invoke-virtual {p0, v0, p1}, Lcom/youdao/sdk/app/other/g;->addParam(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected setOSVR(Ljava/lang/String;)V
    .locals 1

    const-string v0, "osv"

    .line 101
    invoke-virtual {p0, v0, p1}, Lcom/youdao/sdk/app/other/g;->addParam(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected setOSVS(Ljava/lang/String;)V
    .locals 1

    const-string v0, "osvs"

    .line 96
    invoke-virtual {p0, v0, p1}, Lcom/youdao/sdk/app/other/g;->addParam(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected setUdid(Ljava/lang/String;)V
    .locals 1

    const-string v0, "udid"

    .line 87
    invoke-virtual {p0, v0, p1}, Lcom/youdao/sdk/app/other/g;->addParam(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
